// Reference: Idempotency-Key for POST requests. A client that times out can safely retry: the first
// request does the work and stores the response; retries with the same key and the same body get that
// stored response; the same key with a different body is a client bug (422); a retry while the first is
// still running gets 409. Errors (RFC 9457 problem details) follow one shape everywhere.
import { createHash } from 'node:crypto';

export interface Problem { type: string; title: string; status: number; detail?: string; errors?: Array<{ path: string; message: string }> }

export const problem = (status: number, title: string, detail?: string, code = title.toLowerCase().replace(/\W+/g, '-')): Problem =>
  ({ type: `https://api.example.com/problems/${code}`, title, status, detail });

export interface StoredResponse { status: number; body: unknown }
export interface IdempotencyRecord { requestHash: string; state: 'running' | 'done'; response?: StoredResponse; expiresAt: number }

/** The storage is a table with a unique (user, key); `claim` must be an atomic insert-if-absent. */
export interface IdempotencyStore {
  claim(scope: string, record: IdempotencyRecord): Promise<IdempotencyRecord | null>;   // null = claimed by us; else the existing record
  complete(scope: string, response: StoredResponse): Promise<void>;
  release(scope: string): Promise<void>;                                                 // the handler threw: allow a retry
}

const canonical = (value: unknown): string =>
  Array.isArray(value) ? `[${value.map(canonical).join(',')}]`
  : value && typeof value === 'object' ? `{${Object.keys(value).sort().map((k) => `${JSON.stringify(k)}:${canonical((value as Record<string, unknown>)[k])}`).join(',')}}`
  : JSON.stringify(value);

export const hashRequest = (method: string, path: string, body: unknown) =>
  createHash('sha256').update(`${method} ${path}\n${canonical(body)}`).digest('hex');

export async function withIdempotency(
  store: IdempotencyStore,
  input: { userId: string; key: string | undefined; method: string; path: string; body: unknown; now: number },
  handler: () => Promise<StoredResponse>,
): Promise<StoredResponse> {
  if (!input.key) return handler();
  if (!/^[\w-]{8,100}$/.test(input.key)) return { status: 400, body: problem(400, 'Invalid idempotency key', 'Use 8 to 100 letters, digits, - or _') };

  const scope = `${input.userId}:${input.key}`;
  const requestHash = hashRequest(input.method, input.path, input.body);
  const existing = await store.claim(scope, { requestHash, state: 'running', expiresAt: input.now + 24 * 3_600_000 });

  if (existing && existing.expiresAt > input.now) {
    if (existing.requestHash !== requestHash) return { status: 422, body: problem(422, 'Idempotency key reused', 'This key was used with a different request') };
    if (existing.state === 'running') return { status: 409, body: problem(409, 'Request in progress', 'Retry after the first request finishes') };
    return existing.response!;
  }

  try {
    const response = await handler();
    // Server errors are not stored, so the client can retry them; everything else is replayed.
    if (response.status >= 500) await store.release(scope);
    else await store.complete(scope, response);
    return response;
  } catch (error) {
    await store.release(scope);
    throw error;
  }
}

// Reference: cursor (keyset) pagination. OFFSET gets slower with every page and skips or repeats rows
// when data changes between requests; a cursor remembers the last row's sort key instead. The sort always
// ends with the id so ties are broken and no row is ever skipped. Cursors are opaque to clients.
export type SortField = 'createdAt' | 'name';
export interface Sort { field: SortField; direction: 'asc' | 'desc' }

interface CursorPayload { v: string | number; id: string; f: SortField; d: Sort['direction'] }

export const encodeCursor = (payload: CursorPayload) => Buffer.from(JSON.stringify(payload)).toString('base64url');

export function decodeCursor(cursor: string, sort: Sort): CursorPayload {
  let payload: CursorPayload;
  try {
    payload = JSON.parse(Buffer.from(cursor, 'base64url').toString('utf8'));
  } catch {
    throw new Error('Invalid cursor');
  }
  if (typeof payload?.id !== 'string' || !['string', 'number'].includes(typeof payload.v)) throw new Error('Invalid cursor');
  // A cursor from a different sort would silently return the wrong page.
  if (payload.f !== sort.field || payload.d !== sort.direction) throw new Error('Cursor does not match the sort order');
  return payload;
}

const COLUMNS: Record<SortField, string> = { createdAt: 'created_at', name: 'name' };   // allowlist: never interpolate user input

/** SQL for one page. Fetch limit + 1 rows to know whether there is a next page without a COUNT. */
export function pageQuery(table: string, sort: Sort, limit: number, cursor?: string): { sql: string; params: unknown[] } {
  const column = COLUMNS[sort.field];
  const op = sort.direction === 'asc' ? '>' : '<';
  const order = `${column} ${sort.direction}, id ${sort.direction}`;
  const size = Math.min(Math.max(limit, 1), 100);
  if (!cursor) return { sql: `SELECT * FROM ${table} ORDER BY ${order} LIMIT $1`, params: [size + 1] };
  const after = decodeCursor(cursor, sort);
  return {
    sql: `SELECT * FROM ${table} WHERE (${column}, id) ${op} ($1, $2) ORDER BY ${order} LIMIT $3`,
    params: [after.v, after.id, size + 1],
  };
}

/** Turn the fetched rows into a page with the next cursor. */
export function toPage<T extends { id: string } & Record<SortField, string | number>>(rows: T[], sort: Sort, limit: number) {
  const size = Math.min(Math.max(limit, 1), 100);
  const items = rows.slice(0, size);
  const last = items.at(-1);
  const nextCursor = rows.length > size && last ? encodeCursor({ v: last[sort.field], id: last.id, f: sort.field, d: sort.direction }) : null;
  return { items, nextCursor };
}

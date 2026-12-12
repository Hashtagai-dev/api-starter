# backend/

**Read when:** writing any module.

**A new feature module** (the skill `add-feature-module` walks through it):
1. The zod DTOs.
2. The repository (Drizzle) with the keyset index.
3. The service (rules + transaction + outbox events).
4. The controller (the routes, the OpenAPI, the permissions).
5. The tests (unit for the service, integration for the routes).

## Examples (the hard parts; type-checked and tested)

| File | Shows |
|---|---|
| `modules/common/examples/pagination.ts` | Opaque keyset cursors with id tie-breaker, sort allowlist, `limit + 1` to detect the next page, cursor/sort mismatch errors |
| `modules/common/examples/idempotency.ts` | Idempotency keys: replay, conflicting body (422), in progress (409), server errors not stored; RFC 9457 problems |
| `../data/schema.sql` | Refresh token rotation with reuse detection, atomic idempotency claim, outbox relay with SKIP LOCKED, append-only audit log |

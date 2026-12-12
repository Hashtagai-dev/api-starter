# API conventions

| Topic | Rule |
|---|---|
| **URLs** | Plural nouns, kebab-case: `/v1/projects/{id}/members`; actions as sub-resources: `POST /v1/invoices/{id}/send` |
| **Versioning** | `/v1` in the path; additive changes only within a version (new optional fields, new endpoints); breaking → `/v2` with a deprecation period and `Deprecation`/`Sunset` headers |
| **JSON** | camelCase fields; ids as strings (UUID v7); timestamps ISO 8601 UTC (`2026-03-01T10:00:00Z`); money as integer minor units + currency |
| **Status codes** | `200` read/update, `201` created (+ `Location`), `202` accepted (async), `204` no content, `400` malformed, `401` unauthenticated, `403` forbidden, `404` not found (also for resources you can't see), `409` conflict, `422` validation, `429` rate limited |
| **Errors** | RFC 9457 `application/problem+json`: `{ type, title, status, detail, errors: [{ path, message }] }` with a stable `type` per error (catalogue in `src/common/errors`) |
| **Pagination** | `?limit=20&cursor=…` → `{ items, nextCursor }`; max 100 (`examples/pagination.ts`) |
| **Filtering / sorting** | `?status=active&sort=-createdAt`; only documented fields (allowlist) |
| **Partial updates** | `PATCH` with JSON merge semantics; `null` clears a field |
| **Idempotency** | `Idempotency-Key` header on POSTs that create or charge (`examples/idempotency.ts`) |
| **Concurrency** | `ETag` on resources; `If-Match` on updates → `412` on conflict |
| **Rate limits** | `RateLimit-Limit/Remaining/Reset` headers; `429` + `Retry-After` |
| **Request id** | `X-Request-Id` accepted or generated; returned on every response and in logs |

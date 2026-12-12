---
name: review-api-change
description: Review a change to the API for compatibility and conventions - breaking changes (removed/renamed fields, stricter validation, changed status codes), OpenAPI diff, error types, pagination, idempotency, auth/permissions, performance (N+1, missing indexes) and tests.
---

# Review an API change

1. **OpenAPI diff** (generated spec vs main): a removed or renamed field/endpoint, a new required
   input field, a narrowed type, a changed status code → **breaking**. Needs `/v2` or an
   additive alternative.
2. **Conventions** (`api/conventions.md`): naming, the problem details with a catalogued
   `type`, the pagination on the lists, `Idempotency-Key` on the creating POSTs, the ETags on
   the updates.
3. **Security:** the guard + the permission on every new route; the resource scoped by the
   tenant; no new fields leaking internal data.
4. **Data:** the migration reversible or safe (add nullable → backfill → constrain); the
   indexes for the new queries; no N+1 (check the query count in the tests).
5. **Events:** the new side effects via the outbox; the consumers idempotent.
6. **Tests:** the happy path, the validation errors, the forbidden, the not found, the
   pagination boundaries.

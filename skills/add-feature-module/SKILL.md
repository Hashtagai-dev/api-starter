---
name: add-feature-module
description: Add a feature module to the API starter (e.g. projects, orders, comments) - zod DTOs, migration with keyset index, repository, service with rules/transactions/outbox events, controller with OpenAPI and permissions, cursor pagination, idempotency on create, problem-details errors and tests.
---

# Add a feature module

1. **Spec:** the resource, its fields and rules, who can do what, the events it emits. Write it
   in `specs/<n>-<feature>/spec.md`.
2. **Migration:** the table with `id uuid` (v7), the tenant/owner column, the timestamps, the
   constraints; the keyset index `(owner, created_at DESC, id DESC)`.
3. **DTOs** (zod): `CreateXDto`, `UpdateXDto` (partial), `XResponse`, `ListXQuery` (limit,
   cursor, sort allowlist, filters).
4. **Repository:** `findPage`, `findById(scope, id)`, `insert`, `update`, `delete` — always
   scoped by the tenant/owner.
5. **Service:** the rules; the transaction; `outbox.add('x.created', payload)` in the same
   transaction; the domain errors (`XNotFound`, `XConflict`).
6. **Controller:** the routes per `api/conventions.md`; `@Permissions`; the idempotency
   interceptor on create; the OpenAPI examples and the error responses.
7. **Tests:** the service unit tests; the integration (create → list with cursors → update with
   `If-Match` → delete; the forbidden access → 404).

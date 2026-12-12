# 001: Project structure

**Status:** accepted

- **Feature modules** under `src/modules/<feature>/`:
  - `<feature>.controller.ts`, `<feature>.service.ts`, `<feature>.repository.ts`;
  - `dto/` (zod schemas → the types + OpenAPI), `events.ts`;
  - `<feature>.module.ts`, `__tests__/`.
- **`common/`** holds only cross-cutting code with a clear name:
  - `errors/` (problem details, the exception filter, the error catalogue);
  - `pagination/` (`examples/pagination.ts`);
  - `idempotency/` (`examples/idempotency.ts`);
  - `auth/` guards and decorators;
  - `request-context/` (the request id, the user, the tenant via AsyncLocalStorage).
- **`infra/`**: the database client and the transaction helper, Redis, the queues, the mailer,
  the object storage, the telemetry.
- **Boundaries:** a module exports its service (and the event types) only; an ESLint rule
  (`no-restricted-imports`) forbids importing another module's internals.
- **Config:**
  - the env parsed by a zod schema at boot (it fails fast with a clear message);
  - injected as a typed object;
  - no `process.env` elsewhere.

# common

Cross-cutting building blocks used by every feature module:

| Folder | Contains |
|---|---|
| `errors/` | `AppError` subclasses with a `type` and status, the exception filter producing problem details, the error catalogue (also documented in OpenAPI) |
| `pagination/` | `pageQuery`, `toPage`, `@Paginated()` decorator for OpenAPI (`examples/pagination.ts`) |
| `idempotency/` | Interceptor using `claim_idempotency_key` (`examples/idempotency.ts`) |
| `auth/` | `SessionGuard`, `JwtGuard`, `ApiKeyGuard`, `@Public()`, `@Permissions()`, `@CurrentUser()` |
| `request-context/` | AsyncLocalStorage with request id, user, tenant; pino child logger |

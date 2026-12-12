# Endpoints (starter)

| Area | Method & path | Notes |
|---|---|---|
| Auth | `POST /v1/auth/signup` · `POST /v1/auth/login` · `POST /v1/auth/logout` · `POST /v1/auth/refresh` · `POST /v1/auth/verify-email` · `POST /v1/auth/forgot-password` · `POST /v1/auth/reset-password` · `GET /v1/auth/oauth/:provider` (+ callback) | Rate-limited |
| Me | `GET /v1/me` · `PATCH /v1/me` · `GET /v1/me/sessions` · `DELETE /v1/me/sessions/:id` | |
| API keys | `GET/POST /v1/api-keys` · `DELETE /v1/api-keys/:id` | The key is shown once in the `POST` response |
| Users (admin) | `GET /v1/users` · `PATCH /v1/users/:id` (role) | `users:admin` permission |
| Example feature | `GET /v1/projects?limit=&cursor=&sort=` · `POST /v1/projects` (Idempotency-Key) · `GET/PATCH/DELETE /v1/projects/:id` | The pattern for new modules |
| Webhooks | `GET/POST/DELETE /v1/webhook-endpoints` · `GET /v1/webhook-endpoints/:id/deliveries` | |
| Health | `GET /health/live` · `GET /health/ready` (DB, Redis) | No auth |
| Docs | `GET /docs` (UI) · `GET /openapi.json` | |

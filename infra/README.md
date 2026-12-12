# infra/

General rules are in `guides/deploy.md`.

- **Dockerfile:** multi-stage (deps → build → runtime `node:22-slim`), a non-root user, `tini`,
  `HEALTHCHECK` on `/health/live`.
- **compose.yml** (local): api, worker, postgres, redis, mailpit, jaeger (traces).
- **CI:**
  1. Lint + typecheck.
  2. Unit tests.
  3. Integration tests (Testcontainers).
  4. Build the image.
  5. Generate OpenAPI and fail if it changed without being committed.
  6. Migrations dry-run.
- **Processes:**
  - `api` (stateless, N replicas);
  - `worker` (the queues + the outbox relay);
  - the migrations as a release step (not on every boot in production).
- **Observability:**
  - the logs JSON to stdout;
  - OTLP traces/metrics;
  - the dashboards: the RPS, the p95 per route, the error rate, the queue depth, the outbox lag.
- **Shutdown:** `SIGTERM` → stop accepting, drain (30 s), close.

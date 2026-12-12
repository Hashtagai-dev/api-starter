# test/

Integration and e2e tests against real Postgres and Redis (Testcontainers). One file per module's routes:
the happy path, validation errors, forbidden (→ 404), pagination boundaries, idempotent retries.
Unit tests live next to the code in `__tests__/`.

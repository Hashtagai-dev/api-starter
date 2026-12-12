# Launch checklist

- [ ] OpenAPI spec generated and every endpoint documented with examples and errors.
- [ ] Integration tests run against a real Postgres (Testcontainers) in CI.
- [ ] No endpoint returns more than 100 items; all lists have cursors.
- [ ] Killing the process during a request loses no outbox event (tested).
- [ ] Security headers, CORS allowlist and rate limits verified; no stack traces in responses.
- [ ] p95 latency and error rate visible per route.
- [ ] Every screen has loading, empty, error and content states. Keyboard and contrast are
      checked.
- [ ] Backups with a tested restore. Error tracking, uptime checks and alerts on failed jobs.
- [ ] `guides/security.md` release checklist is done.

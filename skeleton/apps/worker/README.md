# apps/worker

The background job process (pg-boss by default). Same modules as the API, separate entrypoint.

**Jobs** (`src/jobs/`):
- `outbox.relay (publish events, enqueue webhooks)`
- `emails.send`
- `webhooks.deliver (signed, retries)`
- `cleanup (expired sessions, idempotency keys)`

**Rules** (`guides/async-work.md`):
- Jobs are idempotent and receive ids, not whole objects.
- Retries with backoff, then a dead-letter state.
- No personal data in payloads or logs.

# 003: Outbox, jobs and webhooks

**Status:** accepted

- **Outbox:**
  - the services write the events into `outbox_events` **in the same transaction** as the
    change;
  - a relay job (every second, `FOR UPDATE SKIP LOCKED`) publishes them to the queues and marks
    them `published_at`;
  - at-least-once: the consumers are idempotent (the event id).
- **Jobs (BullMQ):**
  - named queues per concern (`emails`, `webhooks`, `<feature>`);
  - retries with an exponential backoff;
  - a dead-letter after N attempts, visible in an admin view (Bull Board behind auth).
- **Webhooks:**
  - the subscribers register a URL + the events;
  - each delivery signed (`X-Signature: t=…,v1=HMAC-SHA256(secret, t.body)`);
  - a 10 s timeout;
  - retries for 3 days with a backoff;
  - auto-disabled after consecutive failures, with an email;
  - the delivery log visible to the subscriber;
  - **SSRF rules** on the subscriber URLs (no private IPs).
- **Graceful shutdown:** stop taking jobs, finish the current ones (with a timeout), close the
  connections.

# e2e/

Playwright against a seeded stack.

**Journeys:**
- sign up → verify email → log in → call an authenticated endpoint;
- create an API key → call the API from a script;
- retry a timed-out POST with the same Idempotency-Key → same result, one record;
- list 10,000 items page by page with cursors → no duplicates or gaps;
- a change emits an event → a webhook is delivered (with retries).

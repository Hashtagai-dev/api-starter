# Security model

The baseline is in `guides/security.md`.

- **Passwords:**
  - argon2id;
  - a minimum length of 10, checked against a breached-passwords list (k-anonymity API or a
    local list);
  - rate-limited login (per IP and per account) with a lockout backoff.
- **Sessions/JWT** (`decisions/002`): HttpOnly Secure SameSite=Lax cookies for the web; the
  refresh tokens rotated with reuse detection; logout everywhere.
- **API keys:**
  - `sk_live_<random>`, shown once;
  - stored as a SHA-256 hash with a prefix for lookup;
  - scopes, last used, expiry;
  - revocable.
- **Authorization:**
  - roles → permissions (`projects:write`);
  - a guard per route plus the resource-level checks in the services (the ownership/tenant);
  - every query scoped by the tenant.
- **Input:**
  - validated and size-limited (the body ≤ 1 MB by default);
  - unknown fields stripped;
  - the IDs as UUIDs (no enumeration).
- **Headers:**
  - `helmet` defaults;
  - the CORS allowlist;
  - no `X-Powered-By`.
- **Errors:** no stack traces or SQL in the responses; a request id to correlate with the logs.
- **Rate limits:** a global per IP + per user/API key (Redis sliding window); `429` with
  `Retry-After` and `RateLimit-*` headers.
- **Secrets:** from the environment/secret manager, validated at boot; never logged (pino
  redaction paths).
- **Audit log:** the sign-ins, the role changes, the API key changes, the deletions.

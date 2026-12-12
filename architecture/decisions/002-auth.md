# 002: Authentication

**Status:** accepted

- **First-party web:** server sessions (an opaque id in an HttpOnly cookie, the data in Redis
  or Postgres), the CSRF protection via SameSite=Lax + an Origin check on the writes.
- **Mobile / third-party clients:**
  - an access JWT (15 min, `sub`, `tenant`, `roles`, `jti`);
  - a refresh token (opaque, 30 days, **rotated on each use**, the family revoked if a used
    token is presented again).
- **Machines:** API keys (`Authorization: Bearer sk_live_…`), the scopes checked by the same
  permission guard.
- **Flows:**
  - sign up → a verification email (a signed token, 24 h);
  - login;
  - forgot password (a token 1 h, single-use, all the sessions revoked on reset);
  - change the email (verify the new one);
  - OAuth (PKCE, link to an existing account only if the email is verified on both sides).
- **2FA** (optional): TOTP + recovery codes.
- **Guards:**
  - `@Public()` opt-out;
  - `@Permissions('projects:write')`;
  - the resource checks in the services.

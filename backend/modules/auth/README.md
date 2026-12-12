# auth module

See `architecture/decisions/002-auth.md`.

- **Login:**
  1. Find the user by the email.
  2. Verify argon2 (constant time even if the user is missing — verify against a dummy hash).
  3. Rate-limit.
  4. Create the session or the token pair.
  5. Audit.
- **Refresh:**
  - `use_refresh_token` (`data/schema.sql`) → the family or null (null → `401` and, on reuse,
    the family revoked);
  - issue a new pair in the same family.
- **Password reset:** the token hashed in the database; on use: update the hash, revoke all
  the sessions and refresh families, email "your password was changed".

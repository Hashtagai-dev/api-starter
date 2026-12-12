# Data model

The starter's own tables (features add theirs):

| Entity | Key fields | Rules |
|---|---|---|
| **users** | `email` (citext, unique), `password_hash`, `email_verified_at`, `role` | |
| **sessions** | `user_id`, `token_hash`, `expires_at`, `user_agent`, `ip` | Opaque tokens stored hashed |
| **refresh_tokens** | `family_id`, `token_hash`, `used_at`, `revoked_at` | Reuse of a used token revokes the family |
| **api_keys** | `prefix`, `key_hash`, `scopes[]`, `last_used_at`, `expires_at`, `revoked_at` | Shown once |
| **idempotency_keys** | `user_id`, `key`, `request_hash`, `state`, `response`, `expires_at` | Unique per user and key |
| **outbox_events** | `type`, `payload`, `created_at`, `published_at`, `attempts` | Relay with SKIP LOCKED |
| **audit_log** | `actor`, `action`, `target`, `details`, `at` | Append-only |

-- api-starter: PostgreSQL 16 reference schema for the starter's cross-cutting tables.
CREATE EXTENSION IF NOT EXISTS citext;

CREATE OR REPLACE FUNCTION gen_uuid_v7() RETURNS uuid AS $$
  SELECT encode(set_bit(set_bit(overlay(uuid_send(gen_random_uuid()) PLACING
    substring(int8send(floor(extract(epoch FROM clock_timestamp()) * 1000)::bigint) FROM 3)
    FROM 1 FOR 6), 52, 1), 53, 1), 'hex')::uuid;
$$ LANGUAGE sql VOLATILE;

CREATE TABLE users (
  id                 uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  email              citext NOT NULL UNIQUE CHECK (email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  password_hash      text,                           -- null for OAuth-only accounts
  name               text,
  role               text NOT NULL DEFAULT 'member' CHECK (role IN ('owner','admin','member','viewer')),
  email_verified_at  timestamptz,
  created_at         timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE sessions (
  id          uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  user_id     uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  token_hash  char(64) NOT NULL UNIQUE,
  expires_at  timestamptz NOT NULL,
  user_agent  text,
  created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE refresh_tokens (
  id          uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  user_id     uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  family_id   uuid NOT NULL,
  token_hash  char(64) NOT NULL UNIQUE,
  expires_at  timestamptz NOT NULL,
  used_at     timestamptz,
  revoked_at  timestamptz
);
CREATE INDEX refresh_tokens_family_idx ON refresh_tokens (family_id);

-- Rotate: mark this token used and return its family. Presenting an already used token revokes the whole
-- family (someone copied it) and returns null.
CREATE OR REPLACE FUNCTION use_refresh_token(p_hash char(64)) RETURNS uuid AS $$
DECLARE token refresh_tokens;
BEGIN
  SELECT * INTO token FROM refresh_tokens WHERE token_hash = p_hash FOR UPDATE;
  IF NOT FOUND OR token.revoked_at IS NOT NULL OR token.expires_at <= now() THEN RETURN NULL; END IF;
  IF token.used_at IS NOT NULL THEN
    UPDATE refresh_tokens SET revoked_at = now() WHERE family_id = token.family_id AND revoked_at IS NULL;
    RETURN NULL;
  END IF;
  UPDATE refresh_tokens SET used_at = now() WHERE id = token.id;
  RETURN token.family_id;
END $$ LANGUAGE plpgsql;

CREATE TABLE api_keys (
  id            uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  user_id       uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name          text NOT NULL,
  prefix        text NOT NULL UNIQUE CHECK (prefix ~ '^sk_(live|test)_[A-Za-z0-9]{8}$'),  -- shown in lists; used to look up
  key_hash      char(64) NOT NULL,
  scopes        text[] NOT NULL DEFAULT '{}',
  last_used_at  timestamptz,
  expires_at    timestamptz,
  revoked_at    timestamptz,
  created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE idempotency_keys (
  user_id       uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  key           text NOT NULL CHECK (key ~ '^[\w-]{8,100}$'),
  request_hash  char(64) NOT NULL,
  state         text NOT NULL CHECK (state IN ('running','done')),
  response      jsonb,
  expires_at    timestamptz NOT NULL DEFAULT now() + interval '24 hours',
  PRIMARY KEY (user_id, key),
  CHECK ((state = 'done') = (response IS NOT NULL))
);

-- The atomic "claim" from examples/idempotency.ts: insert, or return the existing live record.
CREATE OR REPLACE FUNCTION claim_idempotency_key(p_user uuid, p_key text, p_hash char(64))
RETURNS TABLE (claimed boolean, request_hash char(64), state text, response jsonb) AS $$
BEGIN
  DELETE FROM idempotency_keys k WHERE k.user_id = p_user AND k.key = p_key AND k.expires_at <= now();
  INSERT INTO idempotency_keys (user_id, key, request_hash, state) VALUES (p_user, p_key, p_hash, 'running')
  ON CONFLICT DO NOTHING;
  IF FOUND THEN RETURN QUERY SELECT true, p_hash, 'running'::text, NULL::jsonb; RETURN; END IF;
  RETURN QUERY SELECT false, k.request_hash, k.state, k.response FROM idempotency_keys k WHERE k.user_id = p_user AND k.key = p_key;
END $$ LANGUAGE plpgsql;

CREATE TABLE outbox_events (
  id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  type          text NOT NULL,                       -- "project.created"
  payload       jsonb NOT NULL,
  created_at    timestamptz NOT NULL DEFAULT now(),
  published_at  timestamptz,
  attempts      int NOT NULL DEFAULT 0
);
CREATE INDEX outbox_unpublished_idx ON outbox_events (id) WHERE published_at IS NULL;

-- The relay claims a batch in order; concurrent relays skip each other's rows.
CREATE OR REPLACE FUNCTION claim_outbox(p_limit int) RETURNS SETOF outbox_events AS $$
  UPDATE outbox_events SET attempts = attempts + 1
   WHERE id IN (SELECT id FROM outbox_events WHERE published_at IS NULL ORDER BY id LIMIT p_limit FOR UPDATE SKIP LOCKED)
  RETURNING *;
$$ LANGUAGE sql;

CREATE TABLE audit_log (
  id       bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  actor    text NOT NULL,
  action   text NOT NULL,
  target   text,
  details  jsonb NOT NULL DEFAULT '{}',
  at       timestamptz NOT NULL DEFAULT now()
);
CREATE OR REPLACE FUNCTION audit_log_append_only() RETURNS trigger AS $$
BEGIN RAISE EXCEPTION 'audit_log is append-only' USING ERRCODE = 'check_violation'; END $$ LANGUAGE plpgsql;
CREATE TRIGGER audit_log_no_change BEFORE UPDATE OR DELETE ON audit_log FOR EACH ROW EXECUTE FUNCTION audit_log_append_only();

-- Example feature table: shows the conventions (uuid v7 ids, timestamps, tenant scope, keyset index).
CREATE TABLE projects (
  id          uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  owner_id    uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name        text NOT NULL CHECK (length(name) BETWEEN 1 AND 120),
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX projects_keyset_idx ON projects (owner_id, created_at DESC, id DESC);

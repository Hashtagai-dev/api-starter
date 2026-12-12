# Workflow: new project from this Blueprint

1. **Questionnaire** (`start/questionnaire.md`). Record the answers in
   `specs/000-foundation/spec.md`.
2. **Foundation:**
   - Pick the stack (`start/stack.md`).
   - Scaffold with the official generators.
   - Copy the skeleton READMEs (skill `folder-readmes`).
   - Set up lint, format, tests, CI and docker compose.
3. **Data:** migrations from `data/schema.sql`, plus a seed with realistic sample data.
4. **Slices, in order.** Each one is a spec, then tasks, then verification (`start/spec-driven.md`):
   1. Skeleton: config, logger, health, problem details, OpenAPI, Docker, CI.
   2. Users + auth (email/password, sessions or JWT + refresh), email verification, password reset.
   3. First feature module with CRUD, validation, cursor pagination, tests.
   4. Roles and permissions; API keys.
   5. Idempotency keys; rate limits.
   6. Outbox + jobs + webhooks.
   7. OAuth providers; audit log.
   8. Observability: traces, metrics, dashboards.
5. **Verify each slice:**
   - lint, test, build;
   - open every screen in its four states;
   - test permissions with a second user.
6. Then `launch-checklist.md`.

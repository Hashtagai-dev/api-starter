# Blueprint: api-starter

A clean, well-structured backend to start any product's API from:
- **feature modules** (controller → service → repository) with clear boundaries;
- **validation** of every input (zod / class-validator / Pydantic) and **OpenAPI** docs generated
  from the code;
- **auth:** email + password with sessions or short-lived JWT + refresh tokens, OAuth
  (Google/GitHub), **API keys** for machines; **roles and permissions**;
- **API conventions:** resource naming, **cursor pagination**, filtering and sorting,
  **idempotency keys**, **problem-details errors** (RFC 9457), versioning;
- **rate limits**, CORS, security headers;
- **background jobs** (BullMQ) with a transactional **outbox** for reliable events and webhooks;
- **observability:** structured logs, request ids, OpenTelemetry traces, metrics, health checks;
- **tests** (unit, integration with a real Postgres, contract), **Docker** and CI.

> **You are the agent.** Read `start/how-to-work.md` once. It says how to read this Blueprint
> without wasting tokens, what you may decide alone and how to verify.

## Start here

| The request is… | Read, in this order |
|---|---|
| **A new API** | `start/questionnaire.md` (ask) → `start/spec-driven.md` → `start/stack.md` → `architecture/` → `skeleton/README.md` → `data/` → `api/` → `backend/` |
| API conventions | `api/conventions.md` |
| Pagination | `backend/modules/common/examples/pagination.ts` |
| Safe retries (idempotency) and errors | `backend/modules/common/examples/idempotency.ts` |
| Auth | `architecture/decisions/002-auth.md` |
| Events and webhooks reliably | `architecture/decisions/003-outbox.md` |

Always read `architecture/overview.md` and `architecture/anti-patterns.md` first.

## Map

```
api-starter/
├── start/          how to work · questionnaire · stack choices · spec-driven process
├── architecture/   overview · anti-patterns · security · references · decisions/
├── data/           data model + PostgreSQL schema
├── api/            conventions · endpoints
├── backend/        module structure · one README per module · examples of the hard parts
├── infra/          processes, environments, deploy
├── skeleton/       the folder tree of the project you will create, with a README per folder
├── guides/         shared engineering guides (queues, components…)
├── skills/         tasks the agent can run (installed into .claude/skills)
└── workflows/      new project · launch checklist
```

## Non-negotiable rules

1. **Feature modules own their data;** other modules call their service, never their tables.
2. **Every input is validated at the edge** and every output is a declared DTO (no entities leak).
3. **One error shape everywhere** (RFC 9457 problem details) with a stable `type` per error.
4. **Lists are cursor-paginated and bounded;** no endpoint returns an unbounded array.
5. **Writes that clients may retry accept `Idempotency-Key`.**
6. **Side effects after a commit go through the outbox,** so an event is never lost or sent for a rolled-back change.
7. **Every screen has loading, empty, error and content states** (`guides/ui-states.md`).
8. **Componentize every screen and write human-readable code** (`guides/components.md`):
   - a page composes;
   - repeated items and named UI concepts are components;
   - full names, small functions, no clever one-liners.
9. **If no stack is requested**, use the defaults in `start/stack.md`.

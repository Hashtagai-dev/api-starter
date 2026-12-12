# Stack: what can be used, and when

## Default: NestJS + PostgreSQL + Drizzle + Redis/BullMQ

| Part | Choice | Notes |
|---|---|---|
| Framework | **NestJS 11** (Fastify adapter) | Modules, DI, guards, interceptors fit larger teams |
| Validation | **zod** (`nestjs-zod`) or class-validator | One schema → validation + OpenAPI + types |
| DB | **PostgreSQL 16** + **Drizzle ORM** (or Prisma) | SQL migrations reviewed in PRs |
| Jobs | **BullMQ** on Redis | Outbox relay, emails, webhooks |
| Auth | Sessions (cookie, Redis) for first-party web; JWT (15 min) + rotating refresh tokens for mobile; `@node-rs/argon2` for passwords | `decisions/002` |
| Docs | `@nestjs/swagger` → `openapi/openapi.json` + Scalar/Redoc UI | |
| Observability | **pino** logs, **OpenTelemetry** traces/metrics | |
| Tests | **Vitest**, **Testcontainers** (Postgres, Redis), supertest | |

## Track B: Hono

Hono 4 + `@hono/zod-openapi` + Drizzle — tiny, runs on Node, Bun, Deno, Cloudflare Workers.
Same conventions; modules are folders with routes + service + repository.

## Track C: FastAPI (Python)

FastAPI + Pydantic v2 + SQLAlchemy 2 (async) + Alembic + Celery/RQ or arq; same conventions
(the `full-stack-fastapi-template` layout).

## Not recommended

| Option | Why |
|---|---|
| Express with hand-rolled structure for a team project | Every team reinvents structure, validation, docs |
| GraphQL by default | Great for some clients, but adds caching/authorization complexity; choose deliberately |
| Long-lived JWTs without revocation | Can't log out a stolen token |

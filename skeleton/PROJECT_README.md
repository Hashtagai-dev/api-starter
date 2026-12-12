# <Product name>

<One sentence: which product this API serves and who calls it.>

## Run locally

```bash
pnpm install
docker compose -f infra/docker-compose.yml up -d
pnpm db:migrate && pnpm db:seed
pnpm dev
```

## Map

| Folder | What it is |
|---|---|
| `src/modules` | Feature modules |
| `src/common` | Cross-cutting: errors, pagination, idempotency, guards |
| `src/infra` | Database, Redis, queues, telemetry |
| `src/jobs` | Background workers |
| `db/migrations` | Schema changes |
| `test/` | Integration and e2e tests |
| `specs/` | What we build and why |

Each folder has its own README. Read it before changing that folder.

## Rules

- Modules own their data.
- Validate inputs; declare outputs.
- Problem-details errors.
- Cursor pagination, bounded.
- Idempotency keys on retryable writes.
- Outbox for side effects.
- Pages compose components. Every screen has loading, empty, error and content states.

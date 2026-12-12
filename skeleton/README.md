# skeleton/

The folder tree of the **project you will create**, with the README of each folder at the same
path (`skeleton/src/modules/README.md` → `src/modules/README.md`). `PROJECT_README.md` becomes the
root `README.md`. Skill: `folder-readmes`.

The default stack is shown. For other stacks, keep the same folders and rules
(`start/stack.md` maps them).

```
<project>/
├── README.md                    ← PROJECT_README.md
├── src/
│   ├── main.ts                  bootstrap: config, logger, OpenAPI, shutdown hooks
│   ├── app.module.ts
│   ├── config/                  typed config from env (validated at boot)
│   ├── common/                  errors (problem details), pagination, idempotency, guards, interceptors, request id
│   ├── infra/                   db (Drizzle), redis, queue, mailer, storage, telemetry
│   ├── modules/
│   │   ├── auth/                sessions/JWT, OAuth, password reset, email verification
│   │   ├── users/
│   │   ├── api-keys/
│   │   ├── <feature>/           controller · service · repository · dto · events · tests
│   │   └── health/
│   └── jobs/                    workers (outbox relay, emails, webhooks)
├── db/migrations/
├── test/                        integration and e2e (Testcontainers)
├── openapi/                     generated spec (checked in for review)
├── infra/                       Dockerfile, compose, CI
└── specs/
```

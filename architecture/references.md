# References

What was studied to write this Blueprint, and what was taken. No code was copied.

| Source | Taken |
|---|---|
| [nestjs/nest samples](https://github.com/nestjs/nest/tree/master/sample) | Module structure, guards, interceptors, pipes, exception filters, Fastify adapter |
| [honojs/hono](https://github.com/honojs/hono) | Lightweight routing and middleware; zod-openapi route definitions |
| [fastapi/full-stack-fastapi-template](https://github.com/fastapi/full-stack-fastapi-template) | Project layout, settings, dependency-injected auth, Alembic migrations, tests |
| Stripe API design | Idempotency keys, cursor pagination (`starting_after`), expandable objects, API keys with prefixes, webhooks with signatures |
| [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) | Problem details for HTTP APIs |
| Zalando RESTful API guidelines | Naming, versioning, compatibility rules |
| Transactional outbox pattern (microservices.io) | Reliable events after commit |

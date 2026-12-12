# Overview

```
 request ─► request id + logger ─► rate limit ─► auth guard (session | JWT | API key) ─► permission guard
         ─► validation pipe (zod) ─► controller ─► service (rules, transaction) ─► repository (Drizzle)
                                                   └─► outbox row (same transaction) ─► relay job ─► queue ─► webhooks / emails / other modules
 errors anywhere ─► exception filter ─► problem details (RFC 9457)
```

## Layers inside a feature module

| Layer | Does | Doesn't |
|---|---|---|
| **Controller** | HTTP: routes, DTOs, status codes, OpenAPI decorators | Business rules, SQL |
| **Service** | Rules, permissions on the resource, transactions, emitting events | HTTP, raw SQL strings |
| **Repository** | Queries (Drizzle), mapping rows ↔ domain objects | Rules |
| **DTOs** | Input schemas (zod) and output shapes | Leak database columns |
| **Events** | `ProjectCreated`, … written to the outbox | Call other modules directly |

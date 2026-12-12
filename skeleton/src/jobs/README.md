# jobs/

The worker entrypoint (`pnpm start:worker`) and its processors: `outbox-relay`, `emails`, `webhooks`,
`cleanup`. Each processor is idempotent (it may run twice) and calls module services, never tables.

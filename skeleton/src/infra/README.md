# infra/ (code)

Adapters to the outside world, each behind a small interface: `db/` (Drizzle client, `withTransaction`),
`redis/`, `queue/` (BullMQ queues and the outbox relay), `mailer/`, `storage/` (S3), `telemetry/` (pino,
OpenTelemetry).

**Does not belong here:** business rules. Deployment files live in the top-level `infra/`.

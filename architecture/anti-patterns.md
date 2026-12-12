# Anti-patterns

| Don't | Why it breaks | Do instead |
|---|---|---|
| Returning database entities | Leaks columns (password hashes), couples clients to the schema | Output DTOs |
| `OFFSET` pagination on big tables | Slow, skips/repeats rows when data changes | Cursors (`pagination.ts`) |
| Different error shapes per endpoint | Clients can't handle errors generically | Problem details with a stable `type` |
| Sending emails/webhooks inside the request transaction | Sent even if the transaction rolls back; slow requests | Outbox + relay (`decisions/003`) |
| Business logic in controllers | Untestable, duplicated | Services |
| Importing another module's repository | Hidden coupling; can't change its tables | Call its service or react to its events |
| Catching errors and returning `200 { success: false }` | Breaks HTTP semantics and monitoring | Proper status codes |
| `console.log` | No levels, no request id, no structure | pino with request id |
| One huge `utils.ts` | Junk drawer | Named modules in `common/` |

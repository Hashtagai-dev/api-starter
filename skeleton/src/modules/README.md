# modules/

One folder per feature: `controller`, `service`, `repository`, `dto/`, `events.ts`, `module`,
`__tests__/`. Starts with `auth`, `users`, `api-keys`, `health`, and `projects` (the example to
copy). How to add one: the skill `add-feature-module`.

**Rule:** import another module only through its exported service or events.

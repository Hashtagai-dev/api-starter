# config/

`env.ts`: a zod schema for every environment variable, parsed once at boot (the app refuses to start with
a clear message when something is missing). Inject the typed config; never read `process.env` elsewhere.

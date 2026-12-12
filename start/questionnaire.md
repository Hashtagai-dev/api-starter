# Questionnaire: ask before building

**How to use it:**
- Ask in **one message**, in the person's language. The questions are written for people who
  have never programmed.
- Skip what the request already answers.
- ★ marks the default.
- Record the answers in `specs/000-foundation/spec.md`.

---

**1. Who will call this API?** (several)
- a) ★ Our own web or mobile app
- b) Other companies' systems (a public API)
- c) Our own internal services

→ b: API keys, versioning, public docs, rate limits per customer, webhooks.

**2. Which language does the team know best?**
- a) ★ TypeScript (NestJS)
- b) TypeScript, as small and fast as possible (Hono)
- c) Python (FastAPI)

**3. How do people log in?** (several)
- a) ★ Email and password
- b) Google / GitHub / Microsoft
- c) Company login (SAML/OIDC SSO)
- d) Magic link by email

**4. Are there different roles?** (e.g. admin, member, viewer)
- a) ★ Yes
- b) No, every user can do the same

**5. Does it need to notify other systems when things change?** (webhooks)
- a) Yes
- b) ★ Not now

**6. Where will it run?**
- a) ★ Docker on a VPS or a container platform (Fly, Render, Railway)
- b) AWS / Google Cloud / Azure
- c) Serverless (Vercel, Cloudflare Workers)

→ c fits Hono best.

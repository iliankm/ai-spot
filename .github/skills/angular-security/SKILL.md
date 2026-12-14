---
name: angular-security
description: Use when reviewing Angular application security, authentication boundaries, XSS, CSP, secrets, and browser-side data handling.
---

# Angular security

- Treat all external data as untrusted.
- Never bypass Angular sanitization unless the security implications are fully understood and justified.
- Avoid `innerHTML` and dynamic HTML when ordinary templates suffice.
- Never store secrets in frontend source or bundles.
- Never assume hiding a control provides authorization.
- Backend authorization is authoritative.
- Keep tokens and session handling aligned with the application's security architecture.
- Protect against XSS and unsafe URL/resource injection.
- Consider CSP and Trusted Types where appropriate.
- Do not put sensitive information into logs, analytics payloads, URLs, or client-side persistent storage unnecessarily.
- Keep dependencies current according to the repository's dependency-management process.

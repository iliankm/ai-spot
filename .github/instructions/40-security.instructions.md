---
applyTo: "**"
---

# Security instructions

- Never hard-code or commit secrets, credentials, tokens, or private keys. Keep sensitive configuration in approved secret stores or environment-specific configuration.
- Validate untrusted input at trust boundaries and use safe, parameterized APIs. Avoid injection, XSS, CSRF, SSRF, insecure deserialization, and unsafe file or URL handling.
- Apply least privilege. Treat authentication and authorization as separate concerns and enforce access control on the server side.
- Do not log secrets, authorization headers, sensitive tokens, or unnecessary personal data. Avoid exposing internal errors or sensitive details to clients.
- Prefer secure framework defaults. Do not disable security controls to simplify development or testing; use safe test-specific configuration instead.
- Consider dependency vulnerabilities and data exposure when changing security-sensitive behavior. Add tests for authorization, validation, and failure cases relevant to the change.
- Use `/secure-coding` for cross-cutting security work, plus `/angular-security` or `/spring-security` for the relevant framework.

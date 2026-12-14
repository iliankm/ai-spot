---
name: spring-security
description: Use when implementing or reviewing Spring Security, authentication, authorization, OAuth2/JWT, method security, and access-control behavior.
---

# Spring Security

Authentication answers "who are you?".
Authorization answers "what are you allowed to do?"

Keep them separate.

## Rules

- Default deny for protected resources.
- Enforce authorization server-side.
- Prefer framework-provided authentication mechanisms.
- Validate issuer, audience, signature, expiration and relevant claims for JWT-based systems.
- Keep token validation configuration centralized.
- Do not trust user-supplied roles/permissions from arbitrary request fields.
- Apply method-level authorization for sensitive business operations when appropriate.
- Avoid logging bearer tokens, cookies, credentials or raw authorization headers.
- Return appropriate responses without leaking authorization policy details.

## CSRF/CORS

Do not disable CSRF or loosen CORS simply to make a frontend integration work.
Choose the correct model for browser sessions vs bearer-token APIs.

## Testing

Test both allowed and denied access paths.
Include privilege-boundary regression tests for important resources.

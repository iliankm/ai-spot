---
name: secure-coding
description: Use when reviewing implementation for application-security weaknesses across frontend and backend code.
---

# Secure coding review

Check:
- authentication
- authorization / IDOR
- input validation
- injection
- XSS
- CSRF/CORS
- SSRF
- insecure deserialization
- secrets exposure
- sensitive logging
- dependency vulnerabilities
- unsafe file handling
- path traversal
- race conditions
- insecure defaults
- excessive privileges
- tenant/data isolation

For each risk, identify the trust boundary and the attacker-controlled input.
Prefer framework-supported defenses over custom security code.
Never remove a security control solely to make tests or development easier.

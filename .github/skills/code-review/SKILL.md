---
name: code-review
description: Use when reviewing a PR, diff, branch, or code change. Focus on genuine defects, security issues, regressions, and maintainability risks.
---

# Code review protocol

Review in this order:

1. Correctness
2. Security
3. Data integrity/concurrency
4. API/contract compatibility
5. Error handling
6. Tests
7. Performance
8. Maintainability
9. Style

For each finding:
- identify the concrete problem;
- explain why it matters;
- point to the affected code;
- propose a practical fix.

Do not report subjective style preferences as defects unless they violate project conventions.

Look specifically for:
- null/empty edge cases
- race conditions
- transaction mistakes
- authorization gaps
- incorrect HTTP semantics
- resource leaks
- N+1 queries
- brittle tests
- missing validation
- backward-incompatible contract changes
- swallowed exceptions
- secrets/sensitive-data leakage
- broken error handling

Prefer a short list of high-confidence findings over many speculative comments.

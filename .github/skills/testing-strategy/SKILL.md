---
name: testing-strategy
description: Use when deciding what unit, integration, contract, or E2E tests should be added or changed.
---

# Testing pyramid

Choose the cheapest reliable test level:

- Pure business rule -> unit test
- Framework boundary -> slice/integration test
- Database behavior -> real database/Testcontainers where practical
- Critical browser journey -> Cypress E2E
- Cross-service contract -> contract/integration test when justified

Avoid testing the same implementation detail at multiple levels.

For every change ask:
- What can break?
- At which boundary can it break?
- What is the cheapest deterministic test that proves the behavior?

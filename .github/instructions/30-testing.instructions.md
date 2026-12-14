---
applyTo: "**/*.spec.ts,**/*.test.ts,**/*.cy.ts,**/*Test.kt,**/*Tests.kt,**/test/**"
---

# Testing baseline

- Use `/testing-strategy` to choose test levels and the relevant framework skill (`/angular-testing`, `/angular-testing-cypress`, or `/spring-testing`) when applicable.
- Tests should describe observable behavior.
- Keep tests deterministic and independent.
- Prefer meaningful assertions over snapshot-heavy tests.
- Use unit tests for pure logic, integration tests for framework/infrastructure behavior,
  and E2E tests for critical user journeys.
- Cover happy paths and important edge cases, including validation, authorization, and integration boundaries where relevant.
- Avoid excessive mocking of the code under test. Prefer real infrastructure through Testcontainers for persistence behavior when practical.
- Keep unit tests fast and focused; reserve end-to-end tests for critical user journeys.
- Avoid brittle selectors, timing sleeps and tests that depend on execution order.
- When fixing a bug, add a regression test whenever practical.
- Run focused tests first. Run broader suites when the change crosses modules, public contracts, or architecture boundaries.
- Report only tests that were actually run, and state clearly when a relevant check could not be run.

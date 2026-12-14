---
name: angular-testing-cypress
description: Use when creating or reviewing Cypress E2E tests for Angular applications and critical user journeys.
---

# Cypress E2E strategy

Use Cypress for browser-level user journeys, not as a replacement for unit/integration tests.

## What belongs in E2E

Prioritize critical flows such as:
- authentication
- navigation between major features
- create/edit/delete workflows
- important validation
- authorization behavior visible to the user
- critical search/filter/sort flows
- error recovery for important journeys

Do not test every branch in E2E if the same behavior can be verified faster at unit/integration level.

## Selectors

Prefer stable selectors:
- semantic roles / accessible queries where the project's Cypress setup supports them
- dedicated `data-testid` / `data-cy` attributes for stable application contracts

Avoid:
- CSS class selectors tied to styling
- generated Angular attributes
- DOM depth selectors
- text selectors when text is volatile

## Test independence

Each test should establish the state it needs.
Do not depend on another test's execution order.

Prefer API/database setup or deterministic test fixtures over long UI setup sequences.

## Timing

Never use arbitrary `cy.wait(5000)`-style sleeps to solve synchronization.
Wait for observable conditions or alias network requests.

## Network

Use `cy.intercept()` intentionally:
- verify important requests
- provide deterministic responses where appropriate
- simulate important failure states
- avoid turning every E2E test into a mocked integration test

Use real backend integration tests for contract confidence where appropriate.

## Flake prevention

- Make test data unique and disposable.
- Avoid shared mutable state.
- Control clocks only when necessary.
- Avoid race-prone assertions.
- Keep tests focused.
- Capture useful diagnostics on failure.

## Test organization

```text
cypress/
  e2e/
    auth/
    orders/
    customers/
  fixtures/
  support/
```

Keep reusable commands small and well named. Do not hide substantial test behavior inside custom commands.

---
name: angular-testing
description: Use when creating or reviewing Angular unit and component tests.
---

# Angular unit/component testing

Test behavior and public contracts.

Prioritize:
- rendering of important states
- user interactions
- emitted events / state transitions
- validation
- service behavior
- error/loading/empty states
- important route behavior

Avoid tests that merely assert private implementation details.

## Test design

- One behavior per focused test.
- Use descriptive names.
- Arrange, act, assert.
- Keep fixtures minimal.
- Mock external boundaries, not every internal function.
- Prefer real Angular primitives when they make the test clearer and stable.
- Keep asynchronous tests deterministic.

When a defect is fixed, add a focused regression test if the defect is testable at that level.

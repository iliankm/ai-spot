---
applyTo: "**"
---

# General engineering instructions

- Inspect the repository and its instructions before changing architecture, APIs, dependencies, or conventions. Prefer repository evidence over assumptions.
- Follow established conventions unless they conflict with explicit requirements or are demonstrably harmful. Preserve backward compatibility unless a breaking change is requested.
- Make the smallest coherent change that solves the task. Avoid unrelated changes, speculative abstractions, and unnecessary dependencies or configuration.
- Keep behavior explicit and testable. Prefer readable code, focused functions and classes, immutable data, side-effect isolation, explicit dependencies, and small intentional public APIs. Favor composition over inheritance.
- Use intention-revealing names and explicit domain types where they improve clarity. Avoid compressed code, duplicated business rules, unnecessary magic values, and abstractions without a concrete benefit.
- Keep concerns separated.
- Comments should explain why, not restate what the code does. Remove dead code and obsolete comments when touching the relevant area.
- Do not invent requirements, contracts, schemas, configuration, library behavior, or test results. If missing information materially affects the solution, inspect the repository and state necessary assumptions.
- Keep error handling at the boundary that can interpret the failure. Do not catch exceptions just to rethrow them, silently hide failures, or return success-shaped defaults.
- Treat security, observability, accessibility, performance, and maintainability as part of correctness. Do not weaken validation, typing, tests, or security controls to make a change pass.
- Use relevant skills for the task: `/code-review`, `/software-task-analysis`, `/testing-strategy`, `/secure-coding`, and `/refactoring`.

## Before implementation

For non-trivial work, identify the behavior that must change, affected modules and dependencies, existing analogous implementations, contract or data changes, and relevant security, performance, accessibility, migration, testing, and operational implications. Implement in coherent steps and validate as you go.

## Validation and handoff

- Use the repository's formatter, linter, build, and focused tests for changed code. Broaden checks when the change crosses module or architectural boundaries.
- Inspect the final diff for accidental changes.
- Report exactly which checks were run and passed; distinguish unrun or blocked checks. Never claim validation that did not happen.

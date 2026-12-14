---
name: angular-architecture
description: Use when designing or refactoring Angular application structure, especially feature-based architecture, routing, dependency boundaries, and state ownership.
---

# Angular feature architecture

## Default structure

Prefer feature-based organization:

```text
src/app/
  core/
    auth/
    http/
    config/
    layout/
  shared/
    ui/
    pipes/
    directives/
    utils/
  features/
    orders/
      pages/
      components/
      data-access/
      state/
      models/
      routes.ts
    customers/
      ...
  app.routes.ts
  app.config.ts
```

Do not create broad folders such as `components/`, `services/`, and `models/` containing unrelated features.

### Core

Use `core` for application-wide infrastructure and singleton concerns:
- authentication/session integration
- HTTP interceptors
- global configuration
- application shell/layout
- infrastructure that is genuinely cross-feature

Do not put feature business logic into `core`.

### Shared

Use `shared` for genuinely reusable, feature-agnostic UI primitives, directives,
pipes and utilities. Shared code must not depend on feature code.

### Features

A feature owns its UI, orchestration, data access, state and domain-facing models
when those concepts are specific to that feature.

Keep feature internals private when possible.

## Dependency direction

Prefer:

```text
app shell
  -> features
      -> shared/core
```

Avoid:

```text
feature A -> feature B internals
```

If features need to communicate, prefer explicit shared contracts, router state,
application-level state, or a small shared abstraction rather than importing
private implementation details.

## Routing

- Use lazy loading for meaningful feature boundaries.
- Keep route definitions close to the feature where practical.
- Route guards should enforce navigation/security policy, not contain business workflows.
- Avoid eager-loading large feature areas without a reason.

## State

Choose the smallest state mechanism that solves the problem:
1. component-local state
2. feature-local signal state
3. feature service/store
4. application/global state only when genuinely global

Do not introduce a global store solely because state exists.

## Refactoring rule

Before moving folders, inspect imports, route configuration, tests and public exports.
Prefer incremental structural changes over repository-wide churn.

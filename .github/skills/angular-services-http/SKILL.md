---
name: angular-services-http
description: Use when implementing Angular HTTP clients, data-access services, interceptors, error handling, and RxJS/signal boundaries.
---

# Angular HTTP and data access

Keep transport concerns separate from presentation concerns.

Prefer:

```text
component
  -> feature facade/state
      -> data-access service
          -> HttpClient
```

The exact layers can be reduced when the feature is small.

## HTTP

- Type request and response contracts.
- Keep endpoint construction in one place.
- Do not scatter raw URLs across components.
- Centralize cross-cutting concerns with interceptors where appropriate.
- Map transport DTOs to domain/UI models when the distinction provides value.
- Treat HTTP responses as untrusted external data.

## Errors

Distinguish:
- validation/client errors
- authentication/authorization errors
- not found
- conflict/business rule violations
- transient server/network failures

Do not turn all errors into a generic "something went wrong".

## RxJS

- Use operators to express asynchronous behavior clearly.
- Avoid nested subscriptions.
- Avoid manual subscription management when lifecycle-aware APIs are available.
- Do not use `shareReplay` blindly; understand cache lifetime and invalidation.
- Keep streams cold/hot semantics intentional.

## Signals

Use signals for local synchronous state and derive values with computed signals.
Bridge RxJS and signals at explicit boundaries rather than mixing paradigms indiscriminately.

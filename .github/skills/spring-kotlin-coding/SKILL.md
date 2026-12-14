---
name: spring-kotlin-coding
description: Use when writing or reviewing Kotlin code in Spring applications, including null safety, immutability, coroutines, exceptions, and idiomatic Kotlin.
---

# Kotlin engineering rules

- Prefer `val` over `var`.
- Use nullable types explicitly.
- Avoid `!!` except at tightly controlled boundaries where the invariant is proven.
- Prefer `when` for exhaustive domain decisions.
- Prefer data classes for immutable data carriers.
- Use sealed hierarchies when a closed set of states/errors materially improves correctness.
- Avoid extension-function abuse; extensions should improve locality/readability.
- Avoid excessive scope-function nesting.
- Prefer named functions over clever chained expressions when readability suffers.
- Keep exception handling intentional.

## KDoc

- Use KDoc (`/** ... */`) for public and protected APIs whose behavior or contract matters to callers. Document internal or private declarations when the rationale, invariant, side effects, or non-obvious behavior would otherwise be hard to understand; do not add comments that merely repeat the name or signature.
- Begin with a concise summary. Add detail for meaningful preconditions, state changes, nullability semantics, ordering, units, concurrency guarantees, or edge cases that types and names do not express.
- Document callable parameters with `@param` and non-obvious return semantics with `@return`. Omit `@return` for `Unit`; document only meaningful exceptions with `@throws`. For classes, use `@property` for important properties and `@param` for constructor parameters that are not properties.
- Use KDoc links such as `[TypeName]` and `[functionName]` for relevant declarations, and fenced code blocks for examples. Keep examples minimal, valid, and consistent with the API.
- Prefer Kotlin-appropriate KDoc tags and idioms over Java-specific boilerplate. Avoid redundant tags, undocumented implementation details, and promises the implementation cannot guarantee.
- Keep KDoc synchronized with behavior when changing code. Treat it as part of the API contract, especially for libraries and shared modules.

## Coroutines

If coroutines are used:
- preserve structured concurrency;
- avoid `GlobalScope`;
- do not block coroutine threads with blocking I/O unless using an appropriate dispatcher;
- make cancellation propagate correctly;
- avoid mixing coroutine and reactive styles without a clear boundary.

Use the concurrency model already established by the project unless there is a strong reason to change it.

## Configuration

- Use typed configuration objects where practical.
- Never hard-code credentials.
- Keep environment-specific values externalized.

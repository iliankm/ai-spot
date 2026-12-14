---
applyTo: "**/*.kt,**/*.kts,**/pom.xml,**/build.gradle,**/build.gradle.kts"
---

# Spring Boot + Kotlin baseline

- Use the relevant Spring/Kotlin skills when their scope matches: `/spring-hexagonal-architecture`, `/spring-kotlin-coding`, `/spring-web-api`, `/spring-data-persistence`, `/spring-security`, `/spring-testing`, `/spring-observability`, and `/spring-performance`.
- Prefer constructor injection.
- Prefer immutable data and `val`.
- Model nullability explicitly; do not use `!!` as normal control flow.
- Keep framework code at application/infrastructure boundaries where practical.
- Prefer explicit domain/application boundaries over controllers directly containing business logic.
- Use transactions deliberately and keep transaction boundaries clear.
- Validate input at API boundaries.
- Use structured, consistent API error responses.
- Prefer Kotlin idioms without sacrificing readability.
- Avoid unnecessary reflection, mutable shared state and framework magic.
- Use database migrations for schema changes.
- Test persistence behavior against realistic infrastructure when practical.
- Never expose entities directly as public API contracts when a dedicated API model is warranted.

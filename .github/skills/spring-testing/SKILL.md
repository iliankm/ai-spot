---
name: spring-testing
description: Use when designing or reviewing tests for Spring Boot + Kotlin applications.
---

# Spring testing strategy

Use the smallest test level that gives meaningful confidence.

## Unit

Use for:
- domain rules
- pure transformations
- application logic with well-defined boundaries

Keep them fast and deterministic.

## Slice tests

Use Spring test slices when testing a specific framework boundary:
- MVC/controller behavior
- JSON serialization
- repository behavior
- security configuration

## Integration tests

Use when multiple real components must work together.

Prefer Testcontainers for PostgreSQL or other infrastructure whose behavior matters.
Avoid mocking the database to prove SQL/JPA behavior.

## E2E/acceptance

Use for critical cross-layer business journeys, not every branch.

## Test quality

- Assert business behavior and contracts.
- Avoid excessive mocking.
- Avoid test interdependence.
- Use deterministic test data.
- Verify failure behavior, not only happy paths.
- Add regression tests for fixed defects.

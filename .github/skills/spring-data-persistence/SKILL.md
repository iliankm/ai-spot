---
name: spring-data-persistence
description: Use when implementing Spring Data/JPA persistence, transactions, PostgreSQL access, migrations, and database performance.
---

# Persistence

- Keep persistence concerns out of the domain model when using a persistence adapter.
- Treat transaction boundaries as explicit application behavior.
- Use migrations for schema changes.
- Never modify production schema manually as the normal deployment mechanism.

## JPA/Hibernate

Watch for:
- N+1 queries
- unintended lazy loading
- oversized entity graphs
- accidental cascade operations
- long-lived persistence contexts
- bulk operations with stale managed entities
- inefficient pagination

Do not blindly use `EAGER` fetching to fix lazy-loading problems.

Use projections/fetch strategies intentionally for read use cases.

## Transactions

- Keep transactions reasonably short.
- Avoid external network calls inside database transactions unless explicitly required.
- Understand isolation and locking for concurrent updates.
- Use optimistic/pessimistic locking only when justified.

## Database

- Index based on real query patterns.
- Keep constraints in the database for important invariants where appropriate.
- Use parameterized queries.
- Review query plans for important performance work.

## Migrations

Every schema change should have a deterministic migration.
Never silently alter production data as part of application startup.

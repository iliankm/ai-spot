---
name: postgres-development
description: Use when designing, implementing, reviewing, or operating PostgreSQL schemas, SQL, migrations, queries, and database-backed features.
---

# PostgreSQL development

Start by identifying the PostgreSQL version, schema/migration tooling, application access patterns, and deployment constraints. Follow the repository's conventions and use features supported by its PostgreSQL version.

## Schema and data modeling

- Choose types that represent the domain accurately: use `timestamptz` for instants, `date` for calendar dates, and `numeric` for exact decimal values such as money. Be explicit about time zones and precision at application boundaries.
- Give each table a deliberate primary key. Use foreign keys, `NOT NULL`, `UNIQUE`, and `CHECK` constraints to enforce durable invariants in the database, not only in application code.
- Define deletion and update behavior for foreign keys intentionally; avoid cascading deletes unless they match the domain lifecycle.
- Normalize data by default. Use `jsonb` for genuinely flexible or semi-structured data, not as a substitute for relational constraints or a queryable schema.
- Treat PostgreSQL enums as a lifecycle decision: adding values is straightforward, but removing or reordering them requires care. Prefer a lookup table or a checked text value when values need flexible management.
- Name schema objects consistently and qualify objects with the intended schema where ambiguity or `search_path` changes could affect correctness.

## Migrations and deployments

- Make schema changes through the project's versioned migration system; do not rely on manual production edits or application-startup schema mutation.
- Treat applied migrations as immutable. Add a follow-up migration to correct or extend deployed schema.
- Design deployments for old and new application versions to overlap: expand the schema, deploy compatible code, backfill in bounded batches if needed, then contract obsolete schema in a later release.
- Assess table size, lock behavior, rewrite cost, and rollback strategy before production migrations. Avoid long-running transactions and unbounded data rewrites on busy tables.
- For large tables, consider `CREATE INDEX CONCURRENTLY` where appropriate; account for its transaction restrictions and verify migration-tool behavior.
- Make data migrations restartable or safely repeatable where practical, and monitor progress and failures.

## SQL and correctness

- Bind values as parameters. Never concatenate untrusted input into SQL; dynamic identifiers cannot be value-bound, so select them from a strict allowlist and use the database driver's identifier-quoting facilities.
- State the columns needed instead of selecting `*` in application queries. Keep result sets bounded and use keyset pagination for large or frequently changing result sets when offset pagination is unsuitable.
- Use a transaction for changes that must succeed or fail together. Keep transactions short and avoid holding locks while doing network calls or other slow work.
- Make concurrent updates safe with database constraints and atomic statements where possible. Use row locks or stronger isolation only when needed, and understand their blocking and retry behavior.
- Handle unique-constraint conflicts explicitly, for example with `INSERT ... ON CONFLICT`, rather than relying on a check-then-insert sequence.
- Retry serialization failures or deadlocks only by retrying the complete transaction, with a bound and backoff; ensure retried work is safe to repeat.

## Indexes and query performance

- Add indexes to support measured filters, joins, ordering, and uniqueness requirements. Every index costs storage and adds write and maintenance work.
- Start with B-tree for common equality, range, and ordering queries. Use multicolumn indexes in an order justified by query predicates and sort requirements; consider partial, expression, GIN, GiST, or BRIN indexes only for matching operators and data patterns.
- Validate important or regressed queries with `EXPLAIN (ANALYZE, BUFFERS)`. `ANALYZE` executes the statement; use caution with writes and expensive queries, especially outside a safe environment.
- Read plans rather than assuming an index will be used. Check row-estimate accuracy, scan and join choices, sort/hash spills, buffer reads, and actual row counts.
- Avoid premature tuning. Check application query patterns, round trips, N+1 behavior, connection-pool saturation, and database resource limits alongside individual SQL plans.

## Operations, security, and testing

- Use least-privilege database roles. Separate migration/ownership privileges from routine application access when the deployment model permits it.
- If using row-level security, verify policies for every relevant role and operation; ensure request identity is set and scoped safely within each transaction.
- Parameterize queries, avoid exposing database errors or sensitive values to clients, and do not log credentials or unnecessary personal data.
- Understand autovacuum and statistics maintenance for the workload. Investigate table growth, dead tuples, long-running transactions, and replication lag before changing maintenance settings.
- Define backup and recovery objectives, and periodically verify that backups can actually be restored.
- Test migrations and database behavior against PostgreSQL, preferably the same major version as production. SQLite or mocks do not validate PostgreSQL-specific types, constraints, locking, SQL, or query plans.

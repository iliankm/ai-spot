---
name: spring-jpa-development
description: Use when implementing or reviewing JPA/Hibernate entities, mappings, constraints, relationships, Spring Data repositories, fetching, and persistence tests in Spring applications.
---

# Spring Data JPA development

Use the project's existing Spring, Kotlin, JPA provider, database, migration, and testing versions and conventions. Inspect the schema, migrations, entity mappings, repository interfaces, transaction boundaries, and architecture before changing persistence behavior. Do not treat these recommendations as a reason to restructure a working persistence adapter.

Use `/spring-hexagonal-architecture` for module and port boundaries, `/spring-data-persistence` for transaction and database-wide guidance, `/spring-kotlin-coding` for Kotlin conventions, `/postgres-development` for PostgreSQL-specific design, and `/spring-testing` for broader test strategy.

## Entity design

- Model entities for persistence identity and lifecycle; do not use Kotlin `data class` for JPA entities. Generated `equals`, `hashCode`, and `copy` can conflict with generated IDs, mutable state, and lazy proxies.
- Use the project's Kotlin JPA/no-arg and all-open compiler configuration where needed. Keep constructors and property visibility compatible with the configured JPA access strategy; in Kotlin, use explicit annotation use-site targets such as `@field:` when required.
- Make entity identity explicit. Use a generated primary key or a genuinely immutable, unique natural key according to project conventions. Do not make a mutable business field the entity identity.
- Define `equals` and `hashCode` deliberately if the application needs them. Avoid mutable fields, generated identifiers before persistence, lazy associations, and collections in equality. Ensure behavior is compatible with Hibernate proxies and hash-based collections.
- Do not use entity `copy()` patterns to represent updates. Change managed entities through focused operations that preserve invariants, or map to a new entity deliberately.
- Keep invariants close to the state they protect. Use entity methods for local lifecycle rules; keep cross-aggregate and use-case orchestration in the appropriate application/domain layer.
- Initialize persistent collections to empty collections and expose mutation through intentional methods when appropriate. Keep collection types and mutability compatible with Hibernate.
- Use `@Version` for optimistic concurrency when lost updates are possible and the use case requires detection. Do not add versioning or locking mechanically.
- Keep ORM entities out of public HTTP/API contracts. Map to dedicated DTOs or domain models at the persistence/application boundary.
- Avoid business decisions in entity callbacks (`@PrePersist`, `@PostLoad`, etc.). Use lifecycle callbacks only for narrow persistence concerns that cannot be handled clearly elsewhere.

## Schema constraints and migrations

- Treat database constraints as the final enforcement of durable invariants, including `NOT NULL`, primary/foreign keys, unique constraints, and checks. Application validation improves error messages but cannot prevent concurrent writes from violating an invariant.
- Align mappings with the real schema: nullability, column lengths, numeric precision/scale, enum representation, and generated-value strategy. Prefer explicit mapping where defaults could silently change the schema or data representation.
- Define multi-column uniqueness and indexes in migrations or the established schema-management mechanism. Give constraints intentional names when the project's migration conventions support it.
- Add indexes for measured or expected query patterns, including foreign-key lookup and ordering where appropriate; avoid redundant indexes and indexes without a supporting access pattern. Account for the write and storage cost.
- Use migrations as the source of truth for schema changes. Keep Hibernate schema generation in validation mode where possible; do not use automatic schema update or application startup to mutate production schemas.
- Make migrations deterministic, review their data impact, and follow the project's rollout strategy. For incompatible changes, use an expand/migrate/contract sequence rather than requiring old and new application versions to switch atomically.
- Translate known constraint violations at an application boundary that can explain them. Do not pre-check uniqueness and assume it prevents races; rely on the unique constraint and handle its conflict.

## Relationships and ownership

- Add only relationships needed by the model or persistence use cases. Prefer unidirectional relationships unless navigating the inverse side is a real requirement.
- Know which side owns a bidirectional relationship: the owning side writes the foreign key or join table. Keep both in-memory sides consistent through helper methods, and test that the owning side is persisted.
- Use `LAZY` fetching for associations unless there is a specific, justified use case for another default. In particular, override JPA's eager default for to-one associations where appropriate. Fetch what each read use case needs explicitly.
- Model required versus optional relationships consistently in Kotlin nullability, JPA optionality, join-column nullability, and database constraints. Avoid mismatches that allow invalid in-memory states or fail only at flush time.
- Choose cascade types narrowly. Cascade only operations that should follow the parent's lifecycle; do not use `CascadeType.ALL` by default, and do not cascade removal to shared/reference data.
- Use `orphanRemoval = true` only when the child is privately owned and removing it from the parent's collection means it must be deleted. Do not use it as a generic cleanup mechanism.
- Avoid `@ManyToMany` when the association has attributes, independent identity/lifecycle, authorization rules, or large/complex behavior. Model the link as its own entity with two explicit relationships.
- Avoid unbounded object graphs and cascading across aggregate boundaries. Do not serialize entities directly; it can trigger lazy loads, cycles, and accidental data exposure.

## Repositories and queries

- Keep repositories focused on persistence operations and queries, not application workflows or domain policy. In a ports-and-adapters design, expose a core-owned persistence port and keep Spring Data repositories and JPA entities in the adapter.
- Define repository methods around actual use cases. Use derived query methods for simple, clear predicates; use explicit JPQL/native SQL or a custom repository for queries whose behavior or performance is not obvious.
- Bind values as parameters. Never concatenate untrusted input into JPQL or SQL. For dynamic sort/filter fields, allowlist identifiers; bind parameters cannot safely represent column names.
- Return projections or DTOs for read use cases that do not need a managed entity. Use entity loading when the caller must update aggregate state.
- Use `findById` or a domain-appropriate lookup when absence is expected; make not-found behavior explicit at the boundary. Use `getReferenceById` only when a proxy is intentional and existence is established or deferred by design.
- Understand `save` semantics for new versus detached entities and the provider's `persist`/`merge` behavior. Prefer updating a managed entity within a transaction over mapping changes onto an arbitrary detached instance. Avoid `saveAndFlush` unless an immediate flush is required.
- Keep queries bounded and selective. Avoid loading entire tables or large object graphs for a narrow read. Use stable ordering for pagination, including a unique tie-breaker.
- Use `Slice` or bounded scrolling when a total count is unnecessary; use keyset/seek pagination for large sequential scans when supported and appropriate. Large offset pagination can become increasingly expensive.
- Do not page a collection fetch join; it can multiply rows, produce incorrect pages, or force in-memory pagination. Use a two-step ID/page query followed by a bounded fetch, a projection, or another strategy appropriate to the use case.
- For fetch plans, use projections, entity graphs, or targeted fetch joins intentionally. Check generated SQL and query counts for N+1 behavior; do not fix N+1 by switching all relationships to eager loading.
- Remember that JPQL bulk update/delete bypasses normal entity dirty checking, callbacks, and parts of optimistic-lock behavior. Flush before bulk operations when needed and clear or refresh affected managed state afterward.

## Transactions and persistence context

- Put transactions around application operations that need atomicity, following the repository's existing boundary conventions. Keep them short and avoid remote calls or unrelated work while holding a database transaction.
- Understand proxy-based transaction behavior: self-invocation and non-proxied calls may not apply annotations as expected. Test transaction boundaries where they matter.
- Do not depend on lazy loading outside an intentional transaction. Prefer explicit fetch plans and keep Open Session in View disabled unless the application has a deliberate reason and documented boundary.
- Treat `readOnly = true` as a hint/optimization, not an authorization or immutability guarantee.
- Use pessimistic locks only for a demonstrated contention/consistency need, keep lock scope short, and define how lock timeouts/deadlocks are handled. Prefer optimistic locking for lower-contention updates when conflict detection is sufficient.
- Be explicit about flush timing when constraint errors must be reported within a particular operation. A successful `save` does not necessarily mean SQL has already executed.

## Persistence testing

- Test mappings, constraints, migrations, and provider-specific query behavior against the same database engine and relevant major version used by the application. Prefer Testcontainers when practical; an in-memory substitute may not reproduce production semantics.
- Use repository/data JPA slice tests for focused mapping and query behavior, and integration tests when migrations, transaction wiring, or multiple adapters must work together.
- Test relationship ownership, cascade/orphan behavior, nullability, unique/check constraints, ordering, pagination, and update/flush behavior when those features are introduced or changed.
- Apply real migrations in tests when migration correctness matters. Do not rely on Hibernate auto-creation to prove production migrations work.
- Add focused tests for regression-prone fetch/query behavior. Inspect SQL or query counts when needed to detect N+1 queries and accidental full-graph loading.
- Keep business-rule unit tests independent of the database; a persistence test should verify persistence behavior rather than duplicate pure domain tests.

## Review checklist

- Do mappings, Kotlin nullability, and database constraints agree?
- Are entity identity and equality safe for generated IDs, mutation, and proxies?
- Are relationship ownership, cascade, and orphan-removal semantics intentional?
- Does each query fetch only the data the use case needs, with stable and efficient pagination?
- Are transaction and persistence-context lifetimes explicit?
- Are schema changes represented by deterministic migrations and covered by database-realistic tests?

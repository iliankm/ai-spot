---
name: spring-hexagonal-architecture
description: Use when designing, implementing, or reviewing hexagonal architecture and ports-and-adapters boundaries in Spring Boot and Kotlin applications.
---

# Spring and Kotlin hexagonal architecture

Start by mapping the existing modules, package boundaries, dependency graph, composition root, and tests. Preserve established conventions unless they undermine the intended boundaries; do not restructure a repository just to match a textbook diagram.

## Architecture principles

- Keep business policy inside the domain and application core. Keep frameworks, protocols, persistence technology, and external services at the boundary.
- Make source dependencies point inward: adapters depend on core-owned ports and domain types; core code must not depend on adapter implementations.
- Define ports to express the needs of a use case, not to mirror a vendor API or expose generic CRUD. Add an abstraction at a real boundary; do not create an interface for every class.
- Keep each boundary explicit. Translate external input into application/domain types at entry adapters and translate core results into external representations at exit adapters.
- Keep the composition root responsible for connecting ports to adapter implementations. Avoid service location, hidden global state, and core code that discovers or constructs infrastructure.

## Responsibilities

- **Domain:** own entities, value objects, domain rules, and invariant enforcement. Prefer Kotlin types and behavior; avoid Spring, HTTP, ORM, and database-specific concerns in domain models.
- **Inbound ports / use cases:** describe application operations in the caller's language and accept/return core types. Keep orchestration and authorization decisions explicit; do not let transport DTOs or framework security principals become the core contract.
- **Application services:** implement use cases, coordinate domain behavior and outbound ports, and define the unit of application work. Keep them focused on orchestration rather than duplicating domain rules.
- **Outbound ports:** express what an application use case needs from persistence, identity, messaging, or another external capability. Keep interfaces and data contracts independent of the adapter technology.
- **Inbound adapters:** controllers, message consumers, and CLI handlers translate and validate transport input, invoke inbound ports, and map results/errors to the transport contract. Keep business decisions out of controllers.
- **Outbound adapters:** persistence and external-service adapters implement core-owned ports. Keep ORM entities, repositories, network clients, and vendor error handling here; map between those models and core types explicitly.
- **Infrastructure and boot application:** hold framework configuration and cross-cutting integrations. Use the boot application as the assembly/composition root, not as a second home for business logic.

## Module and dependency boundaries

- Choose modules according to the repository's build and ownership needs; hexagonal architecture does not require a fixed number of modules. Avoid excessive module splitting when package-level boundaries are sufficient.
- Prevent cycles and adapter-to-adapter dependencies. The domain should be the most stable, inward-facing module; application/use-case code should depend only on the domain and required ports.
- Keep framework dependencies out of the core when the project intends a framework-independent core. If an existing module already has framework coupling, identify it honestly and avoid spreading it; propose a boundary correction separately when it is outside the requested scope.
- Put Spring bean registration and security configuration at the edge where practical. If project conventions place annotations on application services, follow them consistently without allowing Spring types to leak into port contracts or domain APIs.
- Keep application transaction boundaries aligned with use-case consistency. An adapter-local transaction can be sufficient for one atomic operation; workflows spanning multiple ports need an explicit transaction strategy that does not make the core depend on Spring.
- Map errors at the boundary that understands them: keep domain/application outcomes meaningful to callers, then translate them to HTTP, messaging, or persistence behavior in the relevant adapter. Do not silently convert failures into success-shaped defaults.

## Common Spring/Kotlin structure

A typical application may place domain models, use-case contracts, and application orchestration in a core area; web and persistence implementations in adapter areas; shared framework configuration in infrastructure; and dependency wiring in a boot application. These may be separate build modules or packages—the important property is the dependency direction, not the names or number of modules.

For example, a web controller can call a core-owned inbound use case; its application service can coordinate a core-owned persistence port; and a persistence adapter can implement that port while mapping between domain types and ORM entities. Use the actual repository's naming, module layout, and test tools, but keep framework and transport types from leaking into core contracts.

Inspect the existing dependency graph and architecture tests rather than assuming the code fully matches its documentation. Treat existing boundary violations as constraints to avoid spreading; correct them only when requested or necessary for the change, and add or strengthen architecture tests when doing so.

## Testing and verification

- Test domain behavior with fast unit tests and no Spring context.
- Test application use cases through their ports, using focused fakes or mocks to verify decisions and interactions rather than Spring wiring.
- Test adapters at their boundaries: persistence against PostgreSQL-compatible infrastructure when database semantics matter, and web adapters for HTTP mapping, validation, and error contracts.
- Add architecture tests for both allowed and forbidden dependencies, including core-to-adapter, domain-to-framework, adapter-to-adapter, and accidental cycles. Keep rules aligned with the actual module/package structure.
- Verify wiring with a small number of Spring integration tests. Do not use a full application context for every unit-level behavior.
- Follow the repository's build and test conventions. Run focused tests first, then broaden verification when module boundaries or application wiring change.

## Implementation checklist

Before adding or changing a component, identify which side of the boundary owns the behavior, which port represents the interaction, and which module should depend on which. Check whether a new DTO/entity conversion is needed, how errors and transactions cross the boundary, and which unit, adapter, integration, or architecture test proves the behavior. Keep the change local and avoid renaming modules or moving broad package trees unless the task calls for it.

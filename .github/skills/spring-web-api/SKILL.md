---
name: spring-web-api
description: Use when implementing or reviewing Spring REST APIs, HTTP semantics, validation, error contracts, pagination, versioning, and API design.
---

# REST API design

## HTTP

Use HTTP semantics correctly:
- GET for retrieval
- POST for creation/actions that are not naturally idempotent
- PUT for full replacement when appropriate
- PATCH for partial modification when the API explicitly supports it
- DELETE for deletion

Use meaningful status codes without overusing exotic codes.

## Contracts

- Define request and response DTOs explicitly.
- Do not expose persistence entities directly.
- Validate request payloads at the boundary.
- Keep response contracts stable and version deliberately.
- Avoid leaking internal exception messages or database details.

## Errors

Use a consistent machine-readable error contract.
Map known business errors to deliberate HTTP responses.
Unexpected errors should be logged with correlation context but should not expose internals.

## Pagination/filtering

Define stable pagination and sorting semantics.
Never rely on nondeterministic database ordering for paginated APIs.
Validate sort fields when clients can supply them.

## Idempotency

For retried commands, consider idempotency and duplicate processing explicitly.

---
name: spring-observability
description: Use when implementing or reviewing production observability in Spring Boot + Kotlin services.
---

# Observability

A production service should make important failures diagnosable.

## Logging

- Use structured logs where the platform supports them.
- Include correlation/request identifiers.
- Log actionable context, not secrets.
- Avoid logging entire request/response bodies by default.
- Use appropriate log levels.

## Metrics

Measure meaningful signals such as:
- request rate
- latency
- error rate
- saturation
- database pool pressure
- important business counters

Do not create high-cardinality labels from user IDs, request IDs or arbitrary input.

## Tracing

Propagate trace/context information across service boundaries where supported.
Do not leak sensitive data into spans.

## Health

Separate liveness from readiness.
Readiness should represent whether the instance can safely receive traffic.
Health checks should not cause expensive dependency storms.

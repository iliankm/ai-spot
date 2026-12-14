---
name: spring-performance
description: Use when diagnosing or improving Spring Boot + Kotlin service performance, concurrency, database access, caching, and JVM behavior.
---

# Spring performance

Measure before optimizing.

Check the complete request path:
HTTP -> application logic -> external calls -> database -> serialization.

Common bottlenecks:
- N+1 queries
- missing indexes
- excessive serialization
- oversized payloads
- connection pool exhaustion
- blocking work on constrained threads
- unnecessary remote calls
- excessive allocations
- cache stampedes

## Concurrency

Use the project's established concurrency model.
Bound concurrency when calling external systems.
Use timeouts and appropriate retry policies.
Retries must consider idempotency and backoff.

## Caching

Cache only data with a clear consistency model.
Define TTL/invalidation.
Avoid caching authorization-sensitive data without considering tenant/user boundaries.

## JVM

Do not tune GC/thread pools/heap settings speculatively.
Use profiling, metrics and load testing for significant tuning.

---
name: angular-performance
description: Use when reviewing or improving Angular runtime, rendering, bundle, lazy-loading, and change-detection performance.
---

# Angular performance

Optimize based on measured or plausible bottlenecks, not fashion.

Check:
- unnecessary change detection
- excessive subscriptions
- large component trees
- eager loading of large features
- bundle size
- expensive template expressions
- large lists without appropriate rendering strategy
- unnecessary object/array recreation
- image/font/script loading
- repeated HTTP requests

Prefer architecture-level fixes such as lazy loading, state ownership cleanup,
and reducing unnecessary work before micro-optimizations.

Do not introduce memoization/caching without considering invalidation and memory cost.

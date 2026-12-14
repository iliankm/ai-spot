---
name: refactoring
description: Use when refactoring existing Angular or Spring/Kotlin code without changing externally observable behavior.
---

# Safe refactoring workflow

1. Identify the current behavior and contract.
2. Find existing tests and add missing characterization tests if necessary.
3. Make one structural change at a time.
4. Keep behavior unchanged.
5. Run focused tests after each meaningful step.
6. Inspect the diff for accidental semantic changes.
7. Remove temporary compatibility code only when safe.

Avoid combining a large refactor with unrelated feature changes.

When improving architecture, prefer incremental extraction and migration over a
big-bang rewrite.

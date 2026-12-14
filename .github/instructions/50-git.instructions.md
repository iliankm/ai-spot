---
applyTo: "**"
---

# Git and change hygiene

- Do not rewrite history or force-push unless explicitly requested.
- Do not modify or revert unrelated work. Keep changes and commits focused.
- Before committing, inspect the diff and relevant tests.
- Keep commit messages short and descriptive. If a commit relates to an issue, put the issue ID at the very beginning, for example: `#123 Fix user lookup`.
- Commit only when asked. Do not commit generated secrets, local environment files, IDE metadata, build output, or dependency caches unless the repository explicitly requires them.

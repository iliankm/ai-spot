---
name: angular-forms
description: Use when implementing Angular forms, validation, reusable form controls, or complex form workflows.
---

# Angular forms

- Prefer strictly typed reactive forms for non-trivial forms.
- Define validation close to the form/domain rule that owns it.
- Distinguish field-level validation from cross-field validation.
- Show validation messages based on meaningful user interaction, not immediately on first render.
- Keep server validation errors distinct from local validation errors.
- Disable submission while an in-flight submission must be prevented from repeating.
- Preserve user-entered values on recoverable failures.
- Do not duplicate the same validation rule in many components.

For reusable controls:
- implement a clear value/disabled contract;
- support keyboard and accessibility requirements;
- avoid leaking implementation details to consumers.

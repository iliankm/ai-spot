---
name: angular-components
description: Use when implementing or reviewing Angular components, templates, signals, inputs/outputs, accessibility, and component boundaries.
---

# Angular component best practices

- Keep components small and cohesive.
- A component should coordinate UI behavior; complex business rules belong outside the template.
- Prefer signal-based local state where appropriate.
- Prefer typed inputs/outputs and explicit contracts.
- Keep templates declarative.
- Avoid calling expensive methods from templates.
- Avoid subscriptions directly in components when Angular/RxJS interop can manage lifecycle safely.
- Prefer framework lifecycle-safe primitives over manual subscription cleanup.

## Template rules

- Use semantic HTML.
- Keep branching and transformations simple.
- Move non-trivial calculations to computed state or component/service logic.
- Do not hide authorization decisions only in the UI.
- Provide loading, empty, error and success states when asynchronous data is rendered.
- Track collections with stable identity.

## Accessibility

Every interactive control must be keyboard accessible.
Use native controls where possible.
Use labels for form fields.
Use ARIA to supplement semantic HTML, not replace it.
Maintain visible focus and sensible tab order.

## Change detection/performance

- Prefer OnPush-compatible design.
- Avoid creating new large objects/arrays unnecessarily during rendering.
- Avoid repeated subscriptions.
- Use lazy rendering/deferred loading when justified by the application.

## Component boundaries

Create a child component when it gives a meaningful contract, reuse boundary,
or complexity reduction. Do not split components mechanically just to make files shorter.

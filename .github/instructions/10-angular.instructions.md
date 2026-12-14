---
applyTo: "**/*.ts,**/*.html,**/*.scss,**/*.css,**/angular.json,**/project.json"
---

# Angular baseline

- Use the relevant Angular skills when their scope matches: `/angular-architecture`, `/angular-components`, `/angular-services-http`, `/angular-forms`, `/angular-testing`, `/angular-testing-cypress`, `/angular-performance`, and `/angular-security`.
- Prefer standalone Angular APIs and current Angular patterns already established by the project.
- Prefer signals for local synchronous UI state and computed state.
- Use RxJS for asynchronous/event streams and interoperability with HTTP and external streams.
- Keep components focused on presentation and orchestration.
- Put business/application logic in services or domain-oriented feature code, not templates.
- Keep templates simple; avoid expensive expressions and unnecessary function calls.
- Prefer `OnPush` where compatible with the project's Angular version and architecture.
- Use typed forms and strict TypeScript settings.
- Avoid `any`; prefer precise types, `unknown`, discriminated unions, or generics.
- Use lazy-loaded feature routes for meaningful application areas.
- Prefer feature-based organization over technical-layer folders.
- Keep SCSS scoped to components where practical and avoid global leakage.
- Ensure keyboard accessibility, semantic HTML, visible focus, labels and ARIA only where needed.
- Add tests for meaningful component behavior, service behavior and critical user journeys.

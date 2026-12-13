---
name: testing-qa-automation
description: >-
  Use this skill when writing or running unit tests (Vitest, Jest, Pytest),
  component tests (Testing Library), end-to-end and visual regression tests (Playwright),
  API tests, accessibility audits, or Lighthouse performance checks.
---

# Testing & Quality Assurance Automation

## Testing Pyramid
1. **Unit Tests (`Vitest` / `Jest` / `Pytest`)**: Pure logic, utilities, Zod/Pydantic schemas, state stores. Fast, deterministic, zero network.
2. **Component & Integration Tests (`Testing Library` + Supertest/httpx)**: Component interactions, form validation, API route handlers, DB/RLS integration.
3. **End-to-End & Visual QA (`Playwright` / Chrome DevTools)**: Critical user journeys, auth flows, responsive viewports (`375x812`, `1440x900`), screenshot comparison, zero console/5xx errors.
4. **Accessibility & Performance**: `axe-core` / Playwright accessibility assertions + Lighthouse CI (Performance, Accessibility, Best Practices, SEO).

## Definition of Done
- Every new feature or bug fix includes automated tests covering happy path + edge/error cases.
- All tests run and pass **after the final edit** before reporting completion.
- Never relax assertions or skip failing tests to force a green build.

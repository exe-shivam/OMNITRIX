# OMNITRIX — Engineering & Automation Workflows

Standardized workflows for the OMNITRIX team inside Google Antigravity.

| Workflow | Lead Agent(s) | Key Skills & MCPs | Verification Gate |
| :--- | :--- | :--- | :--- |
| **1. New Feature Development** | `principal-architect` -> domain engineers -> `qa-engineer` | `frontend-architecture`, `backend-api-engineering`, `database-engineering` | Unit + Integration + E2E tests pass |
| **2. UI Implementation** | `ui-ux-design-engineer` -> `frontend-engineer` | `ui-ux-design-system`, `mobbin`, `playwright` | Mobile & desktop visual QA, WCAG AA, 0 console errors |
| **3. Figma-to-Code** | `ui-ux-design-engineer` | `figma` MCP, `ui-ux-design-system` | Token parity + responsive layout + Storybook story |
| **4. Bug Fixing** | Domain engineer -> `qa-engineer` | `testing-qa-automation` | Failing regression test written first, then fixed & passing |
| **5. Debugging** | Domain engineer + `research-engineer` | `chrome_devtools` / `playwright` / `sentry` | Root cause documented + fix verified end-to-end |
| **6. Code Review** | `code-review-engineer` | `AGENTS.md`, `security-engineering` | Zero duplication, strict types, tests included |
| **7. Security Audit** | `security-engineer` | `security-engineering` (OWASP ASVS) | Auth/RBAC/RLS verified, `npm audit` / `pip-audit` clean |
| **8. DB Migration Review** | `database-engineer` -> `security-engineer` | `database-engineering` | Reversible migration + RLS policies + `EXPLAIN ANALYZE` |
| **9. API Testing** | `backend-engineer` -> `qa-engineer` | `backend-api-engineering`, `postman` | Contract, validation (400/422), authz (401/403) tested |
| **10. Performance Optimization** | `performance-engineer` | `frontend-architecture`, `react-best-practices` | Before/after Lighthouse & query latency benchmarks |
| **11. Documentation** | `documentation-engineer` | `documentation-knowledge`, `context7` | Links, `.env.example`, ADRs, and README verified |
| **12. Pull Request Creation** | `code-review-engineer` + `devops-engineer` | `.github/pull_request_template.md` | Lint, typecheck, tests, build green on `feature/*` |
| **13. Release Preparation** | `devops-engineer` + `security-engineer` | `devops-release-engineering` | Changelog, backup check, human approval for `main` deploy |

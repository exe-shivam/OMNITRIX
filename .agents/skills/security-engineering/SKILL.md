---
name: security-engineering
description: >-
  Use this skill when performing security reviews, implementing authentication/RBAC,
  configuring Supabase RLS, hardening APIs against OWASP ASVS, auditing dependencies,
  or checking for secret leaks and injection vulnerabilities.
---

# Security Engineering (OWASP ASVS Baseline)

## Mandatory Security Controls
1. **Authentication & Session Hygiene**: HttpOnly/Secure/SameSite cookies or short-lived JWTs; enforce MFA/strong password policies; never store tokens in `localStorage` if avoidable.
2. **Authorization (RBAC & RLS)**: Enforce permissions server-side on every endpoint AND via PostgreSQL Row Level Security (RLS). Default-deny all access.
3. **Input & Output Validation**: Strict schema validation (Zod/Pydantic) on all inputs; parameterized queries only (never string-interpolated SQL); sanitize/encode HTML output (prevent XSS).
4. **Rate Limiting & Abuse Protection**: Apply rate limits on auth, AI inference, webhook, and public endpoints.
5. **Secrets & Supply Chain**:
   - Zero hardcoded secrets in code, tests, or configs.
   - Run `npm audit` / `pip-audit` and secret scanning before release.
   - Never weaken sandbox boundaries or grant unnecessary privileges.

## Security Audit Workflow
- Review auth boundaries, RLS policies, env var usage, CORS/CSP headers, and dependency CVEs.
- Classify findings by severity (`Critical`, `High`, `Medium`, `Low`) with concrete remediation.

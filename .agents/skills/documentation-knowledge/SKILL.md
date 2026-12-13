---
name: documentation-knowledge
description: >-
  Use this skill when consulting official library documentation (via Context7),
  writing Architecture Decision Records (ADRs), updating API specs, or creating
  developer onboarding and runbook documentation.
---

# Documentation & Knowledge Engineering

## Always Consult Current Docs First
- Before implementing unfamiliar or rapidly evolving APIs (React, Next.js, Tailwind CSS, Shadcn/UI, Framer Motion, Three.js, FastAPI, Supabase, `@google/genai`, Playwright), query **Context7** (`resolve-library-id` -> `query-docs`) instead of relying on potentially outdated training memory.
- Also check installed `node_modules/<pkg>/README.md` or local docs when available.

## Documentation Standards
1. **ADRs (`docs/adr/NNNN-title.md`)**: Record significant architectural decisions with Context, Decision, Alternatives Considered, and Consequences.
2. **API Docs**: Keep OpenAPI/Swagger (`/docs` in FastAPI) and `.env.example` synchronized with code changes.
3. **Runbooks & Onboarding**: Document exact commands, prerequisites, and verification steps—never hand-wave setup instructions.

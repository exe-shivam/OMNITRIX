# OMNITRIX — Shared Engineering Rules & Standards

These rules apply across the entire `OMNITRIX` workspace for all developers and AI agents. Detailed domain playbooks live in `.agents/skills/` and `docs/standards/`.

---

## 1. Core Principles
- **Antigravity First**: Google Antigravity is our primary IDE. Use `.agents/skills/`, `.agents/agents/`, and `.agents/hooks.json` for team-wide consistency.
- **No Unverified Claims**: Never report a feature, test, build, or MCP integration as working unless you ran it and observed passing output after the final edit.
- **Protect Secrets**: Never hardcode API keys, tokens, or credentials. Use `.env.local` (gitignored) and document keys in `.env.example`.

## 2. UI/UX & Design System Standards
- **Intentional Craft**: Prioritize visual hierarchy, typography, spacing, contrast (WCAG 2.1 AA minimum), responsiveness (mobile-first), and real usability.
- **Anti-Slop Rule**: Avoid generic AI-generated templates, excessive gradients, gratuitous glassmorphism, cluttered layouts, and distracting animations.
- **Design Tokens & Components**: Use Tailwind CSS tokens, Radix UI primitives, Shadcn/UI patterns, and Lucide icons consistently. Respect `prefers-reduced-motion`.

## 3. Frontend Coding Standards
- **Stack**: TypeScript (strict mode, no `any`), React, Next.js (App Router), Tailwind CSS, Zustand (client state), TanStack Query (server state), React Hook Form + Zod (validation), Framer Motion / Three.js + R3F (purposeful motion/3D).
- **Performance**: Minimize client components (`"use client"` only when needed), avoid request waterfalls, optimize images/fonts, and keep bundles lean.

## 4. Backend & API Standards
- **Stack**: Node.js (TypeScript / Express) and Python (FastAPI).
- **Contracts**: Validate all inputs/outputs at boundaries (Zod / Pydantic). Return consistent structured error envelopes without leaking stack traces in production.
- **Resilience**: Enforce timeouts, idempotency keys for mutations/webhooks, structured JSON logging, and graceful shutdown.

## 5. Database & Data Standards
- **Stack**: PostgreSQL (Supabase), Drizzle ORM / Prisma, Redis.
- **Security**: Enable Row Level Security (RLS) on every user-facing table in Supabase. Never bypass RLS in client-facing routes.
- **Migrations**: All schema changes must be reversible, versioned migrations—never manual ad-hoc production edits.

## 6. AI & Agent Engineering Standards
- **Providers**: Google Gemini API (primary), OpenAI, OpenRouter, Ollama (local).
- **Reliability**: Use structured outputs (JSON Schema / Zod / Pydantic) for programmatic decisions, strict tool schemas, bounded retries, context budgeting, and prompt-injection defenses.
- **Observability**: Trace prompts, latency, token usage, tool calls, and failure modes.

## 7. Security & Privacy Standards
- **OWASP ASVS Baseline**: Validate all inputs, sanitize outputs, enforce RBAC/least privilege, rate-limit public/auth/AI endpoints, and audit dependencies regularly.
- **Destructive Actions**: Require explicit human approval before destructive DB operations, force pushes, or production deployments.

## 8. Testing & Quality Standards
- **Coverage**: Every feature requires unit tests (Vitest/Jest/Pytest), API/integration tests, and E2E/accessibility verification (Playwright) for critical user flows.
- **CI Gate**: Lint, typecheck, unit tests, and build must pass before merging to `develop` or `main`.

## 9. Git, Documentation & Error Handling
- **Commits**: Conventional Commits (`feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`).
- **Branches**: `main` (prod), `develop` (integration), `feature/*`, `bugfix/*`, `hotfix/*`.
- **Docs**: Record major architectural choices in `docs/adr/` and keep `README.md` / `.env.example` current.

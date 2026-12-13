# OMNITRIX — Antigravity Engineering Ecosystem

**OMNITRIX** is our team's unified software engineering workspace and Google Antigravity customization ecosystem. It equips UI/UX designers, frontend developers, backend engineers, database engineers, AI/agent engineers, security engineers, DevOps, and QA engineers with shared rules, skills, specialized agents, MCP integrations, CI/CD templates, and lifecycle hooks.

## Repository Structure

```text
OMNITRIX/
├── frontend/          # Next.js, React, TypeScript, Tailwind CSS, Shadcn/UI, Motion, R3F
├── backend/           # Node.js/Express & Python/FastAPI services, WebSockets, workers
├── ai-engine/         # Gemini, OpenAI, Ollama, structured outputs, RAG, agent orchestration
├── database/          # PostgreSQL, Supabase (Auth/Storage/RLS), Drizzle/Prisma migrations
├── integrations/      # MCP server templates, third-party APIs, webhooks
├── automation/        # Shared workflow definitions & scripts
├── tests/             # Unit (Vitest), E2E (Playwright), API, accessibility, visual QA
├── docs/              # Architecture Decision Records (ADR), standards, onboarding
├── .agents/           # Team-synced Antigravity skills, custom agents, and lifecycle hooks
├── .github/           # PR/Issue templates, CODEOWNERS, GitHub Actions CI/CD
├── .gitignore
├── .env.example
└── README.md
```

## Quick Start for Teammates

1. **Clone & Branch**:
   ```bash
   git clone <repo-url>
   cd OMNITRIX
   git checkout develop
   ```
2. **Environment Variables**:
   ```bash
   cp .env.example .env.local
   # Fill in your own credentials — never commit .env.local
   ```
3. **Open in Google Antigravity**:
   Antigravity automatically discovers `AGENTS.md`, `.agents/skills/`, `.agents/agents/`, and `.agents/hooks.json`.
4. **Authenticate Plugins & MCPs**:
   See [Team Onboarding Guide](./docs/TEAM_ONBOARDING.md) for Marketplace plugin sign-ins (Vercel, Mobbin, Supabase, Figma, Sentry, Context7) and local MCP setup.

## Branch Conventions

- `main` — Production-ready releases only (protected, PR + CI required)
- `develop` — Integration branch for verified features
- `feature/<scope>-<short-desc>` — New features
- `bugfix/<scope>-<short-desc>` — Non-urgent bug fixes
- `hotfix/<scope>-<short-desc>` — Urgent production fixes from `main`

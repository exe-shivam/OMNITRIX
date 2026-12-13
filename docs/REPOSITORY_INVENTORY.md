# OMNITRIX — Central Repository Inventory

> **Policy**: Reference repositories are **not** cloned into `OMNITRIX/` source directories. They are documented here for architectural reference, Context7 doc lookups, and selective dependency adoption.

## 1. Local & User GitHub Repositories Audited

| Repository | Location / Remote | Purpose | Status | Disposition |
| :--- | :--- | :--- | :--- | :--- |
| **OMNITRIX** | `/Users/shivamkumar/Downloads/LApLAp King` | Unified Antigravity team engineering ecosystem | **Initialized locally (`main`)** | Primary workspace; ready to push to `exe-shivam/OMNITRIX` upon approval |
| **AETHER** | `/Users/shivamkumar/Downloads/ATHER` (`exe-shivam/AETHER`, private) | Next.js 16 + Tailwind v4 + Supabase + Gemini app + `OMNITRIX_*.md` specs | **Cloned & Active locally** | Reference / domain sibling; keep separate from `OMNITRIX/` |
| **Ingenio-Dig...** | `exe-shivam/Ingenio-Dig...` (private) | GitHub remote repository | **Remote only** | Not cloned locally; ignore for OMNITRIX |
| **MUIT / Test_Subject / SPS / library** | `exe-shivam/*` (public) | Older/public GitHub repositories | **Remote only** | Ignore for OMNITRIX |

## 2. External Reference Repositories (By Domain)

### UI/UX & Frontend
- `shadcn-ui/ui` — Copy-paste Radix + Tailwind component patterns (**Reference / Integrate via CLI per component**)
- `radix-ui/primitives` — Accessible unstyled UI primitives (**Production dependency as needed**)
- `tailwindlabs/tailwindcss` — Utility-first CSS & design tokens (**Production dependency**)
- `motiondivision/motion` — Framer Motion animations (**Production dependency**)
- `lucide-icons/lucide` — Iconography (**Production dependency**)
- `storybookjs/storybook` — Component workbench & visual QA (**Dev dependency**)
- `pmndrs/react-three-fiber` & `mrdoob/three.js` — 3D web experiences (**Production dependency when 3D is used**)
- `vercel/next.js` — Full-stack React framework (**Production dependency**)
- `vercel-labs/agent-skills` — Agent skill patterns (**Reference**)

### Backend, Database & AI
- `expressjs/express` — Node.js REST/middleware framework (**Production dependency for Node services**)
- `fastapi/fastapi` — Python async API framework (**Production dependency for Python services**)
- `vercel/ai` — Unified AI SDK for streaming, tools, structured outputs (**Production dependency**)
- `supabase/supabase` & `supabase-community/supabase-mcp` — Postgres, Auth, Storage, Realtime, RLS (**Platform + Marketplace MCP**)
- `drizzle-team/drizzle-orm` — Type-safe SQL ORM & migrations (**Production dependency**)
- `google-gemini/gemini-cli` — Gemini CLI & agent patterns (**Reference**)
- `langchain-ai/langgraph` & `mastra-ai/mastra` — Stateful agent orchestration (**Reference; adopt only if DAG/checkpointing exceeds AI SDK**)

### Testing & Security
- `microsoft/playwright` & `vitest-dev/vitest` — E2E & unit testing (**Dev dependencies**)
- `OWASP/ASVS` — Application Security Verification Standard (**Reference standard**)

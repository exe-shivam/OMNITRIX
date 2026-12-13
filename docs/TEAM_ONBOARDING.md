# OMNITRIX — Team Onboarding & Synchronization Guide

This guide gives every developer on the team a repeatable, credential-safe setup for **Google Antigravity** and the **OMNITRIX** repository.

---

## 1. Prerequisites (Local Machine)
Install the core runtimes:
- **Git** & **GitHub CLI (`gh`)** — authenticate with your own account: `gh auth login`
- **Node.js (LTS / v20+)** & **npm**
- **Python 3.12+** & **`uv`** (for FastAPI / Python AI services)
- **Docker** (recommended for local Postgres/Redis/containerized backend parity)

## 2. Clone & Configure Workspace
```bash
git clone <OMNITRIX_REPO_URL>
cd OMNITRIX
git checkout develop
cp .env.example .env.local
```
Populate `.env.local` with **your own** API keys and project credentials. Never commit `.env.local` or share personal tokens in git.

## 3. Automatic Team Sync in Google Antigravity
Opening `OMNITRIX/` in Google Antigravity automatically loads:
- **Shared Rules**: `AGENTS.md`
- **Team Skills**: `.agents/skills/*` (9 domain skills)
- **Custom Agents**: `.agents/agents/*` (15 specialized engineering agents)
- **Lifecycle Hooks**: `.agents/hooks.json`

## 4. Global MCP Servers (`~/.gemini/config/mcp_config.json`)
Add the verified stdio MCP servers to your local `~/.gemini/config/mcp_config.json`:
```json
{
  "mcpServers": {
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"]
    },
    "playwright": {
      "command": "npx",
      "args": ["-y", "@playwright/mcp@latest"]
    }
  }
}
```
> Note: `chrome_devtools` is built into Antigravity; do not duplicate it in `mcp_config.json`.

## 5. Recommended Antigravity Marketplace Plugins
Install and authenticate with **your own account** via the Antigravity Plugins Manager:
- **Vercel** (`antigravity-plugins-partners/plugin/vercel-plugin`)
- **Mobbin** (`antigravity-plugins-partners/plugin/mobbin`)
- **Supabase** (`antigravity-plugins-partners/plugin/supabase`)
- **Figma** (`antigravity-plugins-partners/plugin/figma`)
- **Context7** (`antigravity-plugins-partners/plugin/context7`) — *optional if using local `mcp_config.json`*
- **Gemini API** (`antigravity-plugins-official/plugin/gemini-api`)
- **Sentry** (`antigravity-plugins-partners/plugin/sentry`)
- **Postman** (`antigravity-plugins-partners/plugin/postman`)
- **Linear** (`antigravity-plugins-partners/plugin/linear`)
- **Qodo** (`antigravity-plugins-partners/plugin/qodo`)

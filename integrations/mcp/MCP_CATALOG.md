# OMNITRIX — MCP Server Catalog & Integration Guide

## 1. Active / Configured MCP Servers

| Server | Transport | Config Location | Status | Verified Tools |
| :--- | :--- | :--- | :--- | :--- |
| **vercel-plugin_vercel** | Plugin MCP | `~/.gemini/config/plugins/vercel-plugin` | **WORKING** (loaded) | `list_projects`, `list_deployments`, `search_vercel_documentation`, etc. |
| **supabase_mcp** | Plugin MCP | `~/.gemini/config/plugins/supabase` | **WORKING** (verified) | `list_organizations` (`Shivam's Org`), `list_projects`, `apply_migration`, `execute_sql`, etc. |
| **figma_figma** | Plugin MCP | `~/.gemini/config/plugins/figma` | **WORKING** (verified) | `whoami` (`Shivam`, `Shivam Kumar's team`), `get_design_context`, `use_figma`, `generate_diagram`, etc. |
| **chrome_devtools** | Built-in MCP | `~/.gemini/antigravity/mcp/chrome_devtools` | **INSTALLED** (built-in) | `click`, `evaluate_script`, `get_console_message`, `get_network_request`, etc. |
| **context7** | Stdio (`npx -y @upstash/context7-mcp@latest`) | `~/.gemini/config/mcp_config.json` | **CONFIGURED & TESTED** | `resolve-library-id`, `query-docs` |
| **playwright** | Stdio (`npx -y @playwright/mcp@latest`) | `~/.gemini/config/mcp_config.json` | **CONFIGURED & TESTED** | 25 browser automation tools (`browser_navigate`, `browser_snapshot`, etc.) |
| **mobbin_mobbin** | Plugin MCP | `~/.gemini/config/plugins/mobbin` | **BLOCKED (Paid Plan Required)** | Authenticated; MCP tool calls require a Mobbin paid plan |

## 2. Official Marketplace Plugins Recommended for Installation
Install via Antigravity Marketplace (one-click cards provided in final report):
- **Supabase** (`antigravity-plugins-partners/plugin/supabase`)
- **Figma** (`antigravity-plugins-partners/plugin/figma`)
- **Gemini API** (`antigravity-plugins-official/plugin/gemini-api`)
- **Google Developer Knowledge** (`antigravity-plugins-official/plugin/google-developer-knowledge`)
- **Sentry** (`antigravity-plugins-partners/plugin/sentry`)
- **Postman** (`antigravity-plugins-partners/plugin/postman`)
- **Linear** (`antigravity-plugins-partners/plugin/linear`)
- **Qodo** (`antigravity-plugins-partners/plugin/qodo`)
- **Superpowers** (`antigravity-plugins-partners/plugin/superpowers`)

## 3. Optional Remote GitHub MCP Template
We currently use the authenticated `gh` CLI (`exe-shivam`). If you also want GitHub MCP tools inside Antigravity, add the following to `~/.gemini/config/mcp_config.json` using your own PAT (never commit tokens):
```json
"github": {
  "url": "https://api.githubcopilot.com/mcp/",
  "headers": {
    "Authorization": "Bearer ${GITHUB_PERSONAL_ACCESS_TOKEN}"
  }
}
```

# HireBrew for your AI

Official plugins, extensions, skills, and MCP registry metadata for **[HireBrew](https://hirebrew.io/ai)** — search Europe's digital jobs, get résumé matches, and track applications directly from your AI assistant.

- **MCP endpoint (Streamable HTTP + OAuth 2.1):** `https://hirebrew.io/mcp`
- **Documentation & tool reference:** [hirebrew.io/ai](https://hirebrew.io/ai)
- **Guided setup & connection management:** [hirebrew.io/account/ai](https://hirebrew.io/account/ai)

## One-click install

| Client | Install |
|---|---|
| **Cursor** | [![Install MCP Server](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/en/install-mcp?name=hirebrew&config=eyJ1cmwiOiJodHRwczovL2hpcmVicmV3LmlvL21jcCJ9) |
| **VS Code** | [Add to VS Code](https://vscode.dev/redirect?url=vscode%3Amcp%2Finstall%3F%257B%2522name%2522%253A%2522hirebrew%2522%252C%2522type%2522%253A%2522http%2522%252C%2522url%2522%253A%2522https%253A%2F%2Fhirebrew.io%2Fmcp%2522%257D) |
| **Kiro** | [![Add to Kiro](https://kiro.dev/images/add-to-kiro.svg)](https://kiro.dev/launch/mcp/add?name=hirebrew&config=%7B%22url%22%3A%22https%3A%2F%2Fhirebrew.io%2Fmcp%22%7D) |
| **LM Studio** | [![Add MCP Server to LM Studio](https://files.lmstudio.ai/deeplink/mcp-install-dark.svg)](https://hirebrew.io/account/ai/connect/lmstudio) |

Deep link for LM Studio: `lmstudio://add_mcp?name=hirebrew&config=eyJ1cmwiOiJodHRwczovL2hpcmVicmV3LmlvL21jcCJ9`

## HireBrew CLI (`hirebrew`)

Install the standalone HireBrew CLI (macOS / Linux):

```bash
curl -fsSL https://hirebrew.io/install.sh | sh
```

Windows (PowerShell):

```powershell
irm https://hirebrew.io/install.ps1 | iex
```

Homebrew (macOS / Linux):

```bash
brew tap npavlov/hirebrew-ai https://github.com/npavlov/hirebrew-ai
brew install npavlov/hirebrew-ai/hirebrew
```

Then sign in via browser OAuth and start searching:

```bash
hirebrew login
hirebrew search "senior go" --work-mode remote
```

Connect every AI app on your computer at once (Claude Code, Codex, Cursor, VS Code, Devin Desktop/Windsurf, Gemini CLI, Antigravity, Zed) and add the HireBrew skill where they read skills:

```bash
hirebrew setup --dry-run              # show the files it would change
hirebrew setup                        # asks once, backs up each file, then tells you how each app signs in
hirebrew setup --only claude-code,cursor   # only these apps (ids as the plan shows them)
hirebrew setup --remove               # undo exactly what setup added
```

Setup writes no token: each app signs in to HireBrew with OAuth itself. The skills it installed follow the CLI version. The installers offer to run it right away.

Self-updates run automatically once per day (disable with `HIREBREW_NO_AUTO_UPDATE=1`) or on demand via `hirebrew update`. Prebuilt archives and SHA-256 checksums live on [GitHub Releases](https://github.com/npavlov/hirebrew-ai/releases/latest).

## Terminal & CLI setup

### Claude Code (recommended: plugin + skill)

```bash
claude plugin marketplace add npavlov/hirebrew-ai
claude plugin install hirebrew@hirebrew
```

Or connect the MCP server only:

```bash
claude mcp add --transport http --scope user hirebrew https://hirebrew.io/mcp
```

Then run `/mcp` inside Claude Code to sign in to HireBrew.

### Codex

```bash
codex mcp add hirebrew --url https://hirebrew.io/mcp
codex mcp login hirebrew
```

### Antigravity CLI

```bash
agy mcp add --type http hirebrew https://hirebrew.io/mcp
```

### Gemini CLI (extension + guidance)

```bash
gemini extensions install https://github.com/npavlov/hirebrew-ai
```

### Windsurf

```bash
devin mcp add hirebrew https://hirebrew.io/mcp -s user
```

## Chat apps (Claude, ChatGPT, Le Chat, Perplexity)

Open your assistant's custom MCP connector settings, add `https://hirebrew.io/mcp`, and sign in with your HireBrew account via OAuth. For step-by-step instructions, token fallback, and connection status, open [hirebrew.io/account/ai](https://hirebrew.io/account/ai).

## What this repository contains

| Path | Purpose |
|---|---|
| `.claude-plugin/marketplace.json` | Claude Code plugin marketplace (`hirebrew`) |
| `plugins/hirebrew/` | Claude Code plugin manifest, `.mcp.json`, and the `hirebrew` workflow skill (`SKILL.md`) |
| `.cursor-plugin/plugin.json` + `mcp.json` | Cursor marketplace plugin manifest and remote MCP configuration |
| `gemini-extension.json` + `GEMINI.md` | Gemini CLI extension manifest and context instructions |
| `install.sh` + `install.ps1` | One-line macOS/Linux and Windows installers for `hirebrew` CLI (SHA-256 verified) |
| `Formula/hirebrew.rb` | Homebrew formula for `hirebrew` CLI releases |
| `server.json` | Official MCP Registry manifest (`io.hirebrew/jobs`, schema `2025-12-11`) |

## MCP tools

HireBrew exposes 18 tools over Streamable HTTP (`https://hirebrew.io/mcp`). MCP access requires a HireBrew Pro plan (includes a free trial at [hirebrew.io/account/ai](https://hirebrew.io/account/ai)):

- `search_jobs` — Search active European, CIS, and remote digital jobs with catalog filters.
- `get_job` — Read full structured details for one catalog job.
- `list_companies` — Browse hiring companies with remote and visa-sponsor filters.
- `get_company` — Read one company profile, visa sponsor registers, and open-job breakdowns.
- `get_matches` — Rank active jobs matched to your résumé and search profile.
- `list_saved_searches` — Read saved filters, schedules and optional counts since local midnight with explicit `saved_searches:read` permission.
- `get_saved_search` — Inspect one saved search and preview up to 10 new jobs with the same permission. Manage alerts in your account.
- `list_applications` — List tracked applications or bookmarks in your Tracker.
- `get_application` — Read one application's timeline, notes, archived posting, or prep facts.
- `save_application` — Create, update, bookmark, or remove a tracked application.
- `add_application_event` — Record stage moves, interviews, messages, tasks, or follow-ups.
- `get_tracker_stats` — Read funnel statistics, reply rates, and weekly/monthly activity.
- `get_master_resume` — Read your structured Master Résumé with stable entry and bullet IDs.
- `save_master_resume` — Create or update your structured Master Résumé.
- `get_job_gap_context` — Read Master Résumé, job context, 3-bucket gap report, and existing versions in one call.
- `list_tailored_resumes` — List saved tailored résumé versions, optionally filtered by job or application, or read one in full by its id.
- `save_tailored_resume` — Create or update a Fact Gate-verified tailored résumé and get review + PDF/DOCX links.
- `get_limits` — Inspect current plan limits and remaining API quotas.

HireBrew never applies to employers, sends messages on your behalf, or shares your data with third parties.

## Privacy, support, and license

- Docs: [hirebrew.io/ai](https://hirebrew.io/ai)
- Privacy policy: [hirebrew.io/privacy](https://hirebrew.io/privacy)
- Terms of use: [hirebrew.io/terms](https://hirebrew.io/terms)
- Support: `support@hirebrew.io`
- License: [MIT](LICENSE)

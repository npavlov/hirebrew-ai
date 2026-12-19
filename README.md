<p align="center">
  <a href="https://hirebrew.io">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/hero-dark.svg">
      <source media="(prefers-color-scheme: light)" srcset="assets/hero-light.svg">
      <img src="assets/hero-light.svg" alt="HireBrew for your AI — Europe's digital jobs, résumé matches & tracker over MCP and CLI" width="100%">
    </picture>
  </a>
</p>

<p align="center">
  <a href="https://hirebrew.io"><img src="https://img.shields.io/badge/Open-hirebrew.io-F4502E?style=for-the-badge" alt="Open HireBrew"></a>
  <a href="https://hirebrew.io/account/ai"><img src="https://img.shields.io/badge/Connect-MCP%20%2B%20OAuth%202.1-1E1621?style=for-the-badge" alt="Connect MCP"></a>
  <a href="https://github.com/npavlov/hirebrew-ai/releases/latest"><img src="https://img.shields.io/github/v/release/npavlov/hirebrew-ai?include_prereleases&label=CLI&color=2563EB&style=for-the-badge" alt="Latest CLI Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-16A34A?style=for-the-badge" alt="MIT License"></a>
</p>

<p align="center">
  <strong>Works with</strong>&nbsp;&nbsp;
  <a href="#claude-code-recommended-plugin--skill" title="Claude / Claude Code"><img src="https://hirebrew.io/static/logos/claude.svg" height="22" alt="Claude"></a>&nbsp;&nbsp;
  <a href="#chat-apps-claude-chatgpt-le-chat-perplexity" title="ChatGPT"><picture><source media="(prefers-color-scheme: dark)" srcset="https://hirebrew.io/static/logos/chatgpt-dark.svg"><img src="https://hirebrew.io/static/logos/chatgpt.svg" height="22" alt="ChatGPT"></picture></a>&nbsp;&nbsp;
  <a href="#1-one-click-mcp-install" title="Cursor"><picture><source media="(prefers-color-scheme: dark)" srcset="https://hirebrew.io/static/logos/cursor-dark.svg"><img src="https://hirebrew.io/static/logos/cursor.svg" height="22" alt="Cursor"></picture></a>&nbsp;&nbsp;
  <a href="#1-one-click-mcp-install" title="VS Code"><img src="https://hirebrew.io/static/logos/vscode.svg" height="22" alt="VS Code"></a>&nbsp;&nbsp;
  <a href="#gemini-cli-extension--guidance" title="Gemini CLI"><img src="https://hirebrew.io/static/logos/gemini.svg" height="22" alt="Gemini CLI"></a>&nbsp;&nbsp;
  <a href="#windsurf" title="Windsurf"><img src="https://hirebrew.io/static/logos/windsurf.svg" height="22" alt="Windsurf"></a>&nbsp;&nbsp;
  <a href="#antigravity-cli" title="Antigravity"><img src="https://hirebrew.io/static/logos/antigravity.svg" height="22" alt="Antigravity"></a>&nbsp;&nbsp;
  <a href="#2-install-hirebrew-cli-hirebrew" title="Zed"><img src="https://hirebrew.io/static/logos/zed.svg" height="22" alt="Zed"></a>&nbsp;&nbsp;
  <a href="#1-one-click-mcp-install" title="Kiro"><img src="https://hirebrew.io/static/logos/kiro.svg" height="22" alt="Kiro"></a>&nbsp;&nbsp;
  <a href="#1-one-click-mcp-install" title="LM Studio"><img src="https://hirebrew.io/static/logos/lmstudio.svg" height="22" alt="LM Studio"></a>&nbsp;&nbsp;
  <a href="#chat-apps-claude-chatgpt-le-chat-perplexity" title="Le Chat"><img src="https://hirebrew.io/static/logos/lechat.svg" height="22" alt="Le Chat"></a>&nbsp;&nbsp;
  <a href="#chat-apps-claude-chatgpt-le-chat-perplexity" title="Perplexity"><img src="https://hirebrew.io/static/logos/perplexity.svg" height="22" alt="Perplexity"></a>
</p>

<p align="center">
  <a href="https://hirebrew.io">Web App</a> ·
  <a href="https://hirebrew.io/for-you">For You Matches</a> ·
  <a href="https://hirebrew.io/companies/visa-sponsors">Verified Visa Sponsors</a> ·
  <a href="https://hirebrew.io/tracker">Application Tracker</a> ·
  <a href="https://hirebrew.io/account/resume">Résumé Builder</a> ·
  <a href="https://hirebrew.io/ai">MCP Docs</a> ·
  <a href="https://hirebrew.io/pricing">Pricing</a>
</p>

---

Official **MCP plugins, extensions, agent skill, CLI installers, and job-search guides** for **[HireBrew](https://hirebrew.io)** — the European, CIS, and remote digital job-search platform built for both people and AI assistants.

- **MCP endpoint (Streamable HTTP + OAuth 2.1):** `https://hirebrew.io/mcp`
- **AI & MCP documentation:** [hirebrew.io/ai](https://hirebrew.io/ai)
- **Guided setup & OAuth connections:** [hirebrew.io/account/ai](https://hirebrew.io/account/ai)

---

## Without vs. with HireBrew

| Typical job-search setup | With [HireBrew](https://hirebrew.io) + MCP / CLI |
|---|---|
| Stale aggregator reposts, agencies mixed with direct employers, and misleading "Remote" tags | **Direct ATS ingestion** normalized with work mode, `work_from` eligibility, UTC time zones, EUR/month salaries, and agency filtering |
| Guessing whether a company can legally sponsor a UK or Dutch work visa | **Daily verification** against official GOV.UK and Netherlands IND sponsor registers ([browse sponsors](https://hirebrew.io/companies/visa-sponsors)) |
| Copy-pasting job ads into chat and getting hallucinated skills + AI-slop clichés | **Fact Gate résumé tailoring** tied by stable IDs to your Master Résumé, flagging invented metrics, verb drift, and clichés before PDF/DOCX export |
| Scattered spreadsheets where postings disappear before the interview | **Application Tracker** that archives the job posting when you apply, tracks timelines, and measures funnel reply rates |
| Auto-apply bots that spam employers and ruin your reputation | **Human-in-the-loop by design** — HireBrew never auto-applies or messages employers on your behalf |

---

## How it works

```mermaid
flowchart LR
    A["AI Assistant or Terminal<br/>Claude · ChatGPT · Cursor · VS Code<br/>Codex · Gemini · Windsurf · hirebrew CLI"] -->|"OAuth 2.1 + PKCE<br/>Streamable HTTP"| B["HireBrew MCP<br/>https://hirebrew.io/mcp<br/>15 scoped tools"]
    B --> C["Live ATS Catalog<br/>&amp; UK/NL Visa Sponsors"]
    B --> D["For You Semantic<br/>Résumé Matching"]
    B --> E["Fact Gate Résumé<br/>Builder &amp; PDF/DOCX"]
    B --> F["Application Tracker<br/>&amp; Funnel Stats"]
```

---

## Job search guides

> [!TIP]
> Every guide works standalone — and includes exact `hirebrew` CLI commands and MCP prompts you can run in your AI assistant.

| Guide | What you'll learn |
|---|---|
| **[AI Job Search Workflow](guides/ai-job-search-workflow.md)** | Run morning match digests, triage roles, and automate job-search busywork with Claude, ChatGPT, Cursor, or CLI without hurting reply rates |
| **[Tailoring Your Résumé Truthfully](guides/tailoring-your-resume-truthfully.md)** | Master Résumé workflow, 3-bucket skill gap analysis, Six-Second Clarity Gate, Recruiter-Side Risk Map, and cutting AI-slop clichés |
| **[Remote & Tech Jobs in Europe](guides/remote-and-tech-jobs-in-europe.md)** | EU/EEA vs global remote eligibility, permanent vs B2B/EOR contracts, EUR salary normalization, and verified UK/NL visa sponsorship |
| **[Cover Letters & Recruiter Outreach](guides/cover-letters-and-recruiter-outreach.md)** | Crisp 150–200 word cover letters, cold outreach, and recruiter notes grounded in real outcomes instead of filler |
| **[Tracking Applications & Follow-Ups](guides/tracking-job-applications-and-follow-ups.md)** | Measure your job-search funnel, diagnose where applications stall, and set a realistic follow-up cadence |
| **[How ATS Systems Actually Work](guides/ats-and-hiring-pipeline-reality.md)** | Debunking ATS auto-reject myths (Greenhouse, Lever, Ashby, Workday, Personio), clean PDF/DOCX formatting, and why applying early wins |

Browse the full reading order in [guides/README.md](guides/README.md).

---

## Quick start

### 1. One-click MCP install

| Client | Install |
|---|---|
| <img src="https://hirebrew.io/static/logos/cursor.svg" height="18" alt="Cursor">&nbsp; **Cursor** | [![Install MCP Server](https://cursor.com/deeplink/mcp-install-dark.svg)](https://cursor.com/en/install-mcp?name=hirebrew&config=eyJ1cmwiOiJodHRwczovL2hpcmVicmV3LmlvL21jcCJ9) |
| <img src="https://hirebrew.io/static/logos/vscode.svg" height="18" alt="VS Code">&nbsp; **VS Code** | [Add to VS Code](https://vscode.dev/redirect?url=vscode%3Amcp%2Finstall%3F%257B%2522name%2522%253A%2522hirebrew%2522%252C%2522type%2522%253A%2522http%2522%252C%2522url%2522%253A%2522https%3A%2F%2Fhirebrew.io%2Fmcp%2522%257D) |
| <img src="https://hirebrew.io/static/logos/kiro.svg" height="18" alt="Kiro">&nbsp; **Kiro** | [![Add to Kiro](https://kiro.dev/images/add-to-kiro.svg)](https://kiro.dev/launch/mcp/add?name=hirebrew&config=%7B%22url%22%3A%22https%3A%2F%2Fhirebrew.io%2Fmcp%22%7D) |
| <img src="https://hirebrew.io/static/logos/lmstudio.svg" height="18" alt="LM Studio">&nbsp; **LM Studio** | [![Add MCP Server to LM Studio](https://files.lmstudio.ai/deeplink/mcp-install-dark.svg)](https://hirebrew.io/account/ai/connect/lmstudio) |

Deep link for LM Studio: `lmstudio://add_mcp?name=hirebrew&config=eyJ1cmwiOiJodHRwczovL2hpcmVicmV3LmlvL21jcCJ9`

### 2. Install HireBrew CLI (`hirebrew`)

The standalone `hirebrew` CLI connects directly to `https://hirebrew.io/mcp` over OAuth 2.1 and can configure every AI app on your machine in one command.

<p align="center">
  <img src="assets/cli-preview.svg" alt="HireBrew CLI preview showing hirebrew setup and hirebrew matches output" width="100%">
</p>

**macOS / Linux:**

```bash
curl -fsSL https://hirebrew.io/install.sh | sh
```

**Windows (PowerShell):**

```powershell
irm https://hirebrew.io/install.ps1 | iex
```

**Homebrew (macOS / Linux):**

```bash
brew tap npavlov/hirebrew-ai https://github.com/npavlov/hirebrew-ai
brew install npavlov/hirebrew-ai/hirebrew
```

Sign in via browser OAuth and start searching:

```bash
hirebrew login
hirebrew search "senior go" --work-mode remote
```

Connect every installed AI app at once (Claude Code, Codex, Cursor, VS Code, Devin Desktop/Windsurf, Gemini CLI, Antigravity, Zed) and install the HireBrew workflow skill where each app reads skills:

```bash
hirebrew setup --dry-run                   # preview every file setup will touch
hirebrew setup                             # asks once, backs up each file, explains sign-in
hirebrew setup --only claude-code,cursor   # configure only specific apps
hirebrew setup --remove                    # undo exactly what setup added
```

> [!NOTE]
> `hirebrew setup` writes no token: each app signs in to HireBrew with OAuth itself. Installed skills follow the CLI version automatically. Self-updates run once per day (`HIREBREW_NO_AUTO_UPDATE=1` disables) or on demand via `hirebrew update`. Prebuilt binaries and SHA-256 checksums live on [GitHub Releases](https://github.com/npavlov/hirebrew-ai/releases/latest).

### 3. Terminal, CLI & chat clients (manual setup)

#### Claude Code (recommended: plugin + skill)

```bash
claude plugin marketplace add npavlov/hirebrew-ai
claude plugin install hirebrew@hirebrew
```

Or connect the MCP server only:

```bash
claude mcp add --transport http --scope user hirebrew https://hirebrew.io/mcp
```

Then run `/mcp` inside Claude Code to sign in to HireBrew.

<details>
<summary><strong>Codex, Antigravity CLI, Gemini CLI, Windsurf, and Chat apps (Claude, ChatGPT, Le Chat, Perplexity)</strong></summary>

#### Codex

```bash
codex mcp add hirebrew --url https://hirebrew.io/mcp
codex mcp login hirebrew
```

#### Antigravity CLI

```bash
agy mcp add --type http hirebrew https://hirebrew.io/mcp
```

#### Gemini CLI (extension + guidance)

```bash
gemini extensions install https://github.com/npavlov/hirebrew-ai
```

#### Windsurf

```bash
devin mcp add hirebrew https://hirebrew.io/mcp -s user
```

#### Chat apps (Claude, ChatGPT, Le Chat, Perplexity)

Open your assistant's custom MCP connector settings, add `https://hirebrew.io/mcp`, and sign in with your HireBrew account via OAuth. For step-by-step instructions, token fallback, and active connections, open [hirebrew.io/account/ai](https://hirebrew.io/account/ai).

</details>

---

## CLI quick reference

Every command supports `--json` for scripting and pipes cleanly to `jq`.

```bash
# Search catalog jobs (pay in EUR/month)
hirebrew search "backend engineer" --work-mode remote --skill go --min-pay 5500 --posted 7
hirebrew search "product manager" --where germany --level senior --filter visa_sponsorship=true --filter exclude_agencies=true

# Inspect a single job posting in full
hirebrew job <job-uuid>

# Read your personalized "For you" matches
hirebrew matches --band strong --posted 3

# Track applications and inspect funnel health
hirebrew tracker list --tab active
hirebrew tracker list --stalled
hirebrew tracker save --job <job-uuid> --phase applied
hirebrew tracker show <application-uuid> --include prep
hirebrew tracker stats --tz Europe/Berlin

# Check auth, connected scopes, and updates
hirebrew status
hirebrew update --check
```

---

## Example AI prompts

Once connected to `https://hirebrew.io/mcp` (especially with the HireBrew skill installed), try asking your assistant:

- **Morning job digest:** *"Show me new strong matches from the last 24 hours with remote eligibility in the EU and at least 5,500 EUR/month, ranked by fit with concise reasons."*
- **Honest gap check & tailored CV:** *"Check my fit for job `<job-uuid>`, show me what matches, what's supported in my experience, and what's genuinely missing — then save a tailored résumé with no invented claims."*
- **Short cover letter:** *"Using my Master Résumé and job `<job-uuid>`, write a 180-word cover letter focused on the top 3 requirements with real numbers from my experience and zero filler."*
- **Log a recruiter reply:** *"Record a video technical interview on my application for Acme scheduled for Thursday at 14:00 CET."*
- **Weekly search review:** *"Summarize my application funnel for this week in Europe/Berlin, highlight stalled applications, and tell me where my response rate is dropping."*

---

## MCP tools (15)

HireBrew exposes 15 focused tools over Streamable HTTP (`https://hirebrew.io/mcp`). MCP access requires a HireBrew Pro plan (includes a free trial at [hirebrew.io/account/ai](https://hirebrew.io/account/ai)). Authenticated `tools/list` automatically shows only the tools granted by your OAuth scopes.

### Job Discovery, Matching & Playbooks

| Tool | Scope | Purpose |
|---|---|---|
| `search_jobs` | `jobs:read` | Search active European, CIS, and remote digital jobs with structured filters (role, skills, places, work mode, EUR/month pay, visa sponsorship, time zone, seniority, agencies) |
| `get_job` | `jobs:read` | Read full structured details for one catalog job: company facts, requirements, pay ranges, locations, skills, and tracked click-out URLs |
| `get_matches` | `matching:read` | Read your "For you" job matches ranked against your résumé and search profile, with exact `[from, to)` windows for reliable digests |
| `get_playbook` | `any` | Read a versioned HireBrew workflow rubric for your AI (for example, evaluating screening chances against your Master Résumé and a job) |

### Application Tracker

| Tool | Scope | Purpose |
|---|---|---|
| `list_applications` | `applications:read` | List tracked applications or bookmarks in your Tracker (supports `active`/`saved`/`closed`, `stalled`, phase filters, and CSV export on Pro) |
| `get_application` | `applications:read` | Read one application's timeline, private note, archived posting copy, company prep facts, or `.ics` calendar file (Pro) |
| `save_application` | `applications:write` | Create, update, bookmark, bulk-close, or remove a tracked application (supports both HireBrew catalog jobs and external postings) |
| `add_application_event` | `applications:write` | Record idempotent stage moves, interviews, outbound messages, test tasks, or follow-ups (`client_event_id` deduplication) |
| `get_tracker_stats` | `applications:read` | Read funnel statistics, reply rates, median time to first reply, channels, and weekly/monthly activity in your time zone |

### Truthful Résumé Tailoring

| Tool | Scope | Purpose |
|---|---|---|
| `get_master_resume` | `resume:read` | Read your structured Master Résumé with stable entry and bullet IDs |
| `save_master_resume` | `resume:write` | Create or replace your structured Master Résumé |
| `get_job_gap_context` | `resume:read` | Read Master Résumé, target job context, 3-bucket skill gap report, and existing tailored copies in one call |
| `list_tailored_resumes` | `resume:read` | List saved tailored résumé versions, optionally filtered by job or application |
| `get_tailored_resume` | `resume:read` | Read one saved tailored résumé version in full by UUID, including manual web edits |
| `save_tailored_resume` | `resume:write` | Create or update a Fact Gate-verified tailored résumé and receive review + direct PDF/DOCX download links |

---

## Security & privacy

> [!IMPORTANT]
> HireBrew **never** applies to employers, emails recruiters, or shares your data with third parties.

- **Scoped OAuth 2.1:** Clients request only the permissions they need (PKCE S256 + rotating refresh tokens). Manage or revoke access any time at [hirebrew.io/account/ai](https://hirebrew.io/account/ai).
- **Minimal local footprint:** The `hirebrew` CLI is a zero-dependency static binary (`CGO_ENABLED=0`), stores OAuth tokens with `0600` permissions, and verifies installer downloads against published SHA-256 checksums.
- **Data control:** Export or delete your HireBrew account and data whenever you choose ([Privacy Policy](https://hirebrew.io/privacy)).

---

## FAQ

<details>
<summary><strong>Do I need to use AI or the CLI to use HireBrew?</strong></summary>

No. The web app at [hirebrew.io](https://hirebrew.io) gives you full access to job search, verified visa sponsors, "For you" matching, the Application Tracker, and the Résumé Builder. MCP and the CLI are optional ways to bring the same workflow into your editor, chat app, or terminal.
</details>

<details>
<summary><strong>Does HireBrew work outside Europe?</strong></summary>

HireBrew focuses on digital and tech roles across Europe, the CIS, and global/EMEA remote companies. Many listed remote roles accept candidates worldwide or across broad time-zone bands (`work_from`, `tz_min_offset`, `tz_max_offset`).
</details>

<details>
<summary><strong>Will HireBrew invent skills or metrics when tailoring my résumé?</strong></summary>

No. Every tailored copy runs through HireBrew's Fact Gate against your Master Résumé: missing skills are flagged honestly rather than fabricated, and invented metrics, verb inflation, and AI-slop phrases produce explicit warnings.
</details>

<details>
<summary><strong>Is MCP access free?</strong></summary>

Searching jobs, browsing verified visa sponsors, basic tracking, and your account are available on Free. MCP access and advanced Pro tools (planned reminders, CSV/ICS export, unlimited tailoring) are part of HireBrew Pro, which includes a free trial — see [hirebrew.io/pricing](https://hirebrew.io/pricing).
</details>

---

## What this repository contains

| Path | Purpose |
|---|---|
| `assets/` | Adaptive light/dark vector hero banners and CLI terminal preview (`SVG`) |
| `guides/` | Practical job-search, résumé tailoring, European remote/visa, ATS, and AI workflow playbooks |
| `.claude-plugin/marketplace.json` | Claude Code plugin marketplace (`hirebrew`) |
| `plugins/hirebrew/` | Claude Code plugin manifest, `.mcp.json`, and the `hirebrew` workflow skill (`SKILL.md`) |
| `.cursor-plugin/plugin.json` + `mcp.json` | Cursor marketplace plugin manifest and remote MCP configuration |
| `gemini-extension.json` + `GEMINI.md` | Gemini CLI extension manifest and context instructions |
| `install.sh` + `install.ps1` | One-line macOS/Linux and Windows installers for `hirebrew` CLI (SHA-256 verified) |
| `Formula/hirebrew.rb` | Homebrew formula for `hirebrew` CLI releases |
| `server.json` | Official MCP Registry manifest (`io.hirebrew/jobs`, schema `2025-12-11`) |

---

## Links, support, and license

- **HireBrew Web App:** [hirebrew.io](https://hirebrew.io)
- **AI & MCP Documentation:** [hirebrew.io/ai](https://hirebrew.io/ai)
- **Verified Visa Sponsors:** [hirebrew.io/companies/visa-sponsors](https://hirebrew.io/companies/visa-sponsors)
- **About HireBrew:** [hirebrew.io/about](https://hirebrew.io/about)
- **Privacy Policy:** [hirebrew.io/privacy](https://hirebrew.io/privacy)
- **Terms of Use:** [hirebrew.io/terms](https://hirebrew.io/terms)
- **Support:** `support@hirebrew.io`
- **License:** [MIT](LICENSE)

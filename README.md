<p align="center">
  <a href="https://hirebrew.io">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="assets/hero-dark.svg">
      <source media="(prefers-color-scheme: light)" srcset="assets/hero-light.svg">
      <img src="assets/hero-light.svg" alt="HireBrew for your AI — Europe's digital jobs, CV matches & tracker over MCP and CLI" width="100%">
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
  <a href="#claude-code-recommended-plugin--skills" title="Claude / Claude Code"><img src="https://hirebrew.io/static/logos/claude.svg" height="22" alt="Claude"></a>&nbsp;&nbsp;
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
  <a href="https://hirebrew.io/matches">Matches</a> ·
  <a href="https://hirebrew.io/companies/visa-sponsors">Verified Visa Sponsors</a> ·
  <a href="https://hirebrew.io/tracker">Application Tracker</a> ·
  <a href="https://hirebrew.io/account/cv">CV Builder</a> ·
  <a href="https://hirebrew.io/ai">MCP Docs</a> ·
  <a href="https://hirebrew.io/pricing">Pricing</a>
</p>

---

Official **MCP plugins, extensions, agent skills, CLI installers, and job-search guides** for **[HireBrew](https://hirebrew.io)** — the European, CIS, and remote digital job-search platform built for both people and AI assistants.

- **MCP endpoint (Streamable HTTP + OAuth 2.1):** `https://hirebrew.io/mcp`
- **AI & MCP documentation:** [hirebrew.io/ai](https://hirebrew.io/ai)
- **Guided setup & OAuth connections:** [hirebrew.io/account/ai](https://hirebrew.io/account/ai)

---

## Without vs. with HireBrew

| Typical job-search setup | With [HireBrew](https://hirebrew.io) + MCP / CLI |
|---|---|
| Stale aggregator reposts, agencies mixed with direct employers, and misleading "Remote" tags | **Direct ATS ingestion** normalized with work mode, `work_from` eligibility, UTC time zones, EUR/month salaries, and agency filtering |
| Guessing whether a company can legally sponsor a UK or Dutch work visa | **Daily verification** against official GOV.UK and Netherlands IND sponsor registers ([browse sponsors](https://hirebrew.io/companies/visa-sponsors)) |
| Copy-pasting job ads into chat and getting hallucinated skills + AI-slop clichés | **Fact Gate CV tailoring** tied by stable IDs to your Master CV, flagging invented metrics, verb drift, and clichés before PDF/DOCX export |
| Scattered spreadsheets where postings disappear before the interview | **Application Tracker** that archives the job posting when you apply, tracks timelines, and measures funnel reply rates |
| Auto-apply bots that spam employers and ruin your reputation | **Human-in-the-loop by design** — HireBrew never auto-applies or messages employers on your behalf |

---

## How it works

```mermaid
flowchart LR
    A["AI Assistant or Terminal<br/>Claude · ChatGPT · Cursor · VS Code<br/>Codex · Gemini · Windsurf · hirebrew CLI"] -->|"OAuth 2.1 + PKCE<br/>Streamable HTTP"| B["HireBrew MCP<br/>https://hirebrew.io/mcp<br/>20 scoped tools"]
    B --> C["Live ATS Catalog<br/>&amp; UK/NL Visa Sponsors"]
    B --> D["Matches Semantic<br/>CV Matching"]
    B --> E["Fact Gate CV<br/>Builder &amp; PDF/DOCX"]
    B --> F["Application Tracker<br/>&amp; Funnel Stats"]
```

---

## Job search guides

> [!TIP]
> Every guide works standalone — and includes exact `hirebrew` CLI commands and MCP prompts you can run in your AI assistant.

| Guide | What you'll learn |
|---|---|
| **[AI Job Search Workflow](guides/ai-job-search-workflow.md)** | Run morning match digests, triage roles, and automate job-search busywork with Claude, ChatGPT, Cursor, or CLI without hurting reply rates |
| **[Tailoring Your CV Truthfully](guides/tailoring-your-resume-truthfully.md)** | Master CV workflow, 3-bucket skill gap analysis, Six-Second Clarity Gate, Recruiter-Side Risk Map, and cutting AI-slop clichés |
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

Connect every installed AI app at once (Claude Code, Codex, Cursor, VS Code, Devin Desktop/Windsurf, Gemini CLI, Antigravity, Zed) and install the [HireBrew skills](#agent-skills) where each app reads skills:

```bash
hirebrew setup                             # step by step: pick apps and parts, check, confirm
hirebrew setup --dry-run                   # only preview every file setup will touch
hirebrew setup --yes                       # every app found, without questions
hirebrew setup --only claude-code,cursor   # configure only specific apps
hirebrew setup --remove                    # undo exactly what setup added
```

> [!NOTE]
> `hirebrew setup` writes no token: each app signs in to HireBrew with OAuth itself. Installed skills follow the CLI version automatically. Self-updates run once per day (`HIREBREW_NO_AUTO_UPDATE=1` disables) or on demand via `hirebrew update`. Prebuilt binaries and SHA-256 checksums live on [GitHub Releases](https://github.com/npavlov/hirebrew-ai/releases/latest).

### 3. Terminal, CLI & chat clients (manual setup)

#### Claude Code (recommended: plugin + skills)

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
# Choose filters with the arrow keys; it prints the same search as a command
hirebrew search

# Look up a value, and complete flags and values with Tab (zsh, bash, fish, powershell)
hirebrew filters berlin
eval "$(hirebrew completion zsh)"

# Search catalog jobs (pay in EUR/month)
hirebrew search "backend engineer" --work-mode remote --skill go --min-pay 5500 --posted 7 --hide-applied
hirebrew search "product manager" --where germany --level senior --filter visa_sponsorship=true --filter exclude_agencies=true

# Read a job of the last list by its number, or by its ID
hirebrew job 1
hirebrew job <job-uuid>

# Read your personalized "Matches"
hirebrew matches --band strong --posted 3 --hide-applied

# Track applications and inspect funnel health
hirebrew tracker list --tab active
hirebrew tracker list --stalled
hirebrew tracker event --job "$JOB_ID" --phase applied
hirebrew tracker list --job "$JOB_ID"
hirebrew tracker save --id "$APPLICATION_ID" --note "Discuss the remote policy"
hirebrew tracker event "$APPLICATION_ID" --kind interview --due-at "$INTERVIEW_TIME"
hirebrew tracker show "$APPLICATION_ID" --include prep
# Only for a mistake, use the exact timeline ID from show
hirebrew tracker remove-event "$APPLICATION_ID" --event-id "$EVENT_ID"
hirebrew tracker stats --tz Europe/Berlin

# Check auth, connected scopes, and updates
hirebrew status
hirebrew update --check
```

Use the job ID from search for the first submission. Use the application ID from `tracker list` for subsequent events. Dates such as `INTERVIEW_TIME` use RFC 3339 with a time zone. Reuse the same `--client-event-id` UUID and payload on retries. For outgoing messages, pipe the sent text into `tracker event "$APPLICATION_ID" --kind message --direction out --text-stdin`. The CLI only records the message.

### Attach a CV PDF

Run `hirebrew login` once for the CLI if needed. It uses its own authorization, separate from the AI app's MCP login. The default scopes include `resume:read`.

```bash
hirebrew resume export --master --output master.pdf
hirebrew resume export --id "$COPY_ID" --updated-at "$UPDATED_AT" --output cv.pdf
```

Use the saved copy's `id` and `updated_at` from HireBrew. Both commands accept `--updated-at` to stop if the reviewed version changed. Omit it to export the current version. Choose a new path. The CLI prints the path for the file chooser and leaves existing files untouched. With `--json` it returns `path` and `bytes`.

### Confirmed application facts

These permissions are optional. `--scope` replaces the requested set, so include the other scopes you use. This example keeps the default six and requests all four fact and answer permissions.

```bash
hirebrew login --scope "jobs:read matching:read applications:read applications:write resume:read resume:write application_facts:read application_facts:write application_answers:read application_answers:write"
hirebrew facts get --json
hirebrew facts update --question "Time managing engineers?" --type duration --answer "5 years"
hirebrew facts update --question "Why this role?" --answer "The data team" --job "$JOB_ID"
hirebrew facts get --job "$JOB_ID" --compact
hirebrew facts get --job "$JOB_ID" --key "$KEY1" --key "$KEY2"
hirebrew facts update --notice "2 weeks" --available-from 2030-02-01
hirebrew facts update --work-authorized RS=true --needs-sponsorship RS=false
hirebrew facts forget notice_period work_authorization:RS
```

`get` returns permitted global answers and their confirmation times. `--job` includes that job’s answers. `--compact` omits text bodies. Repeat the question and job to correct an answer. Use `--type` for duration, number (integer), boolean, date or text (default). `update` changes only supplied answers. Repeat either country flag for other countries. Pass exact keys from `get` to `forget`. Standard facts use `application_facts:read` and `application_facts:write`. Custom answers need `application_answers:read` to read and `application_answers:write` to edit or remove.

Shell arguments can appear in history or process listings. To keep private values out of arguments, pipe one JSON object into `hirebrew facts update --stdin` or redirect a protected input file. For example, an expected pay update has this shape.

```json
{"expected_pay":{"amount":10000,"currency":"USD","period":"month","basis":"gross","component":"base"}}
```

---

## Agent skills

Each skill does one job. The app picks the right one from your request, or you call it by name (in Claude Code: `/hirebrew-tailor`).

| Skill | Ask it for |
|---|---|
| `hirebrew` | what HireBrew can do from your AI, job search, one job in detail |
| `hirebrew-matches` | the best jobs for your CV, a morning digest of new ones |
| `hirebrew-chances` | an honest answer whether a job is worth applying to |
| `hirebrew-apply` | the whole application: CV, letter, recruiter note, form answers |
| `hirebrew-tailor` | a truthful CV copy for one job, from HireBrew or any other site |
| `hirebrew-letter` | a cover letter built on your real experience |
| `hirebrew-cv` | a review of your Master CV, or an interview that makes it stronger |
| `hirebrew-tracker` | recording replies, interviews and tasks on your applications |
| `hirebrew-interview` | preparation for the next interview round and mock questions |
| `hirebrew-reply` | a reply or follow-up to a recruiter |
| `hirebrew-review` | a weekly report, where applications stall and what to change |

`hirebrew setup` and the Claude Code plugin install all of them. By hand: download [hirebrew-skills.zip](https://hirebrew.io/static/skills/hirebrew-skills.zip); the Claude app takes it as it is (Customize → Plugins → Add → Upload plugin), for other apps copy the folders inside `skills/` to the app's skills folder. The skills need the MCP connection.

---

## Example AI prompts

Once connected to `https://hirebrew.io/mcp` (especially with the HireBrew skills installed), try asking your assistant:

- **Morning job digest:** *"Show me new strong matches from the last 24 hours with remote eligibility in the EU and at least 5,500 EUR/month, ranked by fit with concise reasons."*
- **Honest gap check & tailored CV:** *"Check my fit for job `<job-uuid>`, show me what matches, what's supported in my experience, and what's genuinely missing — then save a tailored CV with no invented claims."*
- **Short cover letter:** *"Using my Master CV and job `<job-uuid>`, write a 180-word cover letter focused on the top 3 requirements with real numbers from my experience and zero filler."*
- **Log a recruiter reply:** *"Record a video technical interview on my application for Acme scheduled for Thursday at 14:00 CET."*
- **Weekly search review:** *"Summarize my application funnel for this week in Europe/Berlin, highlight stalled applications, and tell me where my response rate is dropping."*

---

## MCP tools (20)

HireBrew exposes 20 focused tools over Streamable HTTP (`https://hirebrew.io/mcp`). MCP access requires a HireBrew Pro plan (includes a free trial at [hirebrew.io/account/ai](https://hirebrew.io/account/ai)). Authenticated `tools/list` automatically shows only the tools granted by your OAuth scopes.

### Job Discovery, Matching & Playbooks

| Tool | Scope | Purpose |
|---|---|---|
| `search_jobs` | `jobs:read` | Search active European, CIS, and remote digital jobs with structured filters (role, skills, places, work mode, EUR/month pay, visa sponsorship, time zone, seniority, agencies, `hide_applied`) |
| `suggest_filters` | `jobs:read` | Turn a word into exact filter values (roles, skills, places, companies) with their number of jobs |
| `count_jobs` | `jobs:read` | Count the jobs of a filter set, and of every other option of each filter, without reading them |
| `get_job` | `jobs:read` | Read job details, share `job_url` and inspect `apply` for the preferred source or the reason it is unavailable |
| `open_job_source` | `applications:write` | Record one visit and get the posting URL and Tracker ID. Pass the returned job ID, `apply.source_id` and a new `client_event_id` UUID. Reuse the UUID on retries. Opening a posting does not submit an application. |
| `get_matches` | `matching:read` | Read your "Matches" job list ranked against your CV and search profile, with `hide_applied` filtering and exact `[from, to)` windows for reliable digests |
| `get_playbook` | `any` | Read a versioned HireBrew workflow rubric for your AI (`chances`, `prepare`, `tailor`, `tailor_external`, `letter`, `cv_check`, `cv_interview`, `matches`, `change`, `update`, `app_update`, `app_prep`, `app_reply`) |

### Application Tracker

| Tool | Scope | Purpose |
|---|---|---|
| `list_applications` | `applications:read` | List tracked applications or bookmarks in your Tracker (supports `active`/`saved`/`closed`, `stalled`, phase filters, `had_interview`/`highest_phase`, and CSV export on Pro) |
| `get_application` | `applications:read` | Read one application's timeline, private note, archived posting copy, company prep facts, or `.ics` calendar file (Pro) |
| `save_application` | `applications:write` | Manage notes, bookmarks, external jobs, card removal and bulk changes |
| `add_application_event` | `applications:write` | Record submissions (`job_id`, `phase: "applied"`), stage changes and timeline entries. Reuse `client_event_id` for retries. |
| `remove_application_event` | `applications:write` | Remove one entry or undo a mistaken stage using the event ID from `get_application` |
| `get_application_facts` | `application_facts:read` or `application_answers:read` | Read permitted globals plus optional job-specific answers. Use `mode: "compact"` and fetch selected `keys` for large collections. |
| `update_application_facts` | `application_facts:write` and/or `application_answers:write` | Remember, correct or forget facts and typed answers. Each permission requires an explicit grant. |
| `get_tracker_stats` | `applications:read` | Read funnel statistics, reply rates, median time to first reply, channels, and weekly/monthly activity in your time zone |

### Truthful CV Tailoring

| Tool | Scope | Purpose |
|---|---|---|
| `get_master_resume` | `resume:read` | Read your structured Master CV with stable entry and bullet IDs |
| `save_master_resume` | `resume:write` | Create or replace your structured Master CV |
| `list_tailored_resumes` | `resume:read` | List saved tailored CV versions, optionally filtered by job or application |
| `get_tailored_resume` | `resume:read` | Read one saved tailored CV version in full by UUID, including manual web edits |
| `save_tailored_resume` | `resume:write` | Create or update a Fact Gate-verified tailored CV and receive review + direct PDF/DOCX download links |

## Troubleshooting

### Check prior applications

1. To exclude prior applications in `search_jobs` or `get_matches`, use `hide_applied: ["true"]` in `filters`. Only if the client rejects that input locally, repeat the same authorized search without it and check the returned IDs before presenting the shortlist.
2. With permission to read the Tracker (`applications:read`), group distinct catalog job UUIDs into batches of up to 50. Use `list_applications({"job_id":["<catalog-uuid>"],"limit":50})` once per batch, replacing the example array with all IDs in that batch. Omit `tab`, phase and date filters to include active and closed entries. Compare `items` by `job_id`. Check that `total` equals the number of returned items. Ignore global tab counts.
3. Exclude `applied`, `interviewing`, `offer` and all closed phases. Flag `opened` for review and keep bookmarks without an application visible. Make no writes. Report only exact IDs checked in the Tracker. A missing record cannot rule out an external application.
4. If permission is missing or a batch fails or is incomplete, stop and identify the unchecked IDs. Never describe unchecked jobs as new.

### Check an outdated connection

If your client rejects a supported input or shows an unknown tool, compare its tool names **and inputs** with the server's current `tools/list`. Public discovery shows the full catalog. The signed-in list reflects granted scopes.

- A client that offers the retired `get_job_gap_context` or accepts only `chances` for `get_playbook` may have saved an old schema. Never call the retired tool. For CV comparison use `get_master_resume` and `get_job` with the appropriate read permissions.
- If the connector rejects a supported input before sending it, refresh the tool definitions in the client or ask the workspace administrator to refresh them. Keep existing permissions. In a fresh session check `get_playbook({"name":"prepare"})`. Verify that it returns the `prepare` name, version and text. This is a read-only check. Stop there without running the returned workflow.
- If the server returns `insufficient_scope` or `plan_required`, report the missing permission or plan. Stop the affected operation. Never retry a write to test the connection.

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

No. The web app at [hirebrew.io](https://hirebrew.io) gives you full access to job search, verified visa sponsors, Matches, the Application Tracker, and the CV Builder. MCP and the CLI are optional ways to bring the same workflow into your editor, chat app, or terminal.
</details>

<details>
<summary><strong>Does HireBrew work outside Europe?</strong></summary>

HireBrew focuses on digital and tech roles across Europe, the CIS, and global/EMEA remote companies. Many listed remote roles accept candidates worldwide or from a whole region (`work_from`).
</details>

<details>
<summary><strong>Will HireBrew invent skills or metrics when tailoring my CV?</strong></summary>

No. Every tailored copy runs through HireBrew's Fact Gate against your Master CV: missing skills are flagged honestly rather than fabricated, and invented metrics, verb inflation, and AI-slop phrases produce explicit warnings.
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
| `guides/` | Practical job-search, CV tailoring, European remote/visa, ATS, and AI workflow playbooks |
| `.claude-plugin/marketplace.json` | Claude Code plugin marketplace (`hirebrew`) |
| `plugins/hirebrew/` | Claude Code plugin manifest, `.mcp.json`, and the [agent skills](#agent-skills) (`skills/<name>/SKILL.md`) |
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

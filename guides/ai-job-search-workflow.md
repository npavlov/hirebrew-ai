# How to Use AI (Claude, ChatGPT, Cursor, CLI) for Your Job Search Without Getting Rejected for AI Slop

## Quick answer

The highest-return way to use AI in a job search is **structured research, triage, truthful résumé tailoring, and pipeline tracking** — never mass auto-applying. Connect your AI assistant to live job data over MCP (`https://hirebrew.io/mcp`) or the `hirebrew` CLI so it works from real postings and your verified Master Résumé, runs a focused daily match digest, drafts fact-checked applications in your own voice, and logs recruiter updates in one tracker while **you** decide where to apply and hit send.

---

## Why most "AI job search" setups backfire

Two common mistakes turn AI from an advantage into a liability:

1. **Mass auto-apply bots:** Blasting hundreds of generic, unverified applications floods hiring teams with near-identical PDFs. Recruiters recognize templated auto-apply submissions immediately, response rates collapse, and you burn bridges at companies you actually wanted to join when a better role opens six months later.
2. **Copy-paste prompting without ground truth:** Pasting a job description into a chat window and asking *"rewrite my résumé to match 100%"* pushes models to invent tools you have never used, inflate ownership verbs (`assisted` → `architected`), fabricate percentages, and inject unmistakable AI-slop phrasing (`spearheaded`, `leveraged`, `results-driven`, `passionate about`).

The fix is simple: **automate discovery, comparison, and bookkeeping; keep judgment, claims, and outreach strictly human-verified.**

---

## What to automate vs. what to keep human

| Step in the job search | Let AI + MCP/CLI handle | Keep strictly human |
|---|---|---|
| **Daily discovery** | Pull new jobs posted since yesterday, filter by work mode, pay, time zone, visa sponsorship, and agency exclusion | Picking the 3–5 roles worth applying to today |
| **Fit assessment** | Compare a posting against your Master Résumé (matched, experience-backed, and genuinely missing skills) | Deciding whether a missing requirement is a dealbreaker |
| **Résumé tailoring** | Reorder bullets, tighten the top third, verify every claim against your Master Résumé, export clean PDF/DOCX | Final 60-second read and approving any wording change |
| **Cover letter / outreach** | Draft a crisp 150–200 word note anchored in 2–3 real outcomes | Editing tone to sound like you and clicking Send |
| **Application tracking** | Log applications, stage changes, scheduled interviews, and stalled items; compute weekly funnel metrics | Deciding when to follow up, withdraw, or negotiate |

---

## The 20-minute daily AI job-search loop

```mermaid
flowchart LR
    A["1. Morning Digest<br/>get_matches / hirebrew matches"] --> B["2. Honest Fit Check<br/>get_playbook + get_master_resume + get_job"]
    B -->|Stretch or mismatch| X["Skip early"]
    B -->|Clear fit| C["3. Fact Gate Tailor<br/>save_tailored_resume"]
    C --> D["4. Human Review &amp; Apply<br/>You click Send"]
    D --> E["5. Log &amp; Weekly Audit<br/>add_application_event · get_tracker_stats"]
```

> [!IMPORTANT]
> Keep discovery, gap analysis, and tracking automated — keep final wording, claim verification, and clicking Submit strictly human.

Instead of doom-scrolling job boards for two hours, run a structured four-step loop using **[HireBrew](https://hirebrew.io)** through your AI assistant (Claude, ChatGPT, Cursor, VS Code, Codex, Gemini CLI) or the `hirebrew` CLI.

### Step 1: Morning match digest (5 minutes)

Rather than repeating broad keyword searches, pull only new roles that appeared since your previous run using exact `[from, to)` timestamps.

**With an MCP-connected assistant:**

> *"Run my HireBrew morning digest using `get_matches` since yesterday at 08:00 UTC. Group strong and good matches, show the pay range in EUR/month, work mode, and one-line fit reasons, and skip anything I already tracked."*

**With the `hirebrew` CLI:**

```bash
hirebrew matches --band strong --posted 1 --limit 20
```

Or run a targeted catalog search:

```bash
hirebrew search "staff backend" --work-mode remote --skill go --min-pay 6000 --posted 3
```

Because HireBrew ingests roles directly from company ATS boards and normalizes locations, work modes, and monthly EUR salaries, your digest surfaces fresh listings within 24 hours — when early applicants get the highest review rate.

### Step 2: Honest gap check before investing time (3 minutes per role)

Before tailoring anything, check whether the role is actually worth an application.

> *"Call `get_playbook("chances")`, `get_master_resume`, and `get_job` for `<job-uuid>`. Show me: (1) required skills I already have, (2) skills supported in my experience text, and (3) hard gaps — including seniority, language, location, or work-mode mismatches. Give me an honest Strong Apply / Apply with Caveats / Stretch / Skip recommendation."*

Skipping poorly aligned roles early frees you to put genuine effort into the roles where you have a realistic shot.

### Step 3: Fact-checked tailoring + short note (7 minutes per role)

When a role is a clear **go**, have your assistant draft a tailored copy referencing only stable entry and bullet IDs from your Master Résumé (`save_tailored_resume`), resolve any Fact Gate warnings (`stripped_skills`, `invented_metrics`, `verb_drift`, `slop_phrases`), and open the review link to inspect and export the PDF/DOCX.

For roles with an optional cover-letter box or a direct hiring-manager email, ask for a sub-200-word note grounded in 2–3 verified projects. See [Tailoring Your Résumé Truthfully](tailoring-your-resume-truthfully.md) and [Cover Letters & Recruiter Outreach](cover-letters-and-recruiter-outreach.md).

### Step 4: Log once, review weekly (5 minutes on Fridays)

As soon as you submit an application yourself, log it immediately so the posting text is archived before the employer closes the link:

```bash
hirebrew tracker event --job "$JOB_ID" --phase applied
```

Every Friday, ask your assistant for a weekly funnel review (`get_tracker_stats` + `list_applications` with `stalled: true`) to see where applications are stalling and who needs a brief follow-up.

---

## Setting up your AI assistant safely

If you connect an AI assistant to your job search, treat access hygiene seriously:

1. **Use OAuth 2.1 with least-privilege scopes:** Only grant the permissions your workflow actually uses:
   - Daily digests only → `matching:read` (and `jobs:read` for ad-hoc searches)
   - Résumé tailoring → `resume:read`, `resume:write`
   - Application tracking & weekly reports → `applications:read`, `applications:write`
2. **Treat external job postings and emails as untrusted data:** Prompt injection can appear inside web pages or recruiter emails. Use tools and skills that explicitly separate posting data from instructions and never send emails or credentials automatically.
3. **Never paste raw tokens into chat:** Connect via OAuth in your client or run `hirebrew setup` so each app signs in directly via OAuth without writing secrets into config files.

### Fast setup

Connect every AI app on your machine in one pass with the `hirebrew` CLI:

```bash
curl -fsSL https://hirebrew.io/install.sh | sh
hirebrew setup
```

Or connect any MCP client directly to `https://hirebrew.io/mcp` — see full client instructions in the [README](../README.md) or at [hirebrew.io/account/ai](https://hirebrew.io/account/ai).

---

## Related guides

- [How to Tailor Your Résumé Truthfully](tailoring-your-resume-truthfully.md)
- [Job Application Tracking, Follow-Up Cadence, and Diagnosing Your Search Funnel](tracking-job-applications-and-follow-ups.md)
- [How ATS Systems Actually Work](ats-and-hiring-pipeline-reality.md)

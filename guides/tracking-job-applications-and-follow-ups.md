# Job Application Tracking, Follow-Up Cadence, and Diagnosing Your Search Funnel

## Quick answer

Treat your job search like a measurable funnel, not a blur of browser tabs. Log every application the moment you apply so you **archive the job description before it expires**, record every interview, take-home task, and follow-up date on one timeline, wait **7–10 business days** before a polite nudge (never assume rejection from silence), and review your weekly conversion metrics to see whether your bottleneck is targeting, résumé clarity, or interview preparation.

---

## Why spreadsheets break down after week two

Most candidates start with a plain spreadsheet (`Company | Role | Date | Status`) and abandon it once active conversations pick up. Four practical problems appear fast:

1. **Disappearing job descriptions:** Employers frequently unpublish a posting the day they close inbound applications — right before your technical interview, leaving you unable to review the original requirements or stated salary range.
2. **Lost timeline context:** A single status column (`Interviewing`) hides *which* round happened when, what cover letter or form answers you sent, when a take-home task is due, and how many days have elapsed since the last touchpoint.
3. **No funnel visibility:** Without clean stage history and dates, you can't tell whether your search is slow because you applied to too few roles, because your résumé isn't converting into screens, or because you are stalling after technical rounds.
4. **Forgotten follow-ups:** Good opportunities quietly die when a recruiter gets buried for ten days and you forget to send a brief check-in.

---

## Core pipeline stages that actually help

Keep your stages clean and mutually exclusive so metrics stay trustworthy:

- **Saved / Bookmarked:** Roles worth reviewing closely before applying.
- **Applied:** Application submitted (record date and channel — company careers page, referral, recruiter, LinkedIn, etc.).
- **Interviewing:** Active process (log each round as its own timeline event: *Recruiter screen*, *Hiring manager*, *Technical / System design*, *Take-home task*, *Final panel*).
- **Offer:** Written or verbal offer received.
- **Closed outcomes:**
  - `rejected` — explicit rejection (optionally record the reason: skills/experience, location/visa, pay expectations, role filled/cancelled).
  - `no_response` — closed by you after prolonged silence so active views stay clean.
  - `withdrawn` — you stepped out of the process.
  - `declined` — you declined an offer.
  - `hired` — accepted offer.

---

## Diagnosing your search bottleneck from funnel metrics

```mermaid
flowchart LR
    A["Applied"] -->|"Low reply rate?<br/>Fix targeting &amp; top-third CV"| B["Recruiter Screen"]
    B -->|"Stalling here?<br/>Align pay, visa &amp; scope"| C["Hiring Manager"]
    C -->|"Stalling here?<br/>Check verb drift &amp; STAR depth"| D["Technical / Case"]
    D -->|"Stalling here?<br/>Focus round-specific prep"| E["Offer"]
```

> [!NOTE]
> Silence is **not** automatically a rejection — treat it as a prompt for a calm follow-up after 7–10 business days, and move stale items to `no_response` only after 3–4 weeks.

After 15–25 targeted applications, your funnel numbers tell you **exactly** what to fix instead of guessing:

| Symptom in your funnel | Likely root cause | Concrete fix |
|---|---|---|
| **Low reply rate (< 10%)** on targeted roles | Mismatch in targeting (location/visa/seniority), applying too late, or weak résumé top third | Filter out agency reposts and stale listings; apply within 24–72 hours; tighten top-third stack & outcome proof ([Tailoring Guide](tailoring-your-resume-truthfully.md)) |
| **Strong replies, but stalling after recruiter screen** | Misaligned salary expectations, remote/visa logistics, or unclear scope narrative | Verify remote eligibility and monthly EUR expectations upfront ([Europe Guide](remote-and-tech-jobs-in-europe.md)); prepare a crisp 90-second story of your recent scope |
| **Passing recruiter screen, stalling at hiring-manager call** | Résumé promised scope or domain fit that didn't hold up in deeper questioning | Audit your CV for verb drift; prepare 3–4 concrete STAR project deep dives with real trade-offs and metrics |
| **Reaching technical/case rounds, no offers** | Interview execution, system-design depth, live-coding pacing, or take-home calibration | Focus study time exclusively on the failing round type; debrief immediately after each interview while notes are fresh |
| **Almost no applications sent per week** | Discovery takes too long or perfectionism blocks hitting submit | Switch to a 20-minute daily match digest + Master Résumé workflow ([AI Workflow Guide](ai-job-search-workflow.md)) |

---

## A realistic follow-up cadence

Hiring teams regularly take longer than they promise because of interviewer calendars, budget approvals, or holidays. Silence is **not** automatically a rejection — treat it as a prompt for a short, calm check-in:

| Situation | When to follow up | What to do next |
|---|---|---|
| **Cold application (no reply)** | Optional single nudge after **7–10 business days** (best if you have a recruiter/HM contact) | If still silent after 3–4 weeks, move to `no_response` to keep your active list focused |
| **After a recruiter screen or interview** | **2–3 business days after** the timeline they promised (or 5–7 business days if none was given) | Send one polite 3-sentence check-in; if no reply after another 7–10 business days, send one final close-the-loop note |
| **After submitting a take-home task** | Confirm receipt immediately; follow up after **5 business days** | Ask clearly about expected review timeline |
| **Competing deadline or offer** | **Immediately** | Tell every active company you care about your decision timeline — it often accelerates stalled processes |

---

## Running a 10-minute Friday review with HireBrew

**[HireBrew Tracker](https://hirebrew.io/tracker)** freezes an archived copy of every catalog job when you apply, tracks both HireBrew and external postings, computes reply rates and median time to first reply, and surfaces stalled applications automatically.

**From the `hirebrew` CLI:**

```bash
# Save a new application (archives the posting)
hirebrew tracker event --job "$JOB_ID" --phase applied

# Track an external job found on a company site or referral
hirebrew tracker save --title "Staff Engineer" --company "Acme" --url "https://acme.example/jobs/42" --source referral --phase applied

# Check active and stalled applications
hirebrew tracker list --tab active
hirebrew tracker list --stalled

# Review funnel stats in your time zone
hirebrew tracker stats --tz Europe/Berlin

# Inspect archived posting and company prep facts before an interview
hirebrew tracker show "$APPLICATION_ID" --include posting --include prep

# Correct a mistaken entry by the timeline ID from show
hirebrew tracker remove-event "$APPLICATION_ID" --event-id "$EVENT_ID"
```

**From an MCP-connected AI assistant (Claude, ChatGPT, Cursor, Codex, Gemini CLI):**

> *"Run my weekly HireBrew search report for Monday through Sunday in `Europe/Berlin` using `get_tracker_stats` and `list_applications` (`stalled: true`). Show this week's activity, current funnel, all-time reply rate, and which stalled applications are due for a follow-up."*

---

## Related guides

- [Writing Short Cover Letters and Recruiter Messages That Actually Get Replies](cover-letters-and-recruiter-outreach.md)
- [How to Use AI for Your Job Search Without Getting Rejected for AI Slop](ai-job-search-workflow.md)
- [How ATS Systems Actually Work (and How to Format a Résumé)](ats-and-hiring-pipeline-reality.md)

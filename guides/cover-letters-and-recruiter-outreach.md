# Writing Short Cover Letters and Recruiter Messages That Actually Get Replies

## Quick answer

Keep cover letters and recruiter notes **under 200 words**. Open with the exact role and your single strongest verified qualification, map **2–3 of the posting's top requirements** to concrete projects or numbers from your background, and end with a straightforward ask for a short call. Never repeat your entire résumé, never claim skills you lack, and cut every generic AI cliché (*"I am thrilled to apply"*, *"dynamic team"*, *"passionate self-starter"*).

---

## When a short note actually moves the needle

Most cover letters go unread because they are 450-word essays summarizing a résumé the recruiter already has open. A tight 150–200 word note works best in four specific situations:

1. **You have a non-obvious transition or logistics detail to clarify** (e.g., relocating to Berlin with EU work authorization, moving from agency work to product SaaS, or stepping from Senior to Staff).
2. **The company is a small or mid-sized product team** where the hiring manager reads applications directly inside Greenhouse, Lever, or Ashby.
3. **You are applying to a high-competition remote role** where dozens of qualified candidates share similar keywords on paper.
4. **You are messaging a recruiter or hiring manager directly** alongside an application or referral.

If the application form does not ask for a cover letter and the role is a straightforward exact match, focus your time on perfecting the top third of your résumé instead.

---

## The 4-part, sub-200-word cover letter structure

Every sentence should earn its place:

| Part | Length | What to include |
|---|---|---|
| **1. Hook (Role + strongest proof)** | 1–2 sentences | Exact role title + the single most relevant verified fact that shows you have done this work before |
| **2. Requirement → Proof mapping** | 2–3 short bullets or 1 tight paragraph | Pick the 2–3 hardest requirements from the posting and pair each with a specific tool, project, or real outcome from your career |
| **3. Context / Logistics (only if relevant)** | 1 sentence | Work mode, location/time zone, language fluency, or why this specific product/domain fits your experience |
| **4. Direct close** | 1 sentence | Simple ask for a 15–20 minute intro call — no begging or overly formal sign-offs |

### Example (142 words — real proof, zero filler)

> Hi [Name / Hiring Team],
>
> I'm applying for the **Senior Backend Engineer (Payments)** role. Over the past four years I built and operated Go + PostgreSQL billing services processing 180k daily invoices for European B2B SaaS customers.
>
> Three parts of your posting align closely with work I've already shipped:
> - **Idempotent payment pipelines:** Designed outbox-backed webhook and retry workers that eliminated duplicate charge incidents across Stripe and SEPA flows.
> - **High-load PostgreSQL tuning:** Cut p95 checkout query latency from 640 ms to 95 ms through query plans and partial indexing without adding hardware.
> - **Cross-border compliance:** Worked closely with finance and legal teams on EU VAT invoicing rules across 12 countries.
>
> I'm based in CET (EU work authorized) and work in English. Happy to walk through any of these systems on a quick call next week.
>
> Best,
> [Your Name]

---

## What kills reply rates immediately

- **Opening with AI filler:** *"I am writing to express my enthusiastic interest in joining your innovative, fast-paced team..."* — hiring managers stop reading at line one.
- **Claiming skills you don't have:** If the posting asks for Rust and you only know Go, never pretend otherwise. Highlight your verified systems experience and let the hiring manager decide whether the stack transfer works.
- **Flattery without substance:** *"I've admired Acme's mission for years"* feels hollow unless you can name a real product problem, technical constraint, or customer segment you actually understand.
- **Sending an identical template everywhere:** Leaving the wrong company name or referencing requirements that aren't in the posting is an instant rejection.

---

## Short templates for recruiter outreach & follow-ups

### 1. Direct message to a recruiter or hiring manager after applying (60–90 words)

> Hi [Name], I just applied for the **[Role]** opening on your careers page. Most recently I [one concrete outcome relevant to the role, with stack/scope]. I'm based in [City / Time Zone] and interested in the [specific product/team area]. If you're reviewing applications this week, I'd be glad to share a quick walkthrough of [relevant project] or jump on a 15-minute call.

### 2. Polite follow-up after 7–10 business days of silence (40–60 words)

> Hi [Name], following up briefly on my application for **[Role]** submitted on [Date]. I remain very interested in the team — especially [specific problem from the posting]. Let me know if any additional context on my [relevant area] experience would be helpful while you review candidates.

### 3. Post-interview thank-you note (60–80 words)

> Hi [Name], thanks for taking the time to walk through [specific technical/product topic discussed] today. Hearing how the team handles [concrete challenge mentioned in the call] confirmed why this role is a strong match with my background in [relevant experience]. Looking forward to the next step whenever the team wraps up interviews.

---

## Drafting and tracking notes with HireBrew

If you use **[HireBrew](https://hirebrew.io)** with an MCP-connected AI assistant (Claude, ChatGPT, Cursor, Codex, Gemini CLI):

1. Ask your assistant to use `get_playbook("letter")` for the target `job_id`. If it just tailored your résumé for this job, it can reuse the same Master Résumé and posting. In a new chat it can read both again with `get_master_resume` and `get_job`.
2. Review and edit the draft so it sounds genuinely like you, then **send it yourself** (HireBrew never emails employers on your behalf).
3. Once sent, save the exact text you sent in your [HireBrew Application Tracker](https://hirebrew.io/tracker) via `add_application_event` (`kind: "message"`, `direction: "out"`, `stage_label: "Cover letter"`) so you remember what you wrote before your first call — without copying private recruiter emails into the tracker.

---

## Related guides

- [How to Tailor Your Résumé Truthfully](tailoring-your-resume-truthfully.md)
- [Job Application Tracking, Follow-Up Cadence, and Diagnosing Your Search Funnel](tracking-job-applications-and-follow-ups.md)
- [How to Use AI for Your Job Search Without Getting Rejected for AI Slop](ai-job-search-workflow.md)

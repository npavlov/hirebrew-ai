# How to Tailor Your Résumé for Tech Roles (Without Hallucinating Skills or Sounding Like AI)

## Quick answer

Maintain one comprehensive **Master Résumé** containing every verified role, project, skill, and metric from your career. For each target job, derive a focused tailored copy by sorting requirements into **three buckets** (matched, supported in experience, missing), rewriting only the **top third** and bullet ordering to answer the five risks recruiters screen for in six seconds, stripping AI-slop clichés, and refusing to add any skill or number that has no proof in your Master Résumé.

---

## Why tailoring works — and why most people do it wrong

Sending one static CV to every role forces a busy recruiter to hunt through irrelevant projects to figure out whether you match the job. On the other hand, letting an LLM rewrite your résumé from scratch for every posting creates two fatal problems:

- **Fabrication:** The model quietly inserts missing technologies or invents impressive-sounding percentages (`"improved latency by 40%"`) that collapse in the first five minutes of a technical screen.
- **Voice flattening:** Generic AI phrasing (`"results-driven engineer who spearheaded cutting-edge initiatives"`) makes experienced candidates look indistinguishable from entry-level spam.

Truthful tailoring is **editorial selection, not creative fiction**: you surface the most relevant verified facts first and trim noise that dilutes your positioning.

---

## Step 1: Start from a structured Master Résumé

A Master Résumé is not what you send to employers — it is your private source of truth. Store it once (for example, in the [HireBrew Résumé Builder](https://hirebrew.io/account/resume)) with:

- Every relevant role, accurate start/end dates, location, and company context.
- 5–8 concrete bullets per recent role covering different angles (architecture, delivery speed, reliability, cross-team work, mentoring, product impact).
- Only real numbers you can explain on a whiteboard or in a follow-up interview.
- Exact technologies you actually used — including how you write them (`K8s`, `PostgreSQL`, `Figma`, `dbt`).

When you tailor for a specific role, you **select, reorder, and tighten** from this verified pool rather than inventing new history.

---

## Step 2: Run a 3-Bucket Skill Gap Check

```mermaid
flowchart LR
    M["Master Résumé<br/>(Verified source of truth)"] --> G["3-Bucket Gap Check<br/>vs. Target Job"]
    G --> B1["1. Matched<br/>Keep prominent"]
    G --> B2["2. Supported in Experience<br/>Promote using your wording"]
    G --> B3["3. Missing<br/>Never fabricate"]
    B1 --> FG["Fact Gate Verification<br/>No invented metrics or AI slop"]
    B2 --> FG
    FG --> OUT["ATS-Safe PDF / DOCX"]
```

Before editing a single word, compare the job description against your Master Résumé and classify every required and optional skill into three buckets:

| Bucket | Meaning | What to do |
|---|---|---|
| **1. Matched** | Already listed in your Master skills and work history | Keep prominent in the skills block and top-third summary |
| **2. Supported in experience** | Missing from your top skills list, but clearly used inside a past role's bullets | Safely promote into the tailored skills section — using your own verified wording |
| **3. Missing** | Zero evidence anywhere in your Master Résumé | **Never add it.** Decide honestly whether you still meet the core bar, or note adjacent experience only if truthful |

Check non-skill constraints at the same time: seniority scope, required spoken languages (e.g., German B2/C1, French, English), work mode (`remote` vs `hybrid` vs `onsite`), and country/time-zone eligibility.

---

## Step 3: Pass the Six-Second Clarity Gate

Recruiters and hiring managers routinely do a 6–10 second first pass before deciding whether to read the rest of your CV. Your **top third** (name/contact, headline, 2–3 line summary, skills, and the top 2–3 bullets of your most recent relevant role) must answer five concrete questions — the **Recruiter-Side Risk Map**:

1. **Core stack proof:** Have you shipped production work with the primary stack/tools this team relies on?
2. **Seniority scope:** Did you operate at the level they are hiring for (owning features vs. systems vs. org-wide roadmaps)?
3. **Domain fit:** Have you worked in a comparable environment (B2B SaaS, fintech, high-throughput backend, consumer mobile, early-stage vs. scale-up)?
4. **Logistics:** Are your location, work-mode preference, time zone, and spoken languages compatible with the role?
5. **Real outcomes, not generic duties:** Do your bullets show what changed because you were there — rather than copying a generic job description?

### Before vs. after (same verified facts, sharper framing)

- **Weak (generic duty + AI slop):**
  > *"Results-driven backend engineer who leveraged cutting-edge microservices and collaborated with cross-functional teams to optimize database performance."*
- **Strong (concrete, verifiable, scannable):**
  > *"Built Go billing workers on PostgreSQL and Kafka processing 180k daily invoices; reduced p95 checkout query latency from 640 ms to 95 ms by redesigning composite indexes."*

Notice that the strong bullet uses no buzzwords, names the exact stack, states real scope, and keeps ownership truthful.

---

## Step 4: Cut AI-Slop Phrases and Verb Drift

Even truthful bullets lose credibility when they sound machine-generated or exaggerate your actual role.

### Phrases to remove from résumé bullets

Avoid high-frequency AI clichés:

`leveraged` · `spearheaded` · `synergies` · `results-driven` · `passionate about` · `proven track record` · `cutting-edge` · `orchestrated` · `championed` · `utilized` · `delve` · `tapestry` · `pivotal` · `dynamic environment`

Replace them with plain, specific verbs that match what you actually did: `built`, `maintained`, `migrated`, `reduced`, `designed`, `shipped`, `led`, `owned`, `debugged`, `wrote`, `measured`.

### Watch out for verb drift

Keep action verbs faithful to your true level of ownership:

- If you **contributed to** a migration, do not let an assistant rewrite it as **architected**.
- If you **supported** a launch, do not rewrite it as **owned end-to-end**.
- Save conversational warmth for your cover letter or recruiter message; keep résumé bullets crisp and matter-of-fact (**Two-tier Voice DNA**).

---

## Step 5: Pick the Right Language for European Markets

Across Europe, choosing the résumé language is a frequent stumbling block:

- **Posting in English:** Send your CV in English (even if the company is headquartered in Germany, the Netherlands, Poland, or Spain).
- **Posting in a local language (German, French, Spanish, Polish, etc.):** Send your CV in that language **if** you speak it at the required level and your Master Résumé lists it. Otherwise, stick to English and be transparent about your language proficiency.
- **Translating degrees & titles:** Keep company names in Latin letters untouched; translate degree levels accurately to the equivalent standard rather than inflating them.

---

## Step 6: Run an Adversarial Hiring-Manager Audit

Before exporting your PDF, review every bullet with a ruthless `keep / cut / rewrite` pass:

- **Keep:** Directly reduces one of the five recruiter doubts above with concrete proof.
- **Rewrite:** Relevant experience, but buried in vague wording or missing the key tool/outcome.
- **Cut:** Unrelated side duties, outdated early-career filler, or duplicate bullets that push your strongest work below the fold.

Ask one final question: *"If I were the hiring manager with 60 applicants to review today, would this top third earn a 30-minute screen?"*

---

## Doing this automatically with HireBrew + MCP

If you store your Master Résumé on **[HireBrew](https://hirebrew.io/account/resume)** and connect your AI assistant via `https://hirebrew.io/mcp`, the entire workflow is enforced by HireBrew's **Fact Gate**:

1. Your assistant calls `get_playbook("tailor")`, `get_master_resume`, `get_job`, and `list_tailored_resumes` to read your Master Résumé, the target job, and any existing tailored versions.
2. It saves a tailored copy via `save_tailored_resume`, linking every tailored bullet back to its `source_entry_id` and `source_bullet_ids`.
3. HireBrew validates the copy server-side and returns explicit warnings if any `stripped_skills`, `invented_metrics`, `verb_drift`, or `slop_phrases` slipped in.
4. You review the diff in your browser and download clean, ATS-safe PDF and DOCX files.

---

## Related guides

- [How ATS Systems Actually Work (and How to Format a Résumé)](ats-and-hiring-pipeline-reality.md)
- [Writing Short Cover Letters and Recruiter Messages That Actually Get Replies](cover-letters-and-recruiter-outreach.md)
- [How to Use AI for Your Job Search Without Getting Rejected for AI Slop](ai-job-search-workflow.md)

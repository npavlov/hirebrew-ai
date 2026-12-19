# How ATS Systems Actually Work (Greenhouse, Lever, Ashby, Workday) and How to Format a Résumé

## Quick answer

Most modern Applicant Tracking Systems (**Greenhouse, Lever, Ashby, Personio, Workable, SmartRecruiters, Workday**) do **not** run a secret AI bot that automatically rejects candidates for missing a magic keyword percentage. In reality, **human recruiters** review incoming applications in chronological or filtered queues, use knockout questions (work authorization, location, language), and skim your résumé PDF for 6–10 seconds. Formatting a clean, single-column text PDF and **applying within the first 24–72 hours** matters far more than gaming an imaginary "ATS score."

---

## Myth vs. reality: what happens after you click Apply

| Popular myth | How modern ATS pipelines actually work |
|---|---|
| *"An ATS bot rejects 75% of résumés automatically."* | Recruiters usually reject candidates manually — often in seconds — or via explicit **knockout questions** you answered on the form (e.g., *"Do you require visa sponsorship?"* or *"Are you located in EU time zones?"*). |
| *"You need an 85%+ keyword score from an ATS checker to pass."* | Third-party "ATS score" websites invent their own scoring formulas. Real recruiters skim the top third of your rendered PDF and occasionally run plain keyword searches (`"Go"`, `"Kubernetes"`, `"B2B SaaS"`) across an applicant pool. |
| *"Creative multi-column Canva templates help you stand out."* | Multi-column layouts, text inside graphics, icons for contact details, and skill progress bars break text extraction, distort reading order, and make rapid human scanning harder. |
| *"Applying two weeks later is fine if the job is still open."* | Popular remote and European tech roles often receive 100–500+ applications in the first 48 hours. Recruiters frequently build their interview shortlist from the first strong batch while leaving the posting open until an offer is signed. |

---

## How major ATS platforms handle your application

- **Greenhouse, Lever, Ashby (common across European & global tech companies):** Render your uploaded PDF directly in the recruiter's review pane alongside your form answers. Recruiters work through new applicants in batches — making **early timing** and **instant top-third clarity** decisive.
- **Workday, SuccessFactors, Taleo (common in larger enterprises):** Parse your CV into structured form fields (employer, title, dates, education). Clean, standard section headings and unambiguous dates prevent mangled imports.
- **Personio, Recruitee, Teamtailor, Workable (widespread in European SMBs & scale-ups):** Heavy human review by internal talent teams or hiring managers directly, often paired with location/language screening questions.

---

## The ATS-safe, human-friendly résumé checklist

Design your résumé so both text parsers and tired human reviewers read it effortlessly:

### Layout & file format
- [ ] **Format:** Export as a clean, text-selectable **PDF** (or **DOCX** if the portal explicitly requests Word). Test it by pressing `Cmd+A` / `Ctrl+A` and pasting into a plain text editor — if the text comes out scrambled or empty, fix the template.
- [ ] **Single-column layout:** Keeps reading order 100% predictable across every parser and screen size.
- [ ] **No text inside images, charts, or progress bars:** Rating yourself "4/5 dots in Python" communicates nothing to a recruiter and disappears in text extraction.
- [ ] **Length:** 1 page for early-career roles; 2 pages maximum for senior/staff/lead/management profiles with deep relevant history.

### Headings, dates, and keywords
- [ ] **Standard headings:** `Summary`, `Experience`, `Skills`, `Education`, `Languages` (avoid clever labels like *"My Journey"* or *"Toolbox"*).
- [ ] **Consistent date format:** `2022–2025` or `Mar 2022 – Present` right-aligned or directly beside the role title so parsers extract tenure accurately.
- [ ] **Exact, natural skill wording:** Include the common form of tools you genuinely used (`PostgreSQL`, `TypeScript`, `Kubernetes (K8s)`, `React`, `dbt`) inside both your Skills list and the bullets proving how you used them.
- [ ] **No white-text keyword stuffing:** Hidden text is immediately visible when parsers extract plain text or when a recruiter selects text in the PDF — and is an automatic rejection.

---

## Why speed + source quality beat keyword stuffing

Even a flawless résumé struggles if you apply to a listing that has been sitting on an aggregator for three weeks or was scraped from a recruitment agency repost.

To catch live roles while hiring teams are actively building their first shortlist:

1. **Follow direct ATS boards, not recycled aggregator listings:** **[HireBrew](https://hirebrew.io)** ingests active roles directly from employer ATS platforms across Europe, the CIS, and remote teams, strips duplicates across cities/boards, and closes listings when they leave the source board.
2. **Filter out third-party agencies when you want direct employers:** Use `exclude_agencies=true` in HireBrew search or CLI.
3. **Check fresh roles daily:** Run a 5-minute morning check for roles first seen in the last 24–72 hours:

```bash
hirebrew search "product designer" --work-mode remote --posted 3 --filter exclude_agencies=true
```

Or use **[HireBrew For you](https://hirebrew.io/for-you)** (`hirebrew matches --posted 1`) to review new postings ranked against your résumé every morning, then export clean, single-column ATS-safe PDF/DOCX copies from the [HireBrew Résumé Builder](https://hirebrew.io/account/resume).

---

## Related guides

- [How to Tailor Your Résumé Truthfully](tailoring-your-resume-truthfully.md)
- [Finding Remote & Tech Jobs in Europe: Time Zones, Contracts, Salaries, and Visa Sponsorship](remote-and-tech-jobs-in-europe.md)
- [How to Use AI for Your Job Search Without Getting Rejected for AI Slop](ai-job-search-workflow.md)

# Applied AI Operations & Data Hygiene Toolkit

A collection of production-minded AI workflow guardrails, automated data reconciliation scripts, and lightweight system architectures built for resource-constrained nonprofit operations.

---

## Projects Included

### 1. Guardrailed Inbox Triage & Evaluation Suite (`/01-guardrailed-inbox-triage`)
- **Problem:** High-volume shared intake inboxes (`donate@`) suffer from slow manual triage and high operational risk when general-purpose LLM prompts make unauthorized inventory promises, invent eligibility policies, or output inconsistent prose.
- **Solution:** Designed a token-efficient system prompt (`triage_prompt.md`) optimized for lightweight models (Claude Haiku) enforcing strict JSON schema compliance, an 8-category taxonomy, explicit human-in-the-loop routing boundaries, bilingual (English/Spanish) fallback rules, and hard prohibitions against hallucinated commitments.
- **Verification:** Paired with a 46-case regression and edge-case evaluation plan testing subject/body mismatches, lookalike sender domains, and zero-tolerance safety gates (~$2–$3/month estimated API run cost at 1,200–1,800 emails/month).

### 2. Automated CSV Hygiene & Distribution Reconciliation (`/02-csv-hygiene-reconciliation`)
- **Problem:** Manual warehouse export logs frequently contain test/sentinel entries, duplicate scans, and unstandardized entity spellings that distort county-level equity metrics and executive reporting.
- **Solution:** Built a zero-dependency reconciliation script (`reconcile_distributions.ps1`) that normalizes variant entity spellings against a canonical directory, strips sentinel test rows and exact duplicates, and recalculates per-household delivery metrics.
- **Impact:** Uncovered a **-18.3% per-household distribution shortfall** in an underserved county that had been masked as **+1.4% over plan** in uncleaned raw exports.

### 3. Low-Cost Volunteer Confirmation & MCP Architecture (`/03-volunteer-workflow-architecture`)
- **Problem:** Manual form-to-spreadsheet copying and night-before reminder texting consumed ~6 staff hours/week with an untracked 30–40% no-show rate and zero SMS opt-in compliance tracking.
- **Solution:** Architected a single-page, zero-new-SaaS-base-cost workflow (`architecture.html`) connecting a bilingual intake form to Airtable (`Name / Phone / Routes`), using **Claude + MCP (Model Context Protocol)** for handbook rule validation and bilingual reminder drafting, explicit SMS opt-in/STOP compliance, and an automated Monday morning Slack attendance digest.

---

## Core Engineering & AI Safety Principles Demonstrated
- **Deterministic Code for Math, LLMs for Language:** Offloading row counts, deduplication, and financial/volume sums to deterministic scripts rather than trusting LLM arithmetic.
- **Explicit Refusal & Escalation Boundaries:** Preventing models from guessing missing dates, addresses, or inventory availability.
- **Cost & Token Discipline:** Designing compact prompts and leveraging existing workspace tools before introducing new recurring SaaS spend.

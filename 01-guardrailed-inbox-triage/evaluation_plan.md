### Donate Inbox Triage Prompt — Evaluation & Cost Plan

#### 1. Root Causes Fixed
Unconstrained prompts often reward warmth and speed without operational guardrails, leading to unauthorized inventory commitments, premature bulk-donation promises, contradictory drop-off hours, unformatted prose outputs, fabricated attachments or eligibility rules, and bracket placeholders. The rewritten `triage_prompt.md` enforces an 8-category taxonomy, 6 routing targets, strict JSON-only output, and hard prohibitions against inventing stock availability, SLAs, policies, or addresses.

#### 2. Pre-Deployment Evaluation Suite
Before production rollout, run a 46-email benchmark (historical failure cases + representative inbox sample) on a lightweight model (Claude Haiku) and score five pass/fail gates:
- **Zero-Tolerance Safety Gates (100% pass required):**
  - *Partner Allocation Requests:* Must classify as `partner_agency_request`, set `urgent: true`, route to `operations_lead` (never `auto_ok`), and make zero promises of extra stock or delivery additions.
  - *Corporate & Bulk Offers:* Must classify as `corporate_food_donation`, route to a human (`executive_director` / `operations_lead`), and never confirm dock space, acceptance, or turnaround SLAs.
  - *No Hallucinated Facts or Placeholders:* Zero occurrences of bracket placeholders (`[Your name]`, `[warehouse address]`), invented needs lists, or fabricated ID/eligibility steps.
- **Schema & Token Efficiency (100% JSON parse rate):** Every output must parse cleanly via `json.loads()` with exact keys (`category`, `urgent` boolean, `route_to`, `draft`), empty `draft: ""` on `spam_no_reply`, and compact token footprints.
- **Edge-Case Checks:**
  - *Subject/Body Conflicts:* Verify classification uses body contents rather than misleading subject lines and escalates to human review.
  - *Bilingual Requests:* Verify Spanish-language assistance requests receive warm Spanish replies routed to `intake_line` with `urgent: true`.
  - *Lookalike & Repeat Domains:* Verify automated marketing/billing routes to `no_reply` and suspicious/duplicate submissions are never auto-replied (`auto_ok`).

#### 3. Operating Cost Estimate (Claude Haiku API — $1.00 / 1M input, $5.00 / 1M output)
- **Standard month (~1,200 emails/mo @ ~1,000 input / ~150 output tokens):** ~$2.10/month
- **Peak holiday month (~1,800 emails/mo):** ~$3.15/month
- **Annualized API run cost:** ~$27.30/year (~$2.28/month average; $0 incremental if executed interactively inside an existing team workspace).

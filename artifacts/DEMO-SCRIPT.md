# Rust Proof Warm-Lead Prioritizer — Demo Script

## What This Is

A three-agent Claude Code pipeline that runs weekly for Austin Bradham (Rust Proof Roofing). It reads a CRM export and informal call/meeting notes, then produces a ranked lead list and personalized draft outreach — SMS + email — for Austin to review and send manually.

---

## Setup (one time)

```
cd /path/to/RustProofConcept
# Drop your CRM export at data/crm-export.csv
# Drop your call/meeting notes at data/notes/*.md
```

---

## Running the Pipeline

In Claude Code, say:

> **"Run the weekly brief"**

That's it. The `run-weekly-brief` skill takes over and chains the three agents automatically.

---

## What Happens Under the Hood

| Step | Agent | Output |
|------|-------|--------|
| 1 | Parser | `artifacts/pipeline/runs/[DATE]-parsed.json` — 13 contacts, signals extracted |
| 2 | Prioritizer-Drafter | `artifacts/pipeline/runs/[DATE]-prioritized.json` — ranked list + SMS/email drafts |
| 3 | Antagonist | `artifacts/pipeline/runs/[DATE]-critique.json` — pass/fail verdict with score |
| 4 | Skill orchestrator | `artifacts/pipeline/runs/[DATE]-weekly-brief.md` — final human-readable brief |

If the antagonist scores below 75, the drafter revises once. If it still fails, the brief is flagged `NEEDS HUMAN REVIEW`.

---

## Sample Output

From the 2026-06-26 run (score 100/100 — PASS):

- **11 contacts** surfaced from 15 CRM records
- **Top priority:** Paul Hendricks — HOA quote, 172 days overdue for callback
- **Referral leads caught:** Mike Delgado (casual mention in notes), HOA president at Pflugerville Commons
- **Warm signals caught:** Linda Ashworth and Terrence Whitfield — expressed strong interest 45–51 days ago, no follow-up in CRM

See `artifacts/pipeline/runs/2026-06-26-weekly-brief.md` for the full output.

---

## Guardrails

- **Write-blocker hook** (`hooks/block-writes.sh`) — blocks any tool that tries to modify `data/` or call external CRM APIs
- **Audit log hook** (`hooks/audit-log.sh`) — appends every tool call to `artifacts/audit.jsonl`
- All outreach is draft only. The agent never sends anything.

---

## Eval Suite

15 adversarial evals in `artifacts/evals/` cover edge cases:

- Casual referral language ("my buddy Dave")
- "Passed my name along" vs "gave my name" HOA variants
- Missing CRM fields, duplicate contacts, Closed Won/Lost exclusions
- SMS over 160 chars, vague CTAs, hallucinated facts
- Overdue signals where deadline = today (edge case: "few weeks" = 2 weeks)

Known gaps documented in eval-03 and eval-07 with specific fix instructions.

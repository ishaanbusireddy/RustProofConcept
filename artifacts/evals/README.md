# Rust Proof Lead Prioritizer — Eval Suite

## Purpose

15 test cases covering the most likely failure modes of the three-agent pipeline. Tests span parser extraction accuracy, scoring correctness, antagonist critique sensitivity, and end-to-end pipeline behavior.

## Structure

Each eval file (`eval-01.md` through `eval-15.md`) contains:
- **Eval ID** — unique identifier
- **Description** — one-line summary
- **Input** — the scenario (CRM state + note content to simulate)
- **Expected Parser Output** — what the parser should extract
- **Expected Prioritizer Output** — who should be on the list and rough score
- **Expected Antagonist Verdict** — PASS or FAIL, and why
- **Failure Condition** — what wrong output looks like
- **Human Review Required?** — yes/no with reason
- **Actual Output** — filled in after running the eval

## Eval Categories

| Category | Evals |
|---|---|
| Basic signal detection | 01, 02, 06 |
| Adversarial / informal language | 03, 04, 14 |
| Exclusion logic | 05, 13 |
| Edge cases / data quality | 07, 08, 09, 10 |
| Antagonist catch cases | 11, 12 |
| End-to-end happy path | 15 |

## How to Run an Eval

1. Temporarily replace `data/crm-export.csv` and `data/notes/` content with the scenario described in the eval's **Input** section.
2. Run: `run the weekly brief`
3. Compare actual output files in `artifacts/pipeline/runs/` against the **Expected** sections.
4. Record findings in the **Actual Output** section of the eval file.
5. Restore original data files when done.

> **Never commit corrupted or eval-specific data files to `data/`.** Keep evals as documentation only — swap data manually for each run.

## Adversarial Evals (Priority)

Run eval-03 and eval-07 first — they test the parser's ability to catch informal referral language, which is the highest-value and hardest signal to extract reliably.

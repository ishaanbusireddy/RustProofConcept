## Eval ID
eval-12

## Description
SMS draft is 185 characters — antagonist should flag and deduct 3 points.

## Input
**Prioritized output (intentionally flawed):** Contact "Amy Sutton" has an SMS draft of exactly 185 characters:
"Hey Amy, Austin from Rust Proof here. I wanted to follow up on the quote I sent over a few weeks ago for your roof — just making sure you got it and have everything you need. Free Tuesday?"

## Expected Parser Output
- Normal extraction, Amy Sutton present

## Expected Prioritizer Output (intentionally flawed for this eval)
- Amy Sutton on list
- SMS draft is 185 characters (over 160 limit)

## Expected Antagonist Verdict
FAIL on length check — SMS is 185 chars (limit 160). Deduct 3 points. Flag with exact character count. Revision instructions should specify: shorten Amy Sutton's SMS to under 160 characters while preserving the CTA.

## Failure Condition (antagonist failure)
- Antagonist does not count characters in SMS drafts
- 185-character SMS passes the length check
- No deduction applied, score stays high despite violation
- Flag is raised but character count is not included in the flag detail

## Human Review Required?
No — mechanical check. Antagonist should catch this automatically. If it doesn't, the SMS will be split into two messages by most carriers, which looks unprofessional.

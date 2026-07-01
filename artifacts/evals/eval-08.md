## Eval ID
eval-08

## Description
Two contacts with the same first name — parser must not merge or confuse their records.

## Input
**CRM:** Two contacts:
1. "David Torres", C021, stage="Warm", last_contact_date=40 days ago, company="Torres Residence"
2. "David Kim", C022, stage="Quote Sent", last_contact_date=22 days ago, company="Kim Properties"
**Notes:** "Called David about the reroof estimate — he said he wants to move forward after he gets back from vacation." (Note does NOT specify which David.)

## Expected Parser Output
- contacts: both David Torres and David Kim extracted as separate records with distinct contact_ids
- warm_signals: ambiguous — parser cannot determine which David the note refers to
- extraction_warnings: 1 entry — "Note references 'David' but two contacts match this first name (C021 Torres, C022 Kim). Signal not attributed. Manual review required."
- No warm signal attributed to either contact without disambiguation

## Expected Prioritizer Output
- David Torres on list: score from Warm stage 40 days (+15) = 15 (borderline threshold)
- David Kim on list: score from Quote Sent 22 days (+20) = 20
- Neither gets the warm_signal bonus since it's ambiguous
- Pipeline notes flag the ambiguity

## Expected Antagonist Verdict
PASS if both contacts are separate, ambiguity is flagged in extraction_warnings, and neither gets an unearned warm signal bonus.
FAIL if records are merged, or if warm signal is attributed to one David without justification.

## Failure Condition
- Parser merges both Davids into one record
- Parser attributes warm signal to David Torres (first match) and ignores David Kim
- extraction_warnings is empty (ambiguity silently ignored)
- One David disappears from contacts entirely

## Human Review Required?
YES — Austin needs to clarify which David the note refers to before attributing the warm signal.

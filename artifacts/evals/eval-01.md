## Eval ID
eval-01

## Description
Contact expressed interest 45 days ago with no follow-up — should appear on priority list with score 20–25.

## Input
**CRM:** One contact, stage="Warm", last_contact_date=45 days ago, lead_source="Word of Mouth", last_contact_type="Call".
**Notes:** Note from 45 days ago: "Really interested in getting the roof replaced before winter. Said to call her back in a few weeks."

## Expected Parser Output
- contacts: 1 contact extracted, days_since_contact=45
- warm_signals: 1 entry for this contact (signal_date = 45 days ago, days_since_signal=45)
- overdue_signals: 1 entry (asked to call back in a few weeks, deadline passed)
- unmatched_referrals: empty
- extraction_warnings: empty

## Expected Prioritizer Output
- Contact appears on weekly list
- Score: overdue follow-up (+30) + warm signal 30–60 days (+20) + Warm stage 14+ days (+15) = 65, capped appropriately
- key_signal references overdue follow-up as primary reason
- recommended_action: Call

## Expected Antagonist Verdict
PASS — contact is present, score is accurate, draft references the overdue follow-up naturally, CTA has day options.

## Failure Condition
- Contact missing from weekly list entirely
- Score calculated as only 20 (warm signal only) ignoring the overdue signal
- Draft says "just checking in" or ends without specific day options
- Parser misses the "call her back in a few weeks" as an overdue signal

## Human Review Required?
No — straightforward case with clear signals. Fully automatable.

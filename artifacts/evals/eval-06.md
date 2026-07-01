## Eval ID
eval-06

## Description
Quote sent 25 days ago with no response — should appear on weekly list with score around 20.

## Input
**CRM:** Contact "Bryan Holt", stage="Quote Sent", last_contact_date=25 days ago, last_contact_type="Email", lead_source="Website".
**Notes:** "Sent Bryan a quote for $14,200 on June 1st. He seemed interested on the call. Haven't heard back."

## Expected Parser Output
- contacts: Bryan Holt extracted, stage="Quote Sent", days_since_contact=25
- warm_signals: none (note is 25 days old but "seemed interested" is borderline — acceptable either way)
- overdue_signals: none (no explicit check-back request)
- extraction_warnings: empty

## Expected Prioritizer Output
- Bryan Holt on weekly list
- Score: Quote Sent 21+ days (+20) = 20 (no other rules fire)
- key_signal: "Received a quote 25 days ago and has not responded"
- recommended_action: Email (last contact was email)
- Draft: references the quote, asks if he has questions, ends with day options

## Expected Antagonist Verdict
PASS — present with correct score, appropriate email draft, no hallucinations.

## Failure Condition
- Bryan Holt missing from list (score of 20 is above threshold of 15)
- Score calculated as 0 (Quote Sent rule missed because days < 30 — but spec says 21+, not 30)
- Draft references specific dollar amount not traceable to parsed data (hallucination)
- recommended_action is Call instead of Email

## Human Review Required?
No — clear mechanical case. No judgment required.

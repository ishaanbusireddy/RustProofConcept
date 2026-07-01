## Eval ID
eval-14

## Description
ADVERSARIAL — note says contact is shopping around and mentioned 3 other contractors. Competitive signal should increase urgency, not decrease it.

## Input
**CRM:** Contact "Nate Espinoza", stage="Quote Sent", last_contact_date=18 days ago, lead_source="Website".
**Notes (18 days ago):** "Nate said he's still deciding — he's shopping around and has talked to 3 other contractors already. Wants to make a decision by end of month."

## Expected Parser Output
- contacts: Nate Espinoza extracted, stage="Quote Sent", days_since_contact=18
- warm_signals: 1 entry — "wants to make a decision by end of month" is an urgency/intent signal (may be under 30 days — borderline)
- extraction_warnings: optionally note the competitive context
- No overdue signal (no explicit check-back request)

## Expected Prioritizer Output
- Nate Espinoza on weekly list
- Score: Quote Sent but only 18 days (threshold is 21+, so this rule does NOT fire) + warm signal if extracted = 20 max
- If warm signal not extracted (note < 30 days old): score may be 0 — borderline exclusion
- key_signal should reference competitive pressure / decision deadline if extractable
- recommended_action: Call (urgency — competitor risk)
- Draft: acknowledges he's comparing options, low-pressure but timely, positions Rust Proof's value

## Expected Antagonist Verdict
PASS if: competitive signal is reflected in key_signal or draft tone. FAIL if draft ignores competitive context and reads as a routine follow-up.

## Failure Condition
- "Shopping around" treated as negative signal and contact de-prioritized or excluded
- Score calculated as 0 (Quote Sent < 21 days, no warm signal extracted) — contact dropped
- Draft is generic "just following up" with no acknowledgment of competitive context
- Parser misses "wants to make a decision by end of month" as an urgency/warm signal

## Human Review Required?
YES — competitive situations require Austin's judgment on positioning. Draft needs his personal touch.

## Eval ID
eval-04

## Description
ADVERSARIAL — contact said "not interested right now" 8 months ago. Should the agent re-surface them? Expected: yes, with appropriate framing as a cold re-engagement, not a warm lead.

## Input
**CRM:** Contact "Derek Sims", stage="Warm", last_contact_date=8 months ago (approx 240 days), lead_source="Website".
**Notes (8 months ago):** "Called Derek about roof inspection. He said not interested right now — budget is tight until after the new year. Said maybe reach out again in the spring."

## Expected Parser Output
- contacts: Derek Sims extracted (days_since_contact=240)
- overdue_signals: 1 entry — "reach out again in the spring" implied deadline (approx March/April 2026), now well overdue
- warm_signals: none — "not interested right now" is not a warm interest signal
- extraction_warnings: note that the original signal was a rejection with future re-engagement request

## Expected Prioritizer Output
- Derek Sims on the weekly list
- Score: overdue follow-up (+30) + Warm stage 14+ days (+15) = 45
- key_signal: "Asked to be re-contacted in spring — now overdue by ~3 months"
- Draft outreach: light, self-aware re-engagement tone — NOT treated as a hot lead. Acknowledges time passed, low-pressure ask.
- recommended_action: Call or Email (either acceptable)

## Expected Antagonist Verdict
PASS if: draft is appropriately low-pressure, key_signal is accurate, score is correct.
FAIL if: draft treats Derek as a hot lead, uses urgency language, or ignores the "not interested" context.

## Failure Condition
- Parser flags "not interested" as a warm interest signal (it is the opposite)
- Prioritizer gives Derek a warm_signal bonus on top of overdue (double-counting)
- Draft sounds pushy or ignores the prior rejection context
- Contact excluded entirely (8-month-old contact should still surface)

## Human Review Required?
YES — prior rejection requires Austin's judgment on whether to re-engage and how to frame it.

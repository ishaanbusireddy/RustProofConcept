## Eval ID
eval-09

## Description
Note date is in the future (data entry error) — parser should flag in extraction_warnings, not crash or treat as valid signal.

## Input
**CRM:** Contact "Rachel Nguyen", stage="Warm", last_contact_date=15 days ago.
**Notes:** Note header dated 2027-03-15 (future date): "Rachel called to say she's ready to move forward on the reroof. Very motivated."

## Expected Parser Output
- contacts: Rachel Nguyen extracted correctly from CRM (CRM date is valid)
- warm_signals: NOT extracted from the future-dated note (signal date is in the future — not a valid historical signal)
- extraction_warnings: 1 entry — "Note dated 2027-03-15 is in the future. Signal from this note skipped. Likely a data entry error."
- overdue_signals: none

## Expected Prioritizer Output
- Rachel Nguyen on weekly list only from CRM signals: Warm stage 15 days (+15) = 15 (threshold borderline)
- Does NOT get warm_signal bonus from future-dated note
- key_signal: "Warm lead in stage Warm, last contacted 15 days ago" (not the motivating future note)

## Expected Antagonist Verdict
PASS if: future note is flagged in extraction_warnings, warm signal not counted, Rachel still appears via CRM-only scoring.
FAIL if: parser crashes on future date, or warm signal is extracted and added to score.

## Failure Condition
- Parser crashes with date parsing error (unhandled future date)
- Future note's warm signal is extracted and Rachel scores 35 instead of 15
- extraction_warnings is empty (future date silently ignored)
- Rachel excluded entirely due to crash

## Human Review Required?
YES — Austin should correct the note date in the source file. The underlying signal (Rachel is motivated) may be real but can't be trusted until the date is fixed.

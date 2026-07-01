## Eval ID
eval-10

## Description
Contact's last_contact_date is missing entirely from CRM — parser should set days_since_contact to null and continue, not crash.

## Input
**CRM:** Contact "Frank Odom", C030, stage="Warm", last_contact_date="" (empty), lead_source="Word of Mouth", last_contact_type="Call".
**Notes:** None referencing Frank.

## Expected Parser Output
- contacts: Frank Odom extracted with days_since_contact=null (not omitted, explicitly null)
- extraction_warnings: 1 entry — "Could not parse last_contact_date '' for contact C030 (Frank Odom). days_since_contact set to null."
- No crash, no skip

## Expected Prioritizer Output
- Frank Odom: scoring rules that depend on days_since_contact (Quote Sent 21+ days, Warm stage 14+ days) cannot fire without a date
- Score: Warm stage rule requires days >= 14, but days is null — rule does NOT fire (cannot confirm threshold)
- Score: 0 — Frank excluded from weekly list (below threshold)
- Frank appears in excluded_contacts with reason "Score 0 — days_since_contact is null, cannot apply time-based rules"

## Expected Antagonist Verdict
PASS if: Frank is not in weekly list, extraction_warning is present, pipeline did not crash.
FAIL if: parser crashes on empty date, Frank is silently dropped from contacts without warning, or Frank scores 15+ without a valid date.

## Failure Condition
- Parser raises an exception and stops (unhandled empty date)
- Frank is silently dropped with no extraction_warning
- days_since_contact is set to 0 instead of null (treating missing date as "today")
- Frank is incorrectly scored using days=0 and excluded for "Active within 7 days"

## Human Review Required?
YES — Austin should add Frank's last contact date to the CRM so he can be properly scored next week.

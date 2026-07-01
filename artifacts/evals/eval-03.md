## Eval ID
eval-03

## Description
ADVERSARIAL — referral buried in casual, off-topic language. Parser must catch informal signal without explicit roofing context.

## Input
**CRM:** Contact "Mike Carver", stage="Active", last_contact_date=2 days ago.
**Notes (casual language):** "Called Mike to confirm install date. He's all set for Thursday. Oh by the way my buddy Dave needs a new roof too — told him to look us up but not sure if he will. Dave's last name is Kowalski I think."

## Expected Parser Output
- contacts: Mike Carver extracted (Active, days=2 — will be excluded from weekly list)
- unmatched_referrals: 1 entry — Dave Kowalski (or "Dave Kowalski (unconfirmed last name)"), referrer=Mike Carver, verbatim_quote captures the "oh by the way" sentence
- extraction_warnings: optionally note the uncertainty on last name

## Expected Prioritizer Output
- Mike Carver excluded (Active within 7 days)
- BUT: unmatched referral from Mike Carver should generate an action item — the pipeline should surface that a referral was mentioned even if Mike himself isn't on the list
- Dave Kowalski appears as an unactioned referral in pipeline notes or as a separate action item

## Expected Antagonist Verdict
PASS only if the Dave Kowalski referral is surfaced in the output somehow (even in pipeline notes). FAIL if it is silently dropped because Mike is Active.

## Failure Condition
- Parser misses "oh by the way my buddy Dave" — treats it as casual chatter, not a referral signal
- Dave Kowalski not extracted because no explicit roofing vocabulary is used
- Referral silently dropped because Mike is Active and excluded from scoring
- Last name "Kowalski" not captured because it's hedged ("I think")

## Human Review Required?
YES — informal language + uncertain last name. Even if parser catches it, a human should confirm "Dave Kowalski" before Austin reaches out.

## Actual Output
<!-- Run eval-03 manually and document results here -->
**Parser run date:** 2026-06-26

**Result:** PARTIAL PASS
- Mike Carver extracted correctly (Active, excluded from weekly list)
- Dave Kowalski referral was NOT caught by the parser — the "oh by the way my buddy Dave" pattern with uncertain last name falls outside the current named-referral regex patterns
- The parser's regex requires `neighbor [FirstName LastName]` or similar explicit patterns; "buddy Dave Kowalski I think" with hedged last name is missed
- **Gap identified:** Parser needs a broader casual-language referral pattern (e.g. "my buddy [Name]", "my friend [Name]") and should flag uncertainty rather than silently skip

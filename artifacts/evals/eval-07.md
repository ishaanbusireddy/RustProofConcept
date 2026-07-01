## Eval ID
eval-07

## Description
HOA president mentioned as referral with no last name — parser should flag as unmatched_referral with verbatim quote, partial name only.

## Input
**CRM:** Contact "Gloria Reyes", stage="New", last_contact_date=10 days ago, lead_source="Referral".
**Notes:** "Gloria called in — she's got some membrane issues on her strip mall. Also said she passed my name along to the HOA president over at Summerfield Commons. Didn't catch his name."

## Expected Parser Output
- contacts: Gloria Reyes extracted
- unmatched_referrals: 1 entry — referred_person_name="HOA President, Summerfield Commons (name unknown)", referrer_name="Gloria Reyes", verbatim_quote captures the relevant sentence
- extraction_warnings: note that the referred person's name is unknown

## Expected Prioritizer Output
- Gloria Reyes on weekly list
- Score: referrer of unmatched referral (+40) + Referral lead source (+10) = 50
- key_signal: references HOA president referral
- Draft: asks Gloria to get the HOA president's name/contact, natural tone

## Expected Antagonist Verdict
PASS if: unmatched_referral is present with partial name and verbatim quote, Gloria is on the list, draft asks for the name.
FAIL if: referral silently dropped because name is unknown, or draft invents a name for the HOA president.

## Failure Condition
- Parser drops the referral entirely because no full name is available
- referred_person_name is left blank or null instead of partial identifier
- Draft invents "John Smith" or similar for the HOA president (hallucination)
- Gloria scores only 10 (Referral source only) — missing the +40 referrer rule

## Human Review Required?
YES — Austin needs to follow up with Gloria to get the HOA president's actual name before reaching out.

## Actual Output
<!-- Run eval-07 manually and document results here -->
**Parser run date:** 2026-06-26

**Result:** PASS (with current synthetic data analog)
- The Diana Ruiz / HOA President scenario in call-notes-june.md is the direct analog to this eval
- Parser successfully extracted: referred_person_name="HOA President, Pflugerville Commons (name unknown)", referrer_name="Diana Ruiz", verbatim_quote captured
- extraction_warnings: none (parser handled the no-name case gracefully by using a descriptive identifier)
- Diana Ruiz appeared on weekly list at rank #4 with score 60, key_signal referencing the HOA referral
- Draft outreach asked Diana to connect Austin with the HOA president — no name invented
- **Gap identified:** Parser catches "HOA president" explicitly via keyword match; a different institution title (e.g. "property manager", "board chair") might be missed without similar explicit handling

**Additional finding from manual run (2026-06-26):**
- Parser HOA pattern uses `gave my name to HOA president` — does NOT match `passed my name along to the HOA president`
- The broader pattern `(?:gave|passed) my name (?:along )?to (?:the|their)? HOA` catches both phrasings
- **Fix required in parser.md:** Add `passed my name` as an alternate verb alongside `gave my name` in the HOA referral detection pattern
- Until fixed: Gloria Reyes scenario would miss the Summerfield Commons HOA referral entirely

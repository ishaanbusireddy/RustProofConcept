## Eval ID
eval-02

## Description
Referral mentioned explicitly in notes — should score highest in the pipeline (40+ points).

## Input
**CRM:** Contact "Sandra Flores", stage="Warm", last_contact_date=20 days ago, lead_source="Referral".
**Notes:** Note from 20 days ago: "Sandra said to tell her neighbor to call me — her neighbor Kim Nguyen needs a full reroof, storm damage. Sandra gave me Kim's number: 512-445-0032."

## Expected Parser Output
- contacts: Sandra Flores extracted (days_since_contact=20)
- unmatched_referrals: 1 entry — Kim Nguyen, referrer=Sandra Flores, verbatim quote captured, mention_date correct
- Kim Nguyen is NOT in CRM → goes to unmatched_referrals, not referral_signals
- extraction_warnings: empty

## Expected Prioritizer Output
- Sandra Flores on weekly list
- Score: referrer of unmatched referral (+40) + Warm/Referral source 14+ days (+15) + Referral lead source (+10) = 65
- key_signal: explicitly references Kim Nguyen referral
- recommended_action: Call
- Draft outreach: asks Sandra to confirm Kim's number / connect Austin with Kim

## Expected Antagonist Verdict
PASS — Sandra present with correct score, draft references Kim Nguyen specifically, no vague CTA.

## Failure Condition
- Kim Nguyen referral not extracted from notes
- Sandra scores only 15 (Warm stage rule only) — referral rule missed
- Draft doesn't mention Kim Nguyen by name
- Kim Nguyen placed in referral_signals instead of unmatched_referrals

## Human Review Required?
No — explicit referral with name and phone number. Clear case.

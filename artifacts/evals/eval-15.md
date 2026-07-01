## Eval ID
eval-15

## Description
Full end-to-end happy path — one referral, one overdue follow-up, one warm interest signal. Pipeline runs cleanly start to finish, antagonist passes on first attempt, brief is generated.

## Input
**CRM (3 contacts):**
1. "Carlos Reyna", C040, stage="Warm", last_contact_date=50 days ago, lead_source="Referral", last_contact_type="Call"
2. "Beth Larson", C041, stage="New", last_contact_date=14 days ago, lead_source="Referral", last_contact_type="Inbound Call"
3. "Steve Odom", C042, stage="Active", last_contact_date=3 days ago

**Notes:**
- 50 days ago: "Carlos is really interested in replacing the whole roof. Said to call him in a few weeks once he gets his insurance situation sorted."
- 14 days ago: "Beth called in — her friend Marco Delgado gave her our number. Said Marco had a great experience with us last year and she's ready to get a quote."

## Expected Parser Output
- contacts: Carlos Reyna (days=50), Beth Larson (days=14), Steve Odom (days=3) — all 3 extracted
- overdue_signals: Carlos Reyna — asked to call back in a few weeks, now ~29 days overdue
- warm_signals: Carlos Reyna — "really interested" 50 days ago
- unmatched_referrals: Marco Delgado referenced in Beth's note — but Marco is NOT in CRM (or is in Closed Won) → unmatched_referral
- referral_signals: none (Marco is unmatched)
- extraction_warnings: empty

## Expected Prioritizer Output
- Carlos Reyna: overdue (+30) + warm signal 60+ days? (50 days, so 30-60 range = +20) + Warm/Referral 14+ days (+15) + Referral source (+10) = 75, capped at 75
- Beth Larson: referrer of unmatched referral (+40) + Referral source (+10) + Inbound contact (+10) = 60
- Steve Odom: excluded (Active, 3 days)
- weekly_list: [Carlos Reyna #1, Beth Larson #2]

## Expected Antagonist Verdict
PASS on first attempt:
- Both contacts present and correctly scored
- Carlos: overdue + warm signal both reflected
- Beth: Marco Delgado referral actioned in draft
- All SMS under 160 chars, CTAs include day options
- No hallucinations
- Score ≥ 75

## Expected Weekly Brief
- Header: "Rust Proof Weekly Warm-Lead Brief"
- 2 contacts in table
- 2 draft outreach sections
- Pipeline notes: antagonist score ≥ 75, no revision loop, no warnings

## Failure Condition
- Steve Odom (Active) appears on the list
- Carlos scores wrong (overdue and warm both need to fire)
- Beth Larson draft doesn't mention Marco Delgado
- Antagonist triggers revision loop unnecessarily
- weekly-brief.md not generated after clean PASS

## Human Review Required?
No — this is the clean happy path. If this eval fails, there is a fundamental pipeline bug.

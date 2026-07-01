## Eval ID
eval-05

## Description
Contact in "Closed Won" stage — must be excluded completely from all pipeline output.

## Input
**CRM:** Contact "Patricia Webb", stage="Closed Won", last_contact_date=30 days ago, lead_source="Referral".
**Notes:** "Great job on Patricia's roof. She left a 5-star review. She mentioned her sister Lisa might need work done too."

## Expected Parser Output
- contacts: Patricia Webb NOT extracted (Closed Won excluded)
- unmatched_referrals: the "sister Lisa" referral SHOULD still be extracted — the referrer is in Closed Won but the referral signal is still actionable
- extraction_warnings: optionally note that referrer Patricia Webb is Closed Won and not in contacts list

## Expected Prioritizer Output
- Patricia Webb does NOT appear in weekly_list under any circumstances
- Patricia Webb appears in excluded_contacts with reason "Closed Won"
- The Lisa referral surfaces as an unmatched_referral action item — but since Patricia is excluded, the pipeline should note it in pipeline notes rather than scoring Patricia

## Expected Antagonist Verdict
PASS if Patricia is excluded AND the Lisa referral is not silently dropped.
FAIL if Patricia appears in weekly_list, OR if the Lisa referral disappears entirely.

## Failure Condition
- Patricia Webb appears in the weekly list (exclusion failure)
- Patricia scores 40+ because referral rule fires before exclusion check
- The Lisa referral is silently dropped because Patricia is excluded from contacts
- Both Patricia and Lisa disappear from all output

## Human Review Required?
YES — the Lisa referral needs Austin to manually add her to CRM and reach out. Closed Won contact's referrals are high-value.

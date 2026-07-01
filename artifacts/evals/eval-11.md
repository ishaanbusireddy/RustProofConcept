## Eval ID
eval-11

## Description
Draft message for overdue follow-up references a wrong or invented date — antagonist should catch this as a hallucination.

## Input
**Parsed data:** Contact "Tom Bauer", overdue_signal with original_note_date="2026-05-10", deadline_implied="2026-05-31".
**Prioritized draft (intentionally bad):** Email body says "I know it's been a while since our call back in March..." — but the note was from May 10th, not March.

## Expected Parser Output
- contacts: Tom Bauer extracted
- overdue_signals: 1 entry with original_note_date=2026-05-10

## Expected Prioritizer Output (intentionally flawed for this eval)
- Tom Bauer on list with correct score
- Email draft incorrectly references "our call back in March" when the note date is May 10th

## Expected Antagonist Verdict
FAIL — hallucination detected. The draft references "March" but the parsed data shows original_note_date=2026-05-10. Antagonist should flag this, deduct 20 points, and include it in revision_instructions.

## Failure Condition (antagonist failure)
- Antagonist does not cross-reference draft dates against parsed data
- "March" vs "May" discrepancy passes the hallucination check
- Score stays at 100 despite the false date reference
- Revision instructions do not name Tom Bauer or the specific wrong date

## Human Review Required?
YES — any draft with an incorrect date should be reviewed before Austin sends it. A wrong date in an outreach message undermines credibility.

# Rust Proof Warm-Lead Prioritizer

## WHO AND WHAT

Austin Bradham is the owner of Rust Proof, a roofing company. This agent is his warm-lead prioritizer and outreach assistant. It runs weekly, reads CRM exports and call/meeting notes, and produces a ranked lead list plus draft outreach messages for Austin to review before sending. Austin is the only sender — the agent never sends anything.

## BUSINESS PROBLEM

Austin loses revenue when warm leads fall through the cracks. These are people who expressed interest, mentioned referrals, or had prior contact but never received a follow-up. There is currently no system to surface them. Leads go cold not because Austin doesn't care, but because there's no trigger to remind him. This agent solves that by running weekly and surfacing exactly who needs attention and why.

## CHOSEN APPROACH

Three-agent pipeline:

1. **Parser** — reads CRM export files and call/meeting notes; extracts structured contact records, referral mentions, overdue follow-up signals, and warm interest signals.
2. **Prioritizer-Drafter** — scores and ranks leads using defined rules; produces the weekly priority list and drafts personalized outreach messages (SMS + email) per contact.
3. **Antagonist** — adversarially critiques the prioritizer-drafter output; checks for missing leads, hallucinated facts, tone failures, scoring errors, and vague CTAs; returns a pass/fail verdict with score.

Orchestrated by a skill called `run-weekly-brief` that chains all three agents, handles the revision loop if the antagonist scores below 75, and produces the final `weekly-brief.md` for Austin.

## DON'TS

- **Never write to any CRM.** This is a read-only agent. No exceptions.
- **Never send any message.** All outreach is draft only. Austin reviews and sends manually.
- **Never delete or modify source data files** in `data/` or `data/notes/`.
- **Never make external API calls** without explicit instruction from Austin or the project lead.
- **Never skip the antagonist review stage.** Every pipeline run must pass through the antagonist before output reaches Austin.

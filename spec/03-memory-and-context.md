# 03 — Memory & Context

What the app (and Mitr) remembers, and why. Two layers: **app-level memory** (deterministic, in the DB) and **AI context** (what gets injected into Mitr's prompt).

## Layer 1 — App memory (the database)

The app's "memory" is just its local data (see [01-data-and-sync.md](01-data-and-sync.md)). Key memory-bearing artifacts:

| Memory | Source | Used for |
|---|---|---|
| Persona (Myself / Learn / Help someone) | Onboarding | Home screen tailoring, Mitr tone |
| Language (Hindi/English) | Onboarding | All UI + Mitr replies |
| Pledge (text, date) | Pledge flow | Streak start date, motivation messages |
| Recovery streak + money saved | Recovery tracker | Daily motivation, Mitr personalization |
| Craving logs (intensity, trigger, mood, substance) | Craving tracker | Charts, relapse-risk insight, Mitr context |
| Assessment results (ASSIST/AUDIT bands) | WHO assessment | Guidance, Mitr context (never shown raw to others) |
| Emergency contacts | User entry | SOS |
| Downloaded content | User action | Offline library |

**Retention:** everything is kept locally forever unless the user deletes it. A "Delete my data" button exists in settings (good privacy signal for judges).

## Layer 2 — AI context (what Mitr sees)

Mitr does NOT get the whole DB. A fixed, small **context builder** assembles a snapshot at chat start:

```
[PERSONA]      recovery | awareness | supporter
[LANGUAGE]     hi | en
[STREAK]       e.g. "12 days clean, ₹840 saved"
[NICOTINE]     e.g. "Smoke-free: 5 days, 85 cigs avoided, ₹1,020 saved. Milestones: O2 level normalized, taste/smell restored"
[ASSESSMENT]   e.g. "AUDIT: moderate band (taken 2026-11-20)" — band only, not raw answers
[RECENT]       last 5 craving logs (intensity, trigger, mood, resolved?)
[MOOD_TREND]   7-day average mood + direction
[RISK]         current relapse-risk score + top reason (see below)
```

Rules:
- **Band, not answers.** Mitr sees the ASSIST/AUDIT severity band, never individual answers.
- **Recent, not all.** Last 5 craving logs, not the full history.
- **Consent toggle.** Settings has "Let Mitr use my tracker data" (default ON for recovery persona, with a clear explanation). If OFF, Mitr gets persona + language only.
- **Turn-level memory within a chat.** Within one conversation, the full message history is in context. Between conversations, only the DB-derived snapshot carries over (plus a one-line "last conversation summary" if we have it — stretch goal).

## Relapse-risk insight (the "ML" feature)

A transparent, explainable scoring model — deliberately rule-based/weighted, not a black box, so we can show judges exactly why a nudge fired.

**Signals (weights to tune during build):**
- Craving intensity spike (last 24h vs 7-day average)
- Consecutive unresolved cravings
- Negative mood trend over 3+ days
- Streak break proximity (e.g. day 3, day 7 — known relapse-risk points)
- Time-of-day pattern (if cravings cluster at a certain hour, pre-emptive nudge before it)
- **Nicotine-specific**: Cigarettes-per-day > 10/day for >5 years = higher baseline risk; recent pack-count milestones crossed without celebration

**Output:** `risk_score` (0–1) + `reasons` list (human-readable). If score crosses threshold → a gentle, non-alarming nudge ("Evening has been a tough time this week — want a quick breathing exercise or a chat with Mitr?").

**Stretch (post-demo):** replace weights with a tiny trained model (logistic regression on the user's own logs) — mention in pitch as "personalized over time".

## What we deliberately do NOT remember / do

- No cross-user data. No server-side profiles.
- No reading contacts, location, or files beyond what a feature explicitly needs (SOS uses the dialer; locator uses state selection, not GPS, in v1).
- No uploading of assessment answers or chat transcripts anywhere.

## Open questions

- Do we add "conversation summary" memory across chats for v1? (Recommendation: no — the DB snapshot is enough for the demo.)
- Nudge fatigue: how often can the app notify? (Cap: max 2 proactive nudges/day, user-adjustable.)

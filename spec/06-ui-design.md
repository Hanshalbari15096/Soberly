# 06 — UI Design

## Design principles

1. **Calm, hopeful, dignified.** This is a recovery app — no scary red alarms, no shame imagery. Warm and encouraging. SOS is the one place with high-contrast urgency.
2. **Big touch targets, low text density.** Works for stressed users and low digital literacy.
3. **Hindi-first typography.** Devanagari renders beautifully; design with Hindi as the primary language, not an afterthought. English toggle everywhere.
4. **Offline status made friendly.** A subtle status chip ("सब कुछ ऑफ़लाइन काम कर रहा है ✓") turns the constraint into a feature.

## Visual language

- **Palette:** calm teal/sea-green primary (#0E7C7B range), warm amber accents for encouragement/streaks, soft off-white background, deep charcoal text. SOS uses a distinct high-contrast coral/red reserved ONLY for emergency actions.
- **Type:** `Noto Sans Devanagari` + `Inter` (or `Noto Sans`) — bundled, not fetched (offline!). Large sizes (body ≥ 16sp).
- **Shape:** rounded (12–16dp radii), soft cards, generous whitespace.
- **Illustration:** simple, hopeful line/flat illustrations (free sources or AI-generated, bundled). No stock-photo clichés of "addiction".
- **Dark mode:** v1-lite — one dark theme, low priority vs demo deadline.

## Screen inventory (v1)

| # | Screen | Key elements |
|---|---|---|
| 1 | Splash + language pick | हिन्दी / English cards |
| 2 | Persona picker | "मैं खुद के लिए" / "सीखने के लिए" / "किसी और की मदद के लिए" |
| 3 | Onboarding (3 slides) | What the app does, privacy promise ("आपका डेटा आपके फोन में ही रहता है") |
| 4 | Home (persona-aware) | Streak card, quick actions (log craving, mood), Mitr teaser, daily tip |
| 5 | Pledge flow | Write/choose pledge text → date → **certificate card** (share/download) |
| 6 | Tracker dashboard | Streak ring, money saved (₹), milestones timeline |
| 7 | Nicotine tracker & Health Timeline | Cigs avoided counter, pack savings math, body recovery progress (20m, 8h, 24h, 48h, 72h, 1w, 1y) |
| 8 | Craving log sheet | Intensity slider, trigger chips, mood emoji, substance chip → "coping now?" |
| 9 | Coping exercise | 60-sec breathing animation / urge-surfing timer |
| 10 | WHO ASSIST / AUDIT | One-question-per-screen, progress bar, result band card + guidance |
| 11 | Mitr chat | Chat UI, quick-reply chips ("Craving है", "Motivation दो", "Help समझो"), SOS card appears inline on crisis |
| 12 | SOS sheet | Big 1800-11-0031 (MoSJE) & 14416 (Tele-MANAS) buttons, emergency contacts, "call now" |
| 13 | Centre locator | State dropdown (Uttarakhand pre-selected) → list cards (call/direction buttons); map view when online |
| 14 | Library | Filter chips (type/language), download buttons with sizes, offline badge |
| 15 | Community Corner | Inspiring recovery journeys, peer wisdom cards, local pledge wall |
| 16 | Content reader | Clean reader (articles), simple player (audio/video) |
| 17 | Settings | Language, notifications, Mitr data consent, delete my data, about |

## Key flows

- **First launch:** 1 → 2 → 3 → (4 with pledge prompt). Target: pledge made within 90 seconds of install.
- **Craving moment (the critical path):** Home quick action → log sheet (3 taps) → coping exercise offer → Mitr offer. Design goal: user reaches help in **≤ 5 seconds** from opening the app.
- **Crisis path:** SOS button always visible (persistent FAB) → 14446 in one tap. Mitr crisis detection injects the SOS card inline mid-chat.

## Accessibility

- Contrast ≥ WCAG AA; screen-reader labels on all interactive elements; no text baked into images; works at system font scaling up to 1.3×.

## Wireframe plan

Low-fi wireframes for screens 4, 7, 9, 10, 11 first (the demo-critical five), then the rest. Owner + dates in [08-milestones.md](08-milestones.md).

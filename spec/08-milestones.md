# 08 — Milestones & Team Plan

**Deadline that matters: institute-level round on or before 15 Dec 2026.** Today is 1 Dec → **14 days**. This plan is aggressive but focused on a demo-grade build, not a production build.

## Team roles (5+ members)

| Role | Owns | Key deliverables |
|---|---|---|
| **A — Lead / Agent & AI** | Mitr, risk engine | Intent engine, crisis detector, online client, tools wiring (02) |
| **B — Core app & data** | DB, skills dispatcher, onboarding, pledge, settings | Schema (01), skill registry (04), flows |
| **C — Trackers & assessment** | Trackers, WHO ASSIST/AUDIT, risk data | Tracker UI+logic, assessment scoring |
| **D — UI/UX & content** | Design system, screens, learning library, content pack | Wireframes → screens (06), hi/en content, centre data |
| **E — Video, pitch & QA** | Demo video, deck, testing, dogfooding | Video (05), deck, bug triage, dress rehearsal |
| *(F, if 6th)* | Support B/C + assets | Illustrations, certificate gen, notifications |

Everyone: own your module end-to-end (UI + logic + tests-lite). Daily 15-min standup. All spec questions in 07 "Open decisions" resolved by Day 2.

## Timeline (14 days)

### Phase 0 — Setup & decisions (Day 1–2, Dec 1–2)
- [ ] Resolve open decisions (07): state mgmt, DB choice, LLM API, demo states for centre data
- [ ] Flutter project scaffold, CI, repo, ARB i18n skeleton, theme tokens
- [ ] Low-fi wireframes for the 5 demo-critical screens (06)
- [ ] Research: verified centre data + helpline numbers; WHO ASSIST/AUDIT official text hi/en (save to Research/)

### Phase 1 — Skeleton & core data (Day 3–5, Dec 3–5)
- [ ] DB schema + DAOs (01), skill registry + dispatcher (04), router + deep links
- [ ] Onboarding (language → persona → privacy) and pledge flow with certificate
- [ ] Navigation shell + persona-aware Home with placeholders
- [ ] SOS sheet working (14446 + emergency contacts)
- [ ] **Checkpoint:** can onboard → pledge → see Home → SOS dials, all offline

### Phase 2 — Feature build (Day 6–10, Dec 6–10)
- [ ] Recovery tracker + craving log + coping exercise + charts (C)
- [ ] Nicotine cessation tracker + health timeline benefits (C)
- [ ] WHO ASSIST/AUDIT flows with scoring bands (C)
- [ ] Mitr offline intent engine + crisis detector + tool calls through dispatcher (A)
- [ ] Online Mitr client with Groq Llama 3.3 + fallback (A)
- [ ] Relapse-risk rule engine + nudges (A + C)
- [ ] Centre locator offline list (Uttarakhand + National) (+ map online) (B)
- [ ] Community corner (curated recovery stories, peer wisdom, pledge wall) (D)
- [ ] Library + content reader/player + downloads (D)
- [ ] Design polish pass on all screens (D)
- [ ] **Checkpoint (Day 10): full demo flow works end-to-end offline**

### Phase 3 — Content, AI polish, i18n (Day 11–12, Dec 11–12)
- [ ] Content pack final: 10–15 items hi/en, compressed, bundled (D)
- [ ] Mitr response quality pass in Hindi + English; crisis phrase list finalized (A + D)
- [ ] Notifications (daily check-in, milestone, nudge cap) (B)
- [ ] Settings: language switch, consent toggle, delete-my-data (B)
- [ ] Full hi/en string audit (D)

### Phase 4 — Freeze, video, rehearsal (Day 13–14, Dec 13–15)
- [ ] Dogfooding day + bug triage (whole team, E leads)
- [ ] Stranger test (E)
- [ ] Demo video recorded + edited (E)
- [ ] Pitch deck + one-pager (E + A)
- [ ] **Submission freeze:** signed APK, clean-device install test, institute round demo

### Post-institute (if nominated)
- [ ] Judge feedback incorporated
- [ ] Stretch: on-device small model for Mitr, trained relapse model, more languages, iOS polish
- [ ] University submission by 20 Dec (institute handles nomination)

## Cut line (if behind schedule, drop in this order)

1. Online Mitr mode (offline intent engine is enough to demo)
2. Locator map view (offline list is enough)
3. Notifications (manual check-ins still demo fine)
4. Dark mode, certificate sharing polish
5. **Never cut:** offline core, SOS, crisis detector, WHO assessment, Hindi UI

## Definition of done (institute round)

A stranger can install the APK on an Android phone, turn on airplane mode, and complete: onboard → pledge → log craving → cope → chat with Mitr → take ASSIST → find a centre → SOS dials — with zero errors and zero network.

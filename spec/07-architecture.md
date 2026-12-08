# 07 — Architecture

High-level technical architecture for MuktiPath (Flutter, offline-first).

## Stack

| Layer | Choice | Notes |
|---|---|---|
| Framework | Flutter 3.24+ (Dart 3.5+) | Android primary (APK target for 15 Dec demo), iOS ready |
| State management | `flutter_riverpod` (v2.5+) | Declarative DI + reactive state, compile-safe |
| Local DB | `drift` (SQLite via `sqlite3_flutter_libs`) | Type-safe queries, reactive DAOs, offline persistence |
| Key-value | `shared_preferences` | Language, onboarding state, nudge caps |
| i18n | `flutter_localizations` + ARB files (hi_IN / en_US) | Bundled offline assets |
| Navigation | `go_router` (v14+) | Deep links (`muktipath://skill/<id>`) |
| Charts | `fl_chart` | Craving/mood trends & nicotine recovery milestones |
| Offline AI (Mitr) | Deterministic Intent Engine + RegEx Crisis Detector | 0MB model overhead, instant response, 100% offline |
| Online AI (Mitr) | Groq Cloud API (`llama-3.3-70b-versatile`) | ~800 tokens/sec sub-second response, zero cost for demo |
| Maps (online only) | `google_maps_flutter` | Offline list (Uttarakhand + national) is primary |
| Images/certs | `image` + `share_plus` | Pledge certificate generation/sharing |
| Dialer/SOS | `url_launcher` | One-tap dialing to 1800-11-0031 & 14416 Tele-MANAS |
| Notifications | `flutter_local_notifications` | Local scheduled check-ins (no FCM needed) |
| Connectivity | `connectivity_plus` | Toggle online/offline UI chip |

## Module layout (lib/)

```
lib/
  main.dart
  app/
    app.dart            # MaterialApp, router, theme
    router.dart         # go_router + deep links
    theme/              # colors, text, dark mode
  core/
    db/                 # drift tables, DAOs, migrations
    i18n/               # ARB loading, locale switch
    skills/             # skill registry + dispatcher (see 04)
    connectivity/
  features/
    onboarding/
    pledge/
    tracker/
    craving/
    assessment/
    sos/
    locator/
    library/
    mitr/               # AI companion
      agent/            # intent engine, online client, tools
      ui/
    risk/               # relapse-risk engine + nudges
    settings/
  shared/
    widgets/            # reusable UI
    utils/
```

## Skill dispatch (the backbone)

A central `SkillRegistry` maps skill IDs (from 04) to handlers. Both the UI and Mitr's tool layer resolve through it:

```
UI tap / deep link / Mitr tool call
        └──> SkillDispatcher.dispatch(id, params)
                    └──> handler runs (navigation, action, or side effect)
```

This guarantees Mitr can only do things a human can do, and keeps the agent layer thin.

## Data flow

```
[User action]
   │
   ▼
[Feature UI] ──writes──▶ [drift DB (local, source of truth)]
   │                          │
   │                          ├──▶ [Risk engine] ──▶ nudges
   │                          ├──▶ [Charts/stats]
   │                          └──▶ [Mitr context builder] ──▶ Mitr prompt
   ▼
[Network (optional)]
   ├── content downloads
   ├── centre map (online)
   └── online Mitr API (tool calls → SkillDispatcher)
```

**Key property:** the top path (UI → DB) never needs the network. The network branch is enhancement-only and has offline fallbacks.

## AI architecture (Mitr)

```
Mitr chat
   │
   ├── [Crisis detector]  (hard-coded, runs FIRST, every message)
   │        └── if crisis ──▶ open_sos() + stop loop
   │
   ├── [Mode select]  connectivity + user setting
   │      ├── OFFLINE: IntentEngine (intent → templated reply + tool calls)
   │      └── ONLINE:  LLM API (system prompt + tools) ──fallback──▶ OFFLINE
   │
   └── [Context builder]  (persona, streak, recent cravings, band, risk)
```

See [02-agent-and-tools.md](02-agent-and-tools.md) for prompts and tools.

## Security & privacy

- No backend in v1 → no server to breach. All data on-device.
- Sensitive tables (assessment answers, chat) never leave the device; no analytics/telemetry on content.
- Optional `sqlcipher` DB encryption if time permits.
- Permissions minimized: phone (dialer, for SOS), storage (content downloads), notifications. No contacts/location/GPS in v1.
- "Delete my data" wipes all local data.

## Build & CI (lightweight)

- `flutter analyze` + `flutter test` in CI (GitHub Actions) on push.
- Release APK build for demo; signed, tested on a clean device.
- Asset budget: keep APK + bundled content under a sensible size (target < 100MB total with content pack) — low-bandwidth install matters.

## Risks & mitigations

| Risk | Mitigation |
|---|---|
| On-device LLM too heavy/slow | Ship rule-based offline; treat on-device model as stretch |
| Online LLM API cost/latency | Cap context size; cache; offline fallback |
| Centre data accuracy | Verify against official/NGO sources before demo (research) |
| Scope creep before 15 Dec | Scope guardrails in 00; milestones in 08 enforce cut line |
| Devanagari rendering issues | Use Noto Sans Devanagari, test on real device early |

## Finalized Technical Decisions

1. **State Management**: `flutter_riverpod` (v2.5+) — clean providers, robust testing, no boilerplate.
2. **Local DB**: `drift` (SQLite) with DAOs for users, pledges, cravings, nicotine, assessments, centres.
3. **Online LLM**: Groq Cloud API (`llama-3.3-70b-versatile`) for blazing fast response and native bilingual empathy.
4. **Offline AI**: Deterministic Intent Engine + RegEx Crisis Gatekeeper.
5. **Seeded Centres**: Focus on Uttarakhand (host university state: AIIMS Rishikesh, Doon Medical College Dehradun, IRCA centres) + major national ATF centres.
6. **Verified Helplines**:
   - `1800-11-0031` (MoSJE National Drug De-addiction Helpline)
   - `14416` (Tele-MANAS)
   - `112` (National Emergency)

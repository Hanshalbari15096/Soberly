<div align="center">

# 🌿 Soberly · MuktiPath (मुक्तिपथ)

### *Your Path to Freedom — An Offline-First, Privacy-Preserving Recovery & Awareness Companion*

[![Flutter](https://img.shields.io/badge/Flutter-3.24%2B-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.5%2B-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Offline First](https://img.shields.io/badge/Offline--First-100%25%20Core-2E8B57?style=for-the-badge&logo=airplane&logoColor=white)](#-privacy--offline-first-architecture)
[![Trilingual](https://img.shields.io/badge/Languages-English%20%7C%20%E0%A4%B9%E0%A4%BF%E0%A4%A8%E0%A5%8D%E0%A4%A6%E0%A5%80%20%7C%20%E0%AA%97%E0%A5%81%E0%AA%9C%E0%AA%B0%E0%AA%BE%E0%AA%A4%E0%AB%80-FF7F50?style=for-the-badge)](#-bilingual--liquid-glass-experience)
[![Tests](https://img.shields.io/badge/Tests-97%20Passing-2EA043?style=for-the-badge&logo=checkmarx&logoColor=white)](#-verification--testing)
[![License: MIT](https://img.shields.io/badge/License-MIT-8A2BE2?style=for-the-badge)](LICENSE)

> **Built for the VMSBUTU *Nasha Mukti* (Drug-Free India) Initiative**  
> Combining **WHO-grade self-assessment**, **daily recovery & nicotine tracking**, **guided coping tools**, **instant crisis SOS**, and **Mitr** — a bilingual AI companion that works even in Airplane Mode.

[Core Features](#-core-features) · [Mitr AI Pipeline](#-mitr-ai-companion-offline--opt-in-streaming) · [Tech Stack](#%EF%B8%8F-tech-stack) · [Architecture](#-project-architecture) · [Getting Started](#-getting-started)

</div>

---

## ✨ Why Soberly?

Most recovery apps fail the people who need them most: they require sign-ups, upload sensitive health logs to cloud servers, assume fast mobile data, and lock support behind paywalls. **Soberly (MuktiPath)** flips that model completely:

| Pillar | Guarantee |
| :--- | :--- |
| 📴 **100% Offline-First Core** | Onboarding, pledge, streak & nicotine trackers, WHO screening, coping exercises, library, centre directory, and offline Mitr all run with **zero network**. |
| 🔒 **Zero Telemetry & On-Device Truth** | No accounts, no analytics, no crash trackers. All data lives locally in **Drift (SQLite)** and `SharedPreferences`, protected by an optional **4-digit PIN lock** and **one-tap data wipe**. |
| 🛟 **Crisis Safety First** | Deterministic crisis detection runs **before** any AI logic or network call, surfacing the SOS screen and Indian national helplines (**1800-11-0031**, **14416**, **112**) instantly. |
| 🌏 **Trilingual by Design** | Every screen, chart, assessment item, coping guide, and Mitr conversation is fully localized in **English**, **हिन्दी (Devanagari)** and **ગુજરાતી (Gujarati)** with bundled static fonts. |
| 🎨 **Sanzo Wada Liquid Glass UI** | Translucent frost panels, light & dark modes, continuous silver edge highlights, and a **10-stage animated Bear companion** that grows alongside your streak. |

---

## 🚀 Core Features

### 1. 🧭 Adaptive Onboarding, Persona Tailoring & Digital Pledge
* **Three User Journeys** (`/language` → `/persona` → `/onboarding` → `/intake` → `/privacy` → `/pledge`):
  * 🌱 **In Recovery** — sobriety ring, craving logs, action plan, and daily coping.
  * 📖 **Awareness & Prevention** — educational library, myth-busting, and WHO screening.
  * 🤝 **Family & Supporters** — guidance resources and treatment centre locator to help someone you care about.
* **Clean Single-Line Consent**: Transparent local-storage summary with a single-line `"I agree with terms and conditions"` confirmation.
* **Digital Pledge & Certificate** (`/pledge`, `/certificate`): Take a dated sobriety pledge, unlock milestones, and generate a shareable pledge certificate.
* **10-Stage Streak Bear Mascot + Growth Timeline**: An animated bear companion rendered from bundled multi-layer assets that evolves as your clean streak grows, with a **Bear Growth Stages timeline (Day 1 → Day 60)** on Home — Baby Bear → Teen Bear → Young Bear → Grown Bear → Fighting Bear — showing reached milestones with a check and upcoming ones locked.

---

### 2. 🤖 Mitr AI Companion (Offline + Opt-In Streaming)
Mitr (`मित्र` — friend) is a supportive, non-clinical companion engineered for recovery conversations without leaking personal data:

* **Always-On Offline Dialogue Engine** (`assets/data/mitr_replies.json`):
  * **11 Intents**: `craving_urge`, `relapse_guilt`, `boredom`, `stress`, `motivation`, `check_in`, `sleep`, `loneliness`, `anger`, `family`, and honest `unknown`.
  * **Transcript Turn Memory**: Counts prior turns per intent in the stored session so Mitr escalates naturally (**Acknowledge → Practical Technique → Reflective Question**) instead of repeating canned lines.
  * **Bilingual + Hinglish Matching**: Unicode-aware keyword scoring supporting English, Devanagari Hindi (including vowel matras), and Hinglish phrases.
  * **Natural Pacing**: 1.5-second thoughtful pause with an in-thread `"Mitr is thinking..."` bubble for local replies (crisis detection remains instant).
  * **Deep-Link Action Chips**: Context chips route straight from chat bubbles to **60-sec Breathing**, **5-4-3-2-1 Grounding**, **Coping Hub**, **Journal**, or **Action Plan**.
* **Exact Local Personal Answers** (`personal_answer_engine.dart`):
  * Ask *"How many days is my streak?"*, *"How much money have I saved?"*, *"How many cravings today?"*, or *"What's my action plan?"* — answered straight from your local Drift database without ever touching the network.
  * Protected by a **question-shape guard** so *"I have a craving"* gets immediate coping support rather than cold statistics.
* **Opt-In Streaming Online Mode (Off by Default)**:
  * Bring-your-own **Groq** (`gsk_…`) or **xAI** (`xai-…`) API key in **Settings → Mitr AI**, stored exclusively in `flutter_secure_storage` (`EncryptedSharedPreferences` on Android).
  * **SSE Token Streaming**: Streams replies live into a single growing bubble with automatic silent fallback to the offline engine on offline status, timeout, or error.
  * **Strict Data Boundary**: Only chat messages in the open thread leave the device — tracker numbers, journal entries, and WHO answers are **never** sent to any LLM provider.

#### Mitr Safety-First Message Pipeline

```mermaid
flowchart TD
    A["User Sends Message"] --> B{"Crisis Detector<br/>(Instant Regex · En/Hi)"}
    B -- "Match Found" --> C["Halt Reply Loop Immediately<br/>Log Crisis Flag Locally<br/>Open SOS Modal + 1800-11-0031 / 14416 / 112"]
    B -- "Safe" --> D{"Personal Progress Question?<br/>(Question Guard + Local DB)"}
    D -- "Yes" --> E["Wait 1.5s Thinking Bubble<br/>Answer From Drift DB Offline"]
    D -- "No" --> F{"Online Mode Enabled<br/>& Key Saved in Keystore?"}
    F -- "Yes" --> G["Stream SSE Reply<br/>(Chat History Only · No Tracker Data)"]
    G -- "Timeout / Offline / Error" --> H["Fallback: Offline Intent Engine"]
    F -- "No" --> H
    H --> I["Wait 1.5s Thinking Bubble<br/>Escalate Turn Reply + Action Chip"]
```

---

### 3. 📊 Recovery, Nicotine & Craving Trackers
Three focused workspaces inside the Trackers dashboard (`/trackers`):

* **Recovery Tab**:
  * Animated sobriety progress ring, current streak, **₹ money saved**, and units avoided.
  * One-tap action tiles (**Log Craving**, **60-sec Breathing**), **Craving Trend** chart, best streak, total clean days, hours reclaimed, milestone progress bar, streak calendar, and top recent triggers.
* **Nicotine Tab** (*Today / Week / Health*):
  * **Quick `+1` & Stepper `+ Add`**: Log avoided **Cigarette**, **Vape**, or **Tobacco** (`तंबाकू`) units with instant milestone toast feedback.
  * **7-Day Stacked Bar Chart** (`fl_chart`): Visualizes avoided units broken down by product type across the week.
  * **WHO Tobacco Quit Health Timeline**: Tracks physiological recovery milestones from **20 minutes** (heart rate normalizes) up to **1 year**.
* **Journal Tab & Insights** (`/journal`):
  * Daily 5-point mood check-in, private reflections, journaling streak, 7/30-day mood trend charts, and weekly rule-based behavioral insights.

---

### 4. 🌬️ Craving Logger, Guided Coping & Action Plan
* **Craving Log** (`/craving/log`): Record urge intensity (`1–10`), emoji moods, common triggers (`Stress`, `Boredom`, `Social`, `Smoke`, `Habit`, etc.), and coping strategy used.
* **Guided Coping Hub** (`/coping`):
  * 🌬️ **Slow Breathing** (`/coping/breathing`) — paced 60-second breath guide.
  * 👀 **5-4-3-2-1 Grounding** (`/coping/grounding`) — sensory step-through exercise.
  * 🌊 **Urge Surfing** (`/coping/urge-surfing`) — guided timer to ride out peak cravings.
  * Every session records completions locally in Drift (`CopingCompletions`).
* **Action Plan & Cost-Benefit** (`/action-plan`, `/cost-benefit`): Create *if-then* implementation rules, track daily goals, and weigh personal pros/cons of quitting.
* **Explainable Relapse-Risk Check** (`/risk`): Transparent local scoring (`RiskEngine`) from your own logs with practical, non-clinical next steps.

---

### 5. 📋 Tap-to-Advance WHO ASSIST Self-Assessment
* Standardized screening flow (`/assessment` → `/assessment/result`) powered by bundled `assets/data/who_assist.json` (8 items, 4-point scale).
* **Frictionless UX**: No extra `Next` or `Submit` button — tapping an option highlights your choice and automatically glides to the next question (or calculates your score and risk band on the final item), with a `Previous` button to revise earlier answers.
* **Non-Clinical Stance**: Displays informational risk bands (`Low`, `Moderate`, `High`, `Dependence-level`) and routes to professional support or SOS when needed — never diagnoses or prescribes.

---

### 6. 🆘 Emergency SOS & Treatment Centre Locator
* **Always-Available SOS** (`/sos`, reachable even before onboarding completes):
  * One-tap native dialer buttons for:
    * 📞 **1800-11-0031** — National Drug De-addiction Helpline (MoSJE)
    * 🧠 **14416** — Tele-MANAS Mental Health Helpline
    * 🚑 **112** — National Emergency
  * Quick-call buttons for your own **Trusted Emergency Contacts** saved locally in Settings.
* **Offline Treatment Centre Locator** (`/centres`):
  * Pre-seeded directory (`assets/data/centres.json`) of de-addiction centres & IRCAs (focused on Uttarakhand & national hubs) with search, type filters, honest directory-listing badges, and one-tap maps handoff when online.

---

### 7. 📚 Offline Library & Community Support
* **Offline Library** (`/library`): **24 bundled bilingual items** across Articles, Guided Audio timers, and Video guides with category filters and offline bookmarking.
* **Community** (`/community`): Curated recovery stories, peer wisdom cards, soft persona filter (*For you* / *Everyone*), and an anonymous local pledge wall.

---

### 8. 🎨 Trilingual & Liquid-Glass Experience
* **Bundled Typography**: `Playfair Display` (editorial titles), `Inter` (clean UI & stats), `Noto Sans Devanagari` (crisp Hindi rendering) and `Noto Sans Gujarati` (crisp Gujarati rendering) bundled directly inside `assets/fonts/` (`GoogleFonts` runtime fetching disabled).
* **Local Reminders & App Lock** (`/settings`):
  * Schedule daily mood check-in and evening journal nudges entirely on-device (`flutter_local_notifications` + `flutter_timezone`).
  * Optional **4-digit PIN lock** using salted SHA-256 (`crypto`) that re-locks whenever the app goes to background.

---

## 🛠️ Tech Stack

| Layer | Technology | Purpose |
| :--- | :--- | :--- |
| **Framework** | Flutter (`>=3.24.0`) · Dart (`>=3.5.0`) | Cross-platform Android-first UI |
| **State Management** | `flutter_riverpod` (`^2.6.1`) | Reactive providers, controllers, and DI |
| **Local Database** | `drift` (`^2.35.4`) + `sqlite3_flutter_libs` | Offline-first SQLite source of truth (13 tables, schema v3) |
| **Secure Storage** | `flutter_secure_storage` (`^9.2.2`) | Platform keystore for optional user API keys |
| **Preferences & Crypto** | `shared_preferences` · `crypto` | Locale, onboarding flags, salted SHA-256 PIN |
| **Navigation** | `go_router` (`^14.8.1`) | Declarative routes with onboarding & SOS guards |
| **Charts** | `fl_chart` (`^0.68.0`) | 7-day stacked nicotine bars, craving & mood trends |
| **Notifications** | `flutter_local_notifications` · `flutter_timezone` | On-device scheduled recovery nudges |
| **Localization** | `flutter_localizations` · `intl` (`app_en.arb`, `app_hi.arb`, `app_gu.arb`) | Full English + Hindi + Gujarati UI parity |
| **Online Enhancement** | `http` · `connectivity_plus` | Optional Groq / xAI SSE streaming & connectivity check |

---

## 📁 Project Architecture

```text
Soberly/
├── assets/
│   ├── data/                  # Bundled offline JSON packs (centres, helplines, who_assist,
│   │                          # mitr_replies, crisis_phrases, content_items, community)
│   ├── fonts/                 # Bundled Inter, PlayfairDisplay, NotoSansDevanagari & NotoSansGujarati TTFs
│   ├── images/                # app_logo.png (embracing-curves heart app icon artwork)
│   │   └── mascot/            # 10-stage animated Bear companion body & arm layers
│   └── l10n/                  # app_en.arb, app_hi.arb & app_gu.arb trilingual string catalogues
├── lib/
│   ├── app/                   # Router (go_router), liquid-glass tokens (design.dart), themes
│   ├── core/                  # Drift DB (13 tables, v3), DataLoader, PrefKeys, i18n, LockGate
│   ├── shared/                # Reusable GlassPanel, ClayCard/Button, DailyQuoteCard, Drawer
│   └── features/
│       ├── action_plan/       # If-then goals, ActionPlanCard, Cost-Benefit worksheet
│       ├── assessment/        # Tap-to-advance WHO ASSIST screen & risk-band scorer
│       ├── community/         # Recovery stories, peer wisdom, anonymous pledge wall
│       ├── craving/           # Craving logger, 60s Breathing, 5-4-3-2-1 Grounding, Urge Surfing
│       ├── day_one/           # Day One interactive reflection experience
│       ├── home/              # Persona-aware Home tab, Streak Bear Mascot, Quick tiles
│       ├── journal/           # Mood check-in, reflections, 7/30-day charts, weekly insights
│       ├── library/           # 24-item offline library & guided audio timer
│       ├── locator/           # Pre-seeded de-addiction centre directory & filters
│       ├── mitr/              # Crisis detector, offline intent engine, personal answer
│       │                      # engine, SSE streaming service, chat UI & Settings provider
│       ├── onboarding/        # Language, Persona, Slides, Intake & single-line Privacy consent
│       ├── pledge/            # Sobriety pledge & shareable certificate
│       ├── profile/           # User recovery profile & progress summary
│       ├── risk/              # Explainable local relapse-risk scoring & nudges
│       ├── security/          # 4-digit PIN LockGate & salted SHA-256 verification
│       ├── settings/          # Language, theme, PIN, Reminders, Mitr AI opt-in, Wipe data
│       ├── sos/               # 1-tap national helplines (1800-11-0031, 14416, 112) & contacts
│       └── trackers/          # Recovery, Nicotine (Cigarette/Vape/Tobacco) & WHO health timeline
├── spec/                      # Product, AI safety, data schema & architecture specifications
└── test/                      # Unit & widget test suites (97 tests)
```

---

## ⚡ Getting Started

### Prerequisites
* **Flutter SDK** `>= 3.24.0` & **Dart** `>= 3.5.0`
* **Java JDK 17–21** (required by Android Gradle; JDK 27 is not supported by Gradle)
* Android SDK / Emulator or physical Android device (minSdk 24)

### Run Locally

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate English & Hindi localization classes
flutter gen-l10n

# 3. Run the app (100% offline-ready out of the box)
flutter run
```

> **Optional Online Mitr Setup:** No API key is bundled in source code. To try streaming online replies, open **Settings → Mitr AI** inside the app and paste your own **Groq** (`gsk_...`) or **xAI** (`xai-...`) key, or pass `--dart-define=GROQ_API_KEY=your_key` at build time.

---

## 🧪 Verification & Testing

```bash
# Static analysis (must be error & warning clean)
dart analyze lib test

# Run full unit + widget test suite (97 tests)
flutter test

# Build universal release APK
flutter build apk --release
```

### What Is Tested
* ✅ **Crisis Safety & Mitr Conversation**: Instant crisis detection halting online calls, personal local DB lookup guard, turn escalation, unknown intent handling, and SSE streaming privacy guard (`test/mitr_conversation_test.dart`, `test/online_mitr_service_test.dart`).
* ✅ **Mitr Pacing & Chat UI**: 1.5s thinking delay + `"Mitr is thinking..."` indicator and localized chips (`test/mitr_chat_screen_test.dart`).
* ✅ **WHO ASSIST Scoring**: Risk band evaluation across score boundaries (`test/assessment_scorer_test.dart`).
* ✅ **UI & Flow Regressions**: Single-line terms consent, tap-to-advance assessment, Tobacco & `+ Add` nicotine controls, Home/Recovery layouts, and Settings PIN/online opt-in (`test/ui_updates_test.dart`, `test/craving_ui_and_trend_test.dart`, `test/settings_screen_test.dart`).

---

## 📄 License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE) for details.

<div align="center">

*Built with care for recovery, dignity, and privacy — one clean day at a time.*

</div>

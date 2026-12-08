# Soberly — AI Agent Implementation Specification (`implement.md`)

> **Current Status:** Phase 2 is partially complete. Core demo-critical tracking, assessment, and offline centre locator features are built, and the Claymorphism design system is ready. Focus is now on completing the remaining demo-critical items (**Mitr offline intent engine + crisis detector** and **Nicotine tracker + health timeline**).

## 1. Project Overview

* **App Name:** Soberly
* **Target Audience:** Youth / Gen-Z ("spoiled youth" demographic) dealing with behavioral or substance addictions. Relatable, modern, non-preachy, and gamified.
* **Design System:** **Claymorphism** (system ready; ongoing polish pass).
* **Target App Size:** $\le 100\text{ MB}$ (Use SVG/Rive/Lottie over heavy media, offline-first lightweight data, and cloud APIs for online AI).
* **Tech Stack:**
  * **Framework:** Flutter (Dart)
  * **Local Database:** SQLite (`sqflite` or `drift`) for offline-first tracking, streaks, craving logs, and user profile.
  * **State Management:** Riverpod or BLoC.
  * **AI Companion ("Mitr"):** Hybrid architecture — **Offline Intent Engine + Crisis Detector** (demo-critical) + **Online Mitr via Groq / Gemini / Llama / Grok** (Cut line #1).

---

## 2. Current Progress Tracker (Phase 2)

| Phase 2 Item | Status | Notes / Scope |
| :--- | :---: | :--- |
| **Recovery tracker + craving log + coping + charts** | ✅ Done | Core done: streak ring, craving log, coping timer. |
| **WHO ASSIST/AUDIT flows** | ✅ Done | 8-item demo subset completed. |
| **Centre locator offline list** | ✅ Done | 5 offline rehab/support centres implemented. |
| **Design polish pass** | 🔄 In Progress | Claymorphism system ready; apply across new screens. |
| **Mitr offline intent engine + crisis detector** | ❌ High Priority | **Demo-critical** — required for "chat with Mitr" DoD. |
| **Nicotine tracker + health timeline** | ❌ Next Priority | Completes the "trackers" demo flow. |
| **Community corner** | ❌ Pending | Stories, peer wisdom, pledge wall. |
| **Library + content reader** | ❌ Pending | Curated learning resources & reader view. |
| **Relapse-risk engine + nudges** | ❌ Pending | Risk scoring & proactive intervention nudges. |
| **Online Mitr + Groq** | ❌ Pending | **Cut line #1** — cloud LLM + full-duplex voice upgrade. |

---

## 3. Recommended Architecture

```
lib/
├── core/
│   ├── constants/        # Claymorphism theme, colors, strings, size optimizations
│   ├── database/         # SQLite setup, migrations, DAOs
│   ├── localization/     # English, Hinglish, Tamil + 28 languages (l10n)
│   └── services/         # Mitr Offline Engine, Crisis Detector, Groq/LLM Service, Risk Engine
├── features/
│   ├── onboarding/       # Intake queries + WHO ASSIST/AUDIT 8-item flow (✅)
│   ├── home/             # Streak ring, craving log, coping timer (✅), avatar, quotes
│   ├── trackers/         # Nicotine tracker + health timeline (❌ Next)
│   ├── journey/          # Daily tasks, steady progress challenges
│   ├── help_sos/         # SOS button, grounding, Offline Centre Locator (✅ 5 centres)
│   ├── mitr_ai/          # Beaver mascot ("Mitr"), offline intent chat (❌ High), online Groq
│   ├── community/        # Community corner: stories, peer wisdom, pledge wall, chats (❌)
│   └── library/          # Learning resources + content reader (❌)
└── main.dart
```

---

## 4. Local Database Schema (SQLite)

Maintain and extend the following local tables:

* `user_profile`: `id`, `age`, `weight`, `height`, `sex`, `addiction_type`, `root_cause`, `duration`, `goal`, `assist_audit_score`, `preferred_language`, `created_at`
* `streaks`: `id`, `start_date`, `last_checkin_date`, `current_streak_days`, `longest_streak_days`, `relapse_count`
* `craving_logs`: `id`, `timestamp`, `intensity`, `trigger`, `coping_used`, `outcome`
* `nicotine_logs`: `id`, `timestamp`, `product_type`, `units_avoided`, `money_saved`, `milestone_reached`
* `daily_tasks`: `id`, `title`, `description`, `is_completed`, `xp_reward`, `scheduled_date`
* `avatar_state`: `id`, `level`, `xp`, `current_stage`, `unlocked_cosmetics_json`
* `chat_history`: `id`, `sender` (`user` | `mitr`), `message`, `detected_intent`, `is_crisis`, `timestamp`, `session_id`
* `pledges`: `id`, `user_alias`, `pledge_text`, `created_at`

---

## 5. Feature Specifications & Remaining Work

### A. Mitr AI Companion (Beaver Mascot) — ❌ High Priority (Demo-Critical)
* **Mascot:** Stylized **Beaver** named **Mitr** (friendly, witty, zero-judgment, Gen-Z tone).
* **1. Offline Intent Engine + Crisis Detector (Build Now):**
  * Lightweight local NLP/keyword + pattern-matching intent classifier (e.g., `craving_urge`, `relapse_guilt`, `boredom`, `stress`, `motivation`, `check_in`).
  * **Crisis Detector:** High-priority local rule/keyword detector for self-harm, severe withdrawal, or acute crisis. Immediately surfaces the **SOS / Offline Centre Locator** and crisis helpline cards.
  * Context-aware offline responses referencing the user's SQLite profile and streak.
* **2. Online Mitr + Groq (Cut Line #1):**
  * Abstract `AiProvider` supporting **Groq** (primary fast inference), **Gemini**, **Llama**, and **Grok**.
  * Full-duplex voice talk sessions (barge-in support) + multilingual support (**English, Hinglish, Tamil + 28 languages**).

### B. Nicotine Tracker + Health Timeline — ❌ Next Priority
* **Tracker:** Log nicotine intake/avoidance (cigarettes, vapes, pouches), daily cost saved, and cravings resisted.
* **Health Timeline:** Visual physiological recovery timeline (e.g., 20 mins: heart rate drops; 24 hrs: CO clears; 72 hrs: breathing eases; 2 weeks: circulation improves) styled with Claymorphism cards.

### C. Completed Core Modules (Maintain & Polish)
* **Onboarding & Assessment (✅):** 6-step intake (Age, Weight/Height/Sex, Addiction, Root Cause, Duration, Goal) + **WHO ASSIST/AUDIT 8-item demo subset**.
* **Recovery Tracker (✅):** Streak ring, craving log, coping timer, and charts.
* **Help / SOS (✅):** **Offline Centre Locator** with 5 pre-loaded centres + SOS grounding flow.

### D. Community Corner — ❌ Pending
* **Stories & Interviews:** Curated recovery stories and peer Q&As.
* **Peer Wisdom:** Bite-sized tips and coping strategies shared by recovering youth.
* **Pledge Wall:** Interactive wall where users post and view daily sobriety pledges.

### E. Library + Content Reader — ❌ Pending
* **Learning Resources:** Categorized articles/guides on addiction science, triggers, and habit rewiring.
* **Content Reader:** Clean, distraction-free Claymorphic reader view with reading time estimates and bookmarking.

### F. Relapse-Risk Engine + Nudges — ❌ Pending
* Local heuristic scoring model combining recent `craving_logs` frequency/intensity, streak length, and missed check-ins.
* Triggers proactive local notifications ("nudges") or Mitr check-ins when risk crosses a threshold.

---

## 6. AI Agent Execution Queue (Immediate Next Steps)

Instruct the agent to execute strictly in this priority order:

1. **Task 1 (Demo-Critical): Mitr Offline Intent Engine + Crisis Detector**
   * Build the offline intent classifier, crisis detection interceptor, and Claymorphic chat UI to satisfy the "chat with Mitr" definition of done.
2. **Task 2 (Next Priority): Nicotine Tracker + Health Timeline**
   * Implement `nicotine_logs` SQLite table, tracker UI, and milestone health timeline to complete the trackers demo flow.
3. **Task 3: Community Corner**
   * Build Stories, Peer Wisdom, and Pledge Wall screens with local/mock seed data.
4. **Task 4: Library + Content Reader**
   * Build resource directory and clean reader screen with bundled markdown/JSON articles.
5. **Task 5: Relapse-Risk Engine + Nudges & Design Polish**
   * Wire up risk heuristics, local nudges, and run a final Claymorphism polish pass.
6. **Task 6 (Cut Line #1): Online Mitr + Groq**
   * Plug in Groq API + full-duplex voice streaming if time permits before demo.
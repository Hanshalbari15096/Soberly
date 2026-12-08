# 00 — Project Overview

## Project

**MuktiPath** — *Your path to freedom.* (alternatives: **Nirnay**, **Sankalp**, **MuktiSetu**)

A mobile app for the VMSBUTU "Nasha Mukti" (Drug-Free India) Mobile App Development Hackathon, under the national mission of building a drug-free India.

**One-liner:** An offline-first, multilingual companion app that helps people prevent, understand, and recover from substance use — combining WHO-standard self-assessment, recovery tracking, emergency support, and an AI companion that works even on low bandwidth.

## Hackathon facts

| Item | Detail |
|---|---|
| Organizer | VMSBUTU (Uttarakhand Technical University), Dehradun |
| Theme | Nasha Mukti (Drug-Free India) |
| Prizes | ₹1,00,000 / ₹75,000 / ₹50,000 |
| Institute-level round | on or before **15 Dec 2026** ← our target |
| University submission | 20 Dec 2026 (best entry nominated by institute) |
| First evaluation round | Second week of Jan 2027 |
| Final round | Feb 2027 at the university |
| Contact | nmbh.vmsbutu@uktech.net.in · 6393343938 (student coordinator) |

## Hackathon focus areas (from the brief)

The app must be **low-bandwidth and offline-first**, incorporating:

1. **Multilingual learning resources** (Hindi + English bundled offline, low-bandwidth downloads)
2. **WHO ASSIST / AUDIT self-assessment** (Standardized screening with risk bands & clinical referral guidance)
3. **Emergency calling** (1-tap dialer to national de-addiction 1800-11-0031, Tele-MANAS 14416, 112, and personal emergency contacts)
4. **Treatment centre locator** (Pre-seeded offline directory focusing on Uttarakhand/Dehradun host region + national hubs; interactive map online)
5. **Recovery and nicotine trackers** (Sobriety streak, money saved in ₹, dedicated smoke-free health timeline)
6. **Digital pledge** (Personalized pledge generation with shareable certificate card)
7. **AI/ML-enabled support features** (Bilingual "Mitr" companion + explainable relapse-risk engine)
8. **Community engagement** (Curated offline recovery stories, peer wisdom, and anonymous local pledge wall)

All of the above are in scope for MuktiPath v1 (see [02-agent-and-tools.md](02-agent-and-tools.md) and the feature map below).

## Target users

Three user groups, each with a clear entry path into the app:

1. **Users in recovery** — the primary user. Gets daily motivation, streak tracking, craving/nicotine logging, SOS, AI companion, and a supportive community feel.
2. **General / awareness audience** — students, young adults, curious users. Gets multilingual educational content, self-assessment (WHO ASSIST/AUDIT), myth-busting, and a digital pledge wall.
3. **Family & supporters** — parents, siblings, friends. Gets guidance resources ("how to talk to someone using"), signs & symptoms reference, and treatment centre locator to help someone else.

Design implication: the onboarding asks "Who are you here for?" (Myself / To learn / To help someone) and tailors the home screen accordingly — all features stay available to everyone.

## Core feature map (v1)

| Feature | What it does | Offline? |
|---|---|---|
| Onboarding & persona | 3-path entry (Myself / Learn / Help someone), language pick | ✅ |
| Digital pledge | Personalized pledge with date, name, shareable certificate card | ✅ |
| Recovery tracker | Sobriety streak, money saved, days-saved calculator | ✅ |
| Nicotine tracker | Cigarettes avoided, ₹ saved per pack, physical health recovery timeline | ✅ |
| Craving / trigger tracker | Log cravings, triggers, mood; charts over time | ✅ |
| WHO ASSIST / AUDIT | Standard scored questionnaire, severity bands, guidance | ✅ |
| Learning resources | Articles, videos, audio in Hindi + English; downloadable | ✅ (downloads need network once) |
| SOS & Emergency calling | One-tap call to helplines (1800-11-0031, 14416 Tele-MANAS, 112), emergency contacts | ✅ (call uses native dialer) |
| Treatment centre locator | Uttarakhand-focused + national directory offline + map view when online | ✅ list / 🌐 map |
| AI companion ("Mitr") | Bilingual companion for cravings, motivation, coping; deterministic offline + Groq Llama 3.3 online | ✅ basic / 🌐 full |
| Relapse-risk insight | Rule-based explainable scoring from tracker data, nudges | ✅ |
| Community engagement | Curated offline recovery stories, peer wisdom, anonymous local pledge wall | ✅ |

## What makes it stand out (pitch angles)

1. **Truly offline-first** — every core feature works with zero connectivity; the AI companion is the only network-dependent feature and even it has an offline mode.
2. **AI with a purpose** — "Mitr" the AI companion is trained-framed around craving support and motivational interviewing style, not a generic chatbot; relapse-risk insights come from the user's own tracker data.
3. **WHO-grade assessment** — using real WHO ASSIST/AUDIT instruments with proper scoring bands, not made-up quizzes.
4. **Three audiences, one app** — prevention (awareness), treatment (assessment + locator), recovery (trackers + AI) covering the full journey.
5. **Made for India & Uttarakhand** — Hindi-first UI, ₹ money-saved tracker, national helplines (1800-11-0031, 14416), pre-loaded Uttarakhand centres (AIIMS Rishikesh, Dehradun IRCA).

## Platform & stack

- **Framework:** Flutter (Android primary target for 15 Dec demo, iOS ready)
- **Language:** Dart 3.5+
- **State management:** `flutter_riverpod` (v2.5+)
- **Local DB:** `drift` (SQLite)
- **AI Backend:** Groq Cloud API (`llama-3.3-70b-versatile`) online, Rule-based Intent Engine offline
- **Languages v1:** Hindi (`hi_IN`, default) + English (`en_US`)
- **Offline strategy:** 100% local-first storage, network is enhancement-only

## Team

5+ members (IIIT Vadodara). Role split and milestone plan: see [08-milestones.md](08-milestones.md).

## Scope guardrails (demo by 15 Dec)

- **In (demo):** onboarding + pledge, trackers, WHO assessment, SOS + offline centre list, learning resources (10–15 curated items), Mitr chatbot (basic offline + online mode), relapse-risk nudges (rule-based).
- **Deferred:** user-generated community, counsellor portal, audio/video streaming, regional languages beyond Hindi, iOS polish (Android demo is the target device).
- Success = a smooth 5-minute demo of the full journey: onboard → pledge → log a craving → get an AI nudge → take ASSIST → SOS.

## Document map

| File | Contents |
|---|---|
| 00-overview.md | This file — project, users, feature map, pitch |
| 01-data-and-sync.md | Local DB schema, offline-first sync design |
| 02-agent-and-tools.md | Mitr AI companion: model choice, prompts, tools |
| 03-memory-and-context.md | What the AI/other features remember and why |
| 04-commands-and-skills.md | App command structure, reusable "skills" (actions) |
| 05-review-video.md | Demo video & pitch plan |
| 06-ui-design.md | Screens, flows, visual language |
| 07-architecture.md | Full technical architecture |
| 08-milestones.md | Team split + timeline to 15 Dec |
| AGENTS.md | Instructions for AI coding agents working on this repo |

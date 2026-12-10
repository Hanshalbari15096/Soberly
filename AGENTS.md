# AGENTS.md — Instructions for AI coding agents working on MuktiPath

This repo is **MuktiPath**, a Flutter app for the VMSBUTU Nasha Mukti (Drug-Free India) hackathon. The spec lives in `spec/` — read it before writing any code.

## Read order

1. `spec/00-overview.md` — project, users, feature map, scope guardrails
2. `spec/07-architecture.md` — stack, module layout, data flow
3. The spec file for the area you're touching (01 data, 02 AI, 04 skills, 06 UI, 08 milestones)

## Hard rules

- **Offline-first is non-negotiable.** Core features (onboarding, pledge, trackers, assessment, SOS, offline Mitr, library, centre list) must work with zero network. Never add a network dependency to a core path.
- **Privacy is non-negotiable.** Never send assessment answers, chat transcripts, tracker data, or any user content to any server, analytics tool, or log. No telemetry. The only outbound calls allowed: content downloads, centre map tiles, and the online Mitr API.
- **Crisis safety first.** In any Mitr code path, the crisis detector runs before anything else and its behavior (surface SOS card + helpline 14446, stop the loop) must never be bypassed, weakened, or made model-dependent.
- **Skills are the only action layer.** All user-facing actions go through the `SkillRegistry`/dispatcher (`core/skills/`). Mitr tools resolve through the same dispatcher — never duplicate action logic in the agent layer.
- **Local DB is the source of truth.** UI reads/writes via drift DAOs. The network branch is enhancement-only with offline fallbacks.
- **Hindi + English + Gujarati everywhere.** Every user-visible string goes in ARB files for all three locales (`app_en.arb`, `app_hi.arb`, `app_gu.arb`). No hardcoded strings in widgets.
- **Respect the scope guardrails** in `spec/00-overview.md` and the cut line in `spec/08-milestones.md`. When a request would expand scope before the 15 Dec deadline, say so and suggest deferring it.
- **Non-clinical stance.** The app never diagnoses, prescribes, or gives medical advice. Guidance text defers to professionals and offers locator/SOS.

## Conventions

- Flutter/Dart; follow `flutter analyze` clean. State management and DB choices per `spec/07-architecture.md` once decided — don't introduce a second state/DB library.
- Module layout per 07: features under `lib/features/<name>/`, shared in `lib/core/` and `lib/shared/`.
- Tests: at minimum, unit-test assessment scoring, crisis detection, and the skill dispatcher.
- Commits: small, imperative ("add craving log sheet"), reference spec file when relevant.
- Assets (content pack, centre data, ARB files) are data — validate JSON shape at load, fail soft to bundled defaults.

## When unsure

- Spec conflict or ambiguity → ask the team lead (human), don't invent.
- Something in the email/brief (e.g. judging criteria, submission format) needs verification → flag it, use `Research/` folder for findings.
- Never invent WHO scoring bands, helpline numbers, or centre data — verify from sources and cite in `Research/`.

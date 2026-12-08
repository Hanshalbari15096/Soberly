# 04 — Commands & Skills

How actions are organized inside the app. We use a "skills" pattern: **every user-facing action is a named, reusable skill** with a trigger (UI element, deep link, or Mitr tool call) and an implementation. This keeps Mitr's tool calls ([02-agent-and-tools.md](02-agent-and-tools.md)) and the UI pointing at the same code.

## Skill registry

Each skill = `id`, `title (hi/en)`, `icon`, `entry points`, `handler`.

### Core skills

| Skill ID | What it does | Entry points |
|---|---|---|
| `pledge.create` | Guided pledge flow → saves pledge, generates shareable certificate | Onboarding, Home, Mitr tool |
| `tracker.open` | Recovery dashboard: streak, money saved, milestones | Home, bottom nav |
| `nicotine.track` | Smoke-free tracker: cigs avoided, pack math, body recovery timeline | Home, tracker tab |
| `craving.log` | Quick craving log (intensity, trigger, mood, substance) | Home quick action, tracker, Mitr tool |
| `craving.cope` | 60-second coping exercise (breathing / urge-surfing timer) | After craving.log, Mitr, Home |
| `assessment.start` (variants: `assist`, `audit`) | WHO questionnaire flow with scored result + guidance | Home, resources, Mitr tool |
| `sos.open` | SOS sheet: 1800-11-0031 / 14416 Tele-MANAS, emergency contacts, one-tap dial | Persistent SOS button, Mitr tool |
| `sos.add_contact` | Add/edit emergency contacts | SOS sheet, settings |
| `locator.open` | Treatment centre locator (offline list by state; map online) | Home, resources, Mitr tool |
| `library.open` | Learning resources hub (filter by type/language) | Bottom nav |
| `library.download` | Download a content item for offline use | Library |
| `community.open` | Community corner: peer stories, local pledge wall, encouraging notes | Home, library tab |
| `mitr.chat` | Open AI companion chat | Persistent Mitr button, Mitr tool |
| `risk.nudge` | Show a supportive nudge with coping options | Triggered by risk engine |
| `mood.log` | Quick daily mood check-in | Home daily prompt |
| `story.read` | Curated recovery stories (community corner lite) | Library |
| `settings.privacy` | Data controls: export/delete my data, Mitr consent toggle | Settings |
| `language.switch` | Switch UI language hi/en | Settings, onboarding |

### Command patterns

- **Bottom navigation (4 tabs):** Home · Trackers · Library · Mitr. SOS is a persistent floating action button, always one tap away.
- **Home screen** is persona-aware: recovery → streak + quick log + Mitr; awareness → learn + pledge + assess; supporter → resources + locator + SOS.
- **Deep links** (`muktipath://skill/<id>`) so notifications, Mitr, and the certificate can deep-link into any skill.
- **Mitr tool calls map 1:1 to skills.** The agent layer just resolves skill IDs and required params — one dispatch table, no duplicated logic (see [02-agent-and-tools.md](02-agent-and-tools.md)).

## Notification "commands" (proactive)

| Trigger | Notification | Action |
|---|---|---|
| Daily check-in time | "How are you feeling today?" | `mood.log` |
| Streak milestone (3/7/30/100 days) | Celebration | `tracker.open` |
| Risk nudge (max 2/day) | Gentle coping offer | `craving.cope` or `mitr.chat` |
| Pledge anniversary | "1 month since your pledge" | `tracker.open` |

All notifications are user-configurable in settings (respect nudge-fatigue cap from [03-memory-and-context.md](03-memory-and-context.md)).

## Non-goals for v1

- Voice commands / speech input (mention as roadmap).
- User-generated community posting (curated stories only).
- Counsellor chat/booking.

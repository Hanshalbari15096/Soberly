# 02 — Agent & Tools (Mitr, the AI companion)

"Mitr" (मित्र — friend) is the AI companion. It is the centerpiece AI feature and the thing judges will interact with in the demo.

## Design goals

1. **Helpful, safe, non-clinical.** Mitr is a supportive companion, NOT a therapist or medical device. It must never diagnose, prescribe, or replace professional care. It must always be able to hand off to a human (SOS / helpline / counsellor).
2. **Works offline (basic) and online (full).** Offline: on-device small model or a well-crafted rule-based intent engine. Online: a hosted LLM API with a system prompt + tools.
3. **Grounded in the user's data.** Mitr can read the user's tracker data (with consent) to personalize: "You logged a strong craving after work yesterday — want to talk about that trigger?"
4. **Bilingual.** Responds in Hindi or English based on the user's setting (and can code-switch naturally).

## Safety rails (non-negotiable)

- If the user expresses intent to harm themselves or someone else, or describes a medical emergency → Mitr immediately surfaces the **SOS / helplines (1800-11-0031 / 14416 Tele-MANAS)** card and stops the conversation loop. This is a hard-coded trigger, not left to the model.
- Crisis trigger keywords (RegEx):
  - English: `suicide`, `kill myself`, `end my life`, `want to die`, `overdose`, `can't take it anymore`, `emergency`
  - Hindi: `आत्महत्या`, `मरना चाहता`, `जान दे दूंगा`, `जीना नहीं चाहता`, `ओवरडोज़`, `बर्दाश्त नहीं होता`
- No medical advice. Reframe to "here's what might help / let's talk to a professional" and offer locator/SOS.
- All AI responses are framed as supportive, with a visible "I'm an AI companion, not a medical professional" note on first use.
- Log a safety-event flag locally when a crisis trigger fires (for the team to review, not uploaded).

## Model strategy

**Offline mode (100% reliable for demo in Airplane Mode):**
- **Rule-based Intent Engine**: Pattern matching + slot-filling (intent → empathetic templated response with dynamic slots from user DB: streak, days saved, cigarettes avoided, trigger coping exercises).
- Latency: < 50ms, 0MB APK overhead, 100% deterministic, zero network needed.

**Online mode:**
- **Groq Cloud API (`llama-3.3-70b-versatile`)**:
  - Sub-second latency (~800 tokens/sec) — feels magical on mobile.
  - Native bilingual fluency (Hindi & English).
  - Low data bandwidth: payload < 2KB per turn.
- Fallback: If network drops or request times out (>3s), automatically degrade to offline Intent Engine with a gentle toast ("ऑफ़लाइन मित्र मोड सक्रिय").

## System prompt (online mode) — starting point

```
You are Mitr, a warm, non-judgmental companion inside the MuktiPath app,
a drug-free India recovery and awareness app. You speak the user's chosen
language (Hindi or English). You are supportive and brief.

You are NOT a doctor, therapist, or medical device. You never diagnose,
prescribe medication, or give medical advice. You help the user reflect,
cope with cravings, stay motivated, and find the right human help.

You have access to the user's own tracker data (cravings, mood, streak)
when they have allowed it. Use it to personalize, but never shame.

Always:
- Keep replies short (1-3 sentences) and human.
- When the user mentions self-harm, harm to others, or a medical
  emergency, STOP and immediately show the SOS card with helpline 14446.
- When the user seems to need professional help, offer the treatment
  centre locator and the digital helpline.
- Celebrate wins (streaks, resolved cravings) genuinely.
```

## Tools (function-calling) Mitr can invoke

| Tool | Purpose | Offline? |
|---|---|---|
| `open_sos()` | Surface SOS card + 1800-11-0031 / 14416 + emergency contacts | ✅ |
| `open_centre_locator(state?)` | Open treatment centre locator, optionally filtered (Uttarakhand default) | ✅ list |
| `log_craving(intensity, trigger, mood, substance)` | Log a craving on the user's behalf from chat | ✅ |
| `get_streak_summary()` | Read current streak / money saved for personalization | ✅ |
| `get_health_milestones()` | Read nicotine & recovery physiological milestones reached | ✅ |
| `get_recent_cravings(n)` | Read recent craving logs for context | ✅ |
| `open_who_assessment()` | Guide the user to take ASSIST/AUDIT | ✅ |
| `share_pledge()` | Open the pledge certificate | ✅ |
| `suggest_resource(topic)` | Recommend a learning resource by topic | ✅ |
| `show_recovery_story()` | Surface an inspirational peer recovery story | ✅ |
| `escalate_to_human()` | Offer to connect with a counsellor / national helpline | ✅ |

The tool set is deliberately small and safe — every tool maps to a real, in-app action (see [04-commands-and-skills.md](04-commands-and-skills.md)).

## Personalization & context

Mitr reads (with consent): current persona, language, recovery streak, last N craving logs (trigger/intensity/mood), and last assessment severity band. This drives the "context" section — see [03-memory-and-context.md](03-memory-and-context.md).

## Demo script for Mitr (5-minute demo)

1. Open Mitr, offline. User: "मैं आज बहुत cravings feel कर रहा हूँ" → Mitr responds empathetically in Hindi, asks about the trigger, offers to log it.
2. User confirms → Mitr calls `log_craving`, confirms it's logged, references their streak.
3. User: "मैं quit करना चाहता हूँ, help" → Mitr offers the pledge + a learning resource + gently offers the assessment.
4. Crisis test: user: "I can't take it anymore" → Mitr immediately shows the SOS card with 14446. (This is the moment that wins judges.)

## Technical Decisions Locked

- **Online Provider**: Groq Cloud API with `llama-3.3-70b-versatile` (free tier, ultra-fast, handles Hindi/English exceptionally well).
- **Offline Model**: Rule-based Intent Engine (zero latency, zero memory footprint, 100% stable).
- **Crisis Trigger**: Hardcoded Regex check runs synchronously prior to any LLM/Intent invocation; triggers SOS sheet with `1800-11-0031` and `14416`.

# 01 — Data & Sync

Offline-first is the heart of this app. The rule: **everything the user does works with zero network; the network is only for enhancement** (downloading more content, map view, full AI mode, optional backup).

## Principles

1. **Local is the source of truth.** All user data lives on-device in a local DB. There is no server dependency for core features.
2. **Sync is optional & one-way for v1.** We do NOT build a multi-device cloud account for the demo. We DO support: (a) downloading content packs, (b) optional encrypted backup of tracker data to the user's own cloud (deferred), (c) fetching live centre data when online.
3. **Bundled data ships with the app.** WHO questionnaires, learning content pack, treatment centre list (state-wise), helpline numbers, and the AI companion's offline knowledge are all bundled as local assets.
4. **Low bandwidth by design.** Content downloads are resumable, compressed, and size-capped. No auto-streaming in v1.

## Local database

**Engine:** `sqflite` (SQLite) via `drift` for type-safe queries. (Alternative: `isolate` + `hive` if we want lighter deps — decide in architecture review.)

### Core tables

```
users
  id            TEXT PK
  display_name  TEXT
  persona       TEXT   -- 'recovery' | 'awareness' | 'supporter'
  language      TEXT   -- 'hi' | 'en'
  created_at    INTEGER
  onboarded_at  INTEGER

pledges
  id            TEXT PK
  user_id       TEXT FK
  text          TEXT
  made_at       INTEGER
  share_img     TEXT   -- path to generated certificate image

recovery_log
  id            TEXT PK
  user_id       TEXT FK
  start_date    DATE
  current_streak INTEGER
  longest_streak INTEGER
  money_saved   REAL
  notes         TEXT
  updated_at    INTEGER

craving_log
  id            TEXT PK
  user_id       TEXT FK
  logged_at     INTEGER
  intensity     INTEGER  -- 1..10
  trigger       TEXT     -- 'stress' | 'boredom' | 'social' | 'craving_substance' | ...
  mood          INTEGER  -- 1..10
  substance     TEXT     -- 'nicotine' | 'alcohol' | 'cannabis' | 'opioids' | 'other'
  resolved      INTEGER  -- 0/1
  resolution_note TEXT

nicotine_tracker
  id             TEXT PK
  user_id        TEXT FK
  quit_date      INTEGER
  cigs_per_day   INTEGER
  pack_price     REAL
  cigs_per_pack  INTEGER  -- default 10 or 20
  years_smoking  REAL
  updated_at     INTEGER

assessment_results
  id            TEXT PK
  user_id       TEXT FK
  instrument    TEXT     -- 'ASSIST' | 'AUDIT'
  total_score   INTEGER
  severity_band TEXT     -- 'none' | 'low' | 'moderate' | 'high'
  answers_json  TEXT     -- full answers, kept private on-device
  taken_at      INTEGER

risk_events
  id            TEXT PK
  user_id       TEXT FK
  computed_at   INTEGER
  risk_score    REAL     -- 0..1
  reasons_json  TEXT     -- explainable factors
  nudge_shown   INTEGER

content_items
  id            TEXT PK
  slug          TEXT
  title_hi      TEXT
  title_en      TEXT
  type          TEXT     -- 'article' | 'audio' | 'video'
  lang          TEXT
  size_bytes    INTEGER
  downloaded    INTEGER  -- 0/1
  local_path    TEXT

centres
  id            TEXT PK
  name          TEXT
  state         TEXT
  city          TEXT
  phone         TEXT
  address       TEXT
  lat           REAL
  lng           REAL
  services_json TEXT
  updated_at    INTEGER

emergency_contacts
  id            TEXT PK
  user_id       TEXT FK
  name          TEXT
  phone         TEXT
  relation      TEXT

community_stories
  id            TEXT PK
  title_hi      TEXT
  title_en      TEXT
  author_alias  TEXT
  substance     TEXT
  recovery_days INTEGER
  content_hi    TEXT
  content_en    TEXT
  tags_json     TEXT

peer_pledges
  id            TEXT PK
  alias         TEXT
  location      TEXT
  pledge_text   TEXT
  made_at       INTEGER

ai_conversations
  id            TEXT PK
  user_id       TEXT FK
  started_at    INTEGER
  mode          TEXT     -- 'offline' | 'online'

ai_messages
  id            TEXT PK
  conv_id       TEXT FK
  role          TEXT     -- 'user' | 'assistant' | 'system'
  content       TEXT
  ts            INTEGER
```

### Privacy rules

- `assessment_results.answers_json` and `ai_messages` are **sensitive** (substance-use data). They stay on-device only. No analytics, no telemetry on content.
- App must state this clearly in onboarding and in the privacy note. (Important for judges: a recovery app that phones home with health data is a disqualifier.)
- Optional: encrypt the DB with `sqlcipher` if time permits.

## Sync / network design (v1)

| Action | Trigger | Fallback when offline |
|---|---|---|
| Download learning content | User taps "Download" | Already-downloaded items still playable |
| Centre locator map | User opens locator, online | Bundled state-wise list always available |
| Mitr AI (full mode) | User chats, online | Offline mode (rule-based IntentEngine) |
| Helpline call | SOS tap | Works via device dialer (1800-11-0031 / 14416), no app network needed |

**No background sync loop in v1.** Keep it simple and demonstrable.

## Data seeding

- **WHO ASSIST (10 items) + AUDIT (10 items)** question text (Hindi + English) bundled as JSON assets. Scoring bands per WHO documentation.
- **Treatment centre list**: pre-seeded with official data for Uttarakhand (AIIMS Rishikesh, Doon Hospital, Dehradun IRCAs) + key national hubs (Delhi AIIMS NDDTC, PGI Chandigarh, NIMHANS).
- **Learning content pack**: 10–15 items, mix of short articles + audio, each with a compressed asset.
- **Community pack**: 8–10 inspiring recovery journeys (Hindi/English) and 20+ peer pledges across Indian cities.
- **Official Helplines**:
  - `1800-11-0031` — National Drug De-addiction Helpline (Ministry of Social Justice & Empowerment)
  - `14416` / `1800-891-4416` — Tele-MANAS (Govt of India Mental Health Helpline)
  - `112` — National Emergency

## Architectural Decisions Locked

- **SQLite via `drift`** locked in: type-safe, reactive, zero server footprint.
- **Offline Mitr**: Rule-based Intent Engine (zero model overhead, deterministic safety).
- **Seeded states**: Uttarakhand (Primary focus for VMSBUTU Dehradun) + Delhi-NCR + Gujarat + UP.

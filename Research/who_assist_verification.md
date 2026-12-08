# WHO ASSIST — verification checklist

**Status: DRAFT for demo.** `assets/data/who_assist.json` ships an 8-item
demo subset (alcohol + a general substance prompt). It is **not** the full
official instrument.

## What's verified vs. what's not

- ✅ **Scoring bands** — 0–4 / 5–19 / 20–39 / 40+ are the published WHO
  ASSIST (2002) risk bands. Source: WHO ASSIST manual scoring section.
- ⚠️ **Question text** — the 8 items are drafted summaries, not the official
  wording. Before the institute round, the team must swap in the full 26-item
  official ASSIST (and/or the 10-item AUDIT from `02-agent-and-tools.md`) in
  both `hi` and `en`, with proper citations.
- ⚠️ **Hindi translation** — needs native review. Not certified.

## TODO before 15 Dec submission
1. Confirm official ASSIST/AUDIT item wording + point scale (WHO scoring).
2. Get a Hindi review of all items from a Hindi-speaking team member.
3. Add a clear "this is a self-screen, not a diagnosis; talk to a
   professional / use the centre locator / call SOS" disclaimer on the
   result screen (already drafted in code).
4. Cite sources here with URLs.

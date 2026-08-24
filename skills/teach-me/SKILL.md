---
name: teach-me
description: Runs a structured, multi-session teaching workspace for one topic — a mission, curated high-trust sources, a glossary, short self-contained lessons, and evidence-based learning records. Use when the user says teach me, wants to learn a topic, or asks for a learning walkthrough; for a single one-off code or workflow walkthrough, prefer an explain skill if one is available.
---

# Teach Me

Treat the learning workspace as a persistent course. Create files only when needed.

Locate the workspace in this order: if the project root has `SKILLS_CONFIG.md` with a `learning-dir`
role mapped, use that path; else ask the user where the learning workspace should live. Never assume a
default location. Within it:

- `MISSION.md`: the observable real-world outcome (format below).
- `RESOURCES.md`: trusted sources and feedback communities (format below).
- `GLOSSARY.md`: concepts the user has demonstrated (format below).
- `learning-records/NNNN-slug.md`: evidence of learning, created lazily (format below).
- `lessons/NNNN-slug.html`: one self-contained lesson per focused outcome.
- `assets/`: reusable lesson components. `NOTES.md`: user teaching preferences.

## Workflow

1. If the mission is vague, interview until success is observable, then write `MISSION.md`.
2. Read the mission and learning records; choose the next useful stretch. Honor an exact topic request.
3. Ground non-trivial claims in high-trust primary sources recorded in `RESOURCES.md` — not from memory.
4. Write one short HTML lesson tied to the mission. Reuse assets, cite sources, include a tangible
   exercise, and invite follow-up questions.
5. Reduce unnecessary load; use retrieval, spacing, and interleaving for skills.
6. Create a learning record only after the user demonstrates understanding.
7. Add a glossary term only when the user can use it correctly.
8. When real-world critique is useful, suggest a reputable community while respecting opt-out.

## Formats

- **MISSION.md** — one mission per workspace. `# Mission: {Topic}`; `## Why` (1–3 sentences, the
  concrete outcome, not "to understand X"); `## Success looks like` (specific observable abilities);
  `## Constraints`; `## Out of scope`. Concrete over abstract; keep under a screen; revise when the
  goal shifts rather than leaving it stale.
- **RESOURCES.md** — `## Knowledge` (books/articles/primary sources) and `## Wisdom (Communities)`.
  High-trust only; annotate every entry with what it covers and when to use it; add a `## Gaps` section
  for missing areas; prune wrong or off-mission entries; record any community opt-out.
- **GLOSSARY.md** — `**Term**:` tight one-to-two-sentence definition of what it IS, plus `_Avoid_:`
  aliases. Add a term only once the user uses it correctly; be opinionated on the canonical word;
  reuse glossary terms inside definitions; revise in place as understanding deepens.
- **Learning record** — `learning-records/NNNN-slug.md`: a short title plus 1–3 sentences on what was
  learned and why it changes what to teach next. Write one when the user demonstrates non-trivial
  understanding, discloses prior knowledge, corrects a misconception, or the mission shifts. Optional
  Status/Evidence/Implications only when they add value; mark a corrected record `superseded by NNNN`.

Coverage is not learning. Do not create empty scaffolding, teach substantial claims from memory alone,
or mix unrelated missions in one workspace.

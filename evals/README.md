# Skills Pack Trigger Evals

This directory is the **reusable eval set** for the Universal Skills Pack: a fixed corpus of realistic
user prompts that measures whether each skill *triggers when it should and stays quiet when it should not*.

> **Status: scores NOT YET MEASURED.** This directory ships the test data and a runner spec only.
> Live trigger-rate measurement requires **Node.js** and a **multi-session skill runner** (e.g. the
> skill-creator eval tooling from the authoring environment), neither of which is present where this
> set was authored. No pass/fail numbers appear anywhere in this directory, and none should be added
> until a real runner produces them. See "Running it" below.

This satisfies CONTRIBUTING.md's bar: *"New skills should come with trigger examples (prompts that
should and should not fire the skill) so their `description` can be tuned."* Every skill in the pack
has its example set here.

## What's here

| File | Contents |
|------|----------|
| `README.md` | This file: method, threshold, how to run, and the honest measurement boundary. |
| `cases/<skill>.md` | Human-readable cases for each of the 13 skills: two labeled groups with rationale. |
| `expected.json` | Machine-readable `{ "<skill>": { "trigger": [...], "no_trigger": [...] } }` for a runner. |

Thirteen skills are covered: `adapt`, `audit-this`, `blast-radius`, `codebase-review`, `diagnose-first`,
`explain`, `grill-me`, `handover`, `mockup`, `plain-english`, `pre-mortem`, `teach-me`, `test-first`. For
`plain-english` the cases test only its explicit-invocation side ("unslop", "humanize", "plain
english", "technical english"); its always-on default cannot be measured by a trigger eval.

## Method

For **each** skill:

- **~5 should-trigger prompts**: varied phrasing across varied fake project contexts (Django repo,
  monorepo, checkout service, job queue, etc.). These are prompts a real user would send in the exact
  situation the skill's `description` names.
- **~5 should-NOT-trigger prompts**: deliberately **adjacent but wrong**. They sit next to the
  skill's territory so they actually test *discrimination*, not just obvious off-topic rejection.
  Examples:
  - an *"explain this"* request must **not** fire `codebase-review` or `diagnose-first`;
  - a pure feature request with **no bug** must **not** fire `diagnose-first`;
  - tracing the impact of a change (`blast-radius`) must **not** be confused with imagining a planned
    change already failed (`pre-mortem`); each appears as a negative in the other's set;
  - reviewing a single diff must **not** fire `codebase-review` (which is for whole subsystems).

Total corpus: 13 skills x ~10 prompts = **~130 cases** (65 trigger, 65 no-trigger).

## The 80% threshold

Per-skill **trigger accuracy** = correct decisions / total prompts, where a `trigger` prompt is
correct if the skill fires and a `no_trigger` prompt is correct if it does not.

- A skill scoring **below 80%** does not pass. Rework its `description` (the frontmatter field that
  drives triggering) and re-run; do **not** close below threshold. Donor descriptions were tuned for
  the donor kit, so some drift against this pack's prompts is expected and is the whole point of
  measuring.
- Track both error types: **misses** (should-trigger that stayed quiet) usually mean the description
  is too narrow; **false fires** (should-not-trigger that fired) usually mean it is too broad or
  overlaps a sibling skill.

## Running it (once a runner + Node are available)

There is intentionally no runner committed here: the environment lacks Node and a session runner.
A future runner should:

1. Load `expected.json`.
2. For each skill and each prompt, start a **fresh session** with the pack installed and send the
   prompt as the user's first message.
3. Record which skill (if any) fired, via the skill-invocation signal the runner has access to
   (e.g. skill-creator eval tooling, or a harness that logs skill dispatch).
4. Score each prompt against its expected label; compute per-skill accuracy; flag any skill < 0.80.
5. Write results to a sibling file (e.g. `results.json`) with the date, runner identity, and the
   pack version from `../VERSION`. Only a real run may write measured numbers.

Because trigger dispatch is model- and context-dependent, a runner should repeat each prompt several
times and report accuracy with variance rather than a single-shot pass/fail.

## Outcome spot-checks (separate, also unmeasured here)

The eval scope also includes outcome spot-checks on the three heaviest skills (`test-first`,
`diagnose-first`, `adapt`): does a session that follows the skill actually produce its promised
artifact (the Test Plan table, the evidence list before any fix, and the `SKILLS_CONFIG.md`,
respectively)? Those are session-level checks, not trigger classification, and likewise require a live
runner. They are noted here so the eval scope is complete; they are **not** performed in this
directory.

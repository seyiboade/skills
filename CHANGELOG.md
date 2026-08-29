# Changelog

All notable changes to this skills pack are documented here. Format follows
[Keep a Changelog](https://keepachangelog.com/); versioning is [SemVer](https://semver.org/).

## [0.2.0] - 2026-08-29

### Added
- **`mockup`**: new skill (pack is now thirteen skills). Makes throwaway mockups of two or more
  options so you can decide when stuck, especially on UI: a text/ASCII sketch shown inline, a visual
  HTML page, or a small runnable spike to feel out behavior. Presents the options through
  AskUserQuestion and keeps every artifact in a scratch directory, never in product code. Ships with
  trigger evals (`evals/cases/mockup.md` and an `expected.json` entry). Inspired by
  throwaway-prototype skills (Matt Pocock's `prototype`); wording original to this pack.
- **`plain-english`**: new skill. A default writing standard, not a mode:
  it governs how all prose is written (every reply, doc, README, comment, and commit message) and
  applies the same standard on request ("unslop", "humanize"). Leads with the point, translates jargon
  before use, avoids AI-slop tells (significance inflation, AI vocabulary, inflated copulas like
  "serves as", negative parallelisms, em dashes, rule-of-three overuse, chatbot filler), then adds
  voice, while preserving meaning, quotes, code, citations, domain terms, and honest hedges. Em dashes
  are banned outright: use a period, comma, colon, or parentheses. Modeled on poteto/noodle's `unslop`
  (scan → rewrite → add soul → self-audit) with our own do-no-harm carve-outs; also informed by
  theclaymethod/unslop, jalaalrd/anti-ai-slop-writing, and Matt Pocock's `wait-what`. Wording original
  to this pack. Adds a **"Keep technical writing exact"** section that borrows the compatible parts of
  Simplified Technical English (ASD-STE100): one term per concept, one ordered instruction per step,
  no telegraphic phrasing, no long noun stacks, simple tenses and positive form, for docs, READMEs,
  comments, error messages, and procedures, while deliberately rejecting the standard's fixed word
  list and uniform clipped sentences (they would erase voice).
- **`ENGINEERING_STANDARDS.md`**: a portable, project-agnostic standard shipped at the pack root:
  principles (deep modules, define errors out of existence, reuse before reinvention, YAGNI,
  consistency) plus checkable practices (types at the boundary, make illegal states unrepresentable,
  test behavior through public interfaces, wait on conditions not the clock, keep the gate fast).
  Distilled from widely held software-design principles (Ousterhout, Pocock, Beck, Evans); wording
  original to this pack. Linked from the README.
- **`adapt`**: new opt-in step to wire the project's governing file (`CLAUDE.md` / `AGENTS.md`) so
  the skills actually get used: detect which file(s) exist, recommend (not impose) the single-source
  `CLAUDE.md → @AGENTS.md` layout, offer to create one when absent (deferring codebase-derived drafts
  to the built-in `/init`), or insert and refresh a bounded `<!-- SKILLS:START -->`/`<!-- SKILLS:END -->`
  block in an existing file. Never touches content outside the markers. The managed block carries
  two standing rules. First, a fixed plain-english directive that NAMES the banned tells, em dashes
  first: the always-loaded governing file is what makes `plain-english` permanent (a skill body loads
  only on trigger), and a summary line does not change writing habits, only named bans do. Second, an
  **Engineering standards** line that links the project's own standard if one exists, else a short
  starter `adapt` scaffolds inline from `ENGINEERING_STANDARDS.md` (only skill folders travel with
  `npx skills add`, so the starter ships inside the skill). Also adds a **`glossary`** role, a shared
  domain-term glossary that is the source of truth for one-term-per-concept, which `adapt` can
  scaffold from an inline starter and map in `SKILLS_CONFIG.md`, and which `plain-english` reads
  when choosing terms.
- **Trigger evals for `plain-english`**: `evals/cases/plain-english.md` plus an `expected.json`
  entry (corpus now 13 skills, ~130 cases). The cases test the explicit-invocation side ("unslop",
  "humanize"); the always-on default cannot be measured by a trigger eval.
- **Validator gate 6, no em dashes**: `scripts/validate.sh` now fails on any em dash in the pack's
  shipped markdown (skill bodies, root docs, evals). The pack's own prose was rewritten to comply,
  so the pack dogfoods the `plain-english` rule and CI keeps it that way. Gate 2 also got stronger:
  it now scans the root docs as well as `skills/` and matches donor vocabulary, not just donor paths.

### Changed
- **`audit-this`**: step 4 no longer forces a single change. It names the highest-impact fix and,
  when more than one issue is critical, names each, so several real problems are not collapsed into
  one to fit the format (the full ranked list stays in step 2). The frontmatter description was
  updated to match ("highest-impact improvement").
- **`codebase-review`**: steps 2-3 reworked. Instead of the agent capping itself at four concerns,
  it settles scope with the user first (which review areas apply, and how many reviewer agents to
  fan out), driven through the `grill-me` skill when available and a direct ask otherwise, then
  covers exactly the chosen areas and fans out reviewer agents across them.

Adopted from an internal review of the donor project these skills were ported from:
- **`handover`**: writes the next-session prompt to a file and outputs only its path when it runs
  past a line or two, so a wall of starting state no longer rides in context and is re-read every
  turn. Also reuses a GREEN gate already run this session when the tree has not materially changed,
  instead of reflexively re-running.
- **`grill-me`**: restored the verbatim per-section "Anything else about {section}…?" rider and an
  explicit "don't under-ask" warning (extra questions are cheap; a wrong design's rework is not).
- **`pre-mortem`**: added anti-laziness guardrails: no filler/impossible failure modes, and if you
  cannot find three plausible failures, read the code and plan longer rather than settling.

### Fixed
- **README**: corrected the Codex global skills directory `~/.codex/skills/` → `~/.agents/skills/`
  (matching the v0.1.1 `adapt` fix and verified Codex docs), and dropped the non-existent
  `/reload-skills` hint in favor of starting a new session.

## [0.1.1] - 2026-08-25

Quality pass over the skill bodies (two independent fresh-eyes reviews). Wording and
correctness fixes only; no skill's purpose or trigger changed.

### Fixed
- **`adapt`**: corrected the Codex skills directory from the non-existent `~/.codex/skills/`
  to the real discovery paths (`.agents/skills/` project-level, `~/.agents/skills/` user-level),
  per OpenAI's Codex docs; `$skill-name` invocation confirmed correct.
- **`adapt`**: the fresh-session discovery hint no longer tells Claude Code users to run
  `/reload-skills` (not a real command); it now says to start a new session so skills are
  rediscovered.
- **`blast-radius`**: no longer instructs updating the architecture doc while the change is still
  pending (the skill runs *before* the change lands); it now says to note the doc will need
  updating once the change lands.

### Changed
- **`adapt`**: `<pack VERSION>` in the config format now names its source (the pack-root `VERSION`
  file; omit if absent); detect step reworded to "clients' skill directories".
- **`explain`**: the unverified-boundary step no longer forces exactly one (at least one, or
  explicitly say none).
- **`test-first`**: defined "real disposable case" inline (a one-off manual real-runtime check,
  not a retained test).
- **`blast-radius`, `pre-mortem`**: defined "Expected" locally and guarded the `test-first`
  table/matrix cross-references so each skill reads standalone; aligned "installed" → "available".
- **`handover`**: defined "required gate" inline for projects that don't designate one.

## [0.1.0] - 2026-08-24

First public release.

### Added
- **10 engineering-discipline skills**, ported to be project-agnostic (no hard-coded doc paths,
  standalone, evidence-first method intact): `diagnose-first`, `test-first`, `blast-radius`,
  `pre-mortem`, `audit-this`, `codebase-review`, `grill-me`, `explain`, `handover`, `teach-me`.
- **`adapt` skill**: maps a project's own docs into a root `SKILLS_CONFIG.md` the other skills
  read; offers but never forces new structure; preserves user edits on re-run.
- Install paths for `npx skills` and manual copy (Claude Code + Codex); README, CONTRIBUTING.
- CI validation (`scripts/validate.sh` + GitHub Actions workflow) enforcing the porting standard.
- MIT license.

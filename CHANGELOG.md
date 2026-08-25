# Changelog

All notable changes to this skills pack are documented here. Format follows
[Keep a Changelog](https://keepachangelog.com/); versioning is [SemVer](https://semver.org/).

## [Unreleased]

## [0.1.1] — 2026-08-25

Quality pass over the skill bodies (two independent fresh-eyes reviews). Wording and
correctness fixes only; no skill's purpose or trigger changed.

### Fixed
- **`adapt`** — corrected the Codex skills directory from the non-existent `~/.codex/skills/`
  to the real discovery paths (`.agents/skills/` project-level, `~/.agents/skills/` user-level),
  per OpenAI's Codex docs; `$skill-name` invocation confirmed correct.
- **`adapt`** — the fresh-session discovery hint no longer tells Claude Code users to run
  `/reload-skills` (not a real command); it now says to start a new session so skills are
  rediscovered.
- **`blast-radius`** — no longer instructs updating the architecture doc while the change is still
  pending (the skill runs *before* the change lands); it now says to note the doc will need
  updating once the change lands.

### Changed
- **`adapt`** — `<pack VERSION>` in the config format now names its source (the pack-root `VERSION`
  file; omit if absent); detect step reworded to "clients' skill directories".
- **`explain`** — the unverified-boundary step no longer forces exactly one (at least one, or
  explicitly say none).
- **`test-first`** — defined "real disposable case" inline (a one-off manual real-runtime check,
  not a retained test).
- **`blast-radius`, `pre-mortem`** — defined "Expected" locally and guarded the `test-first`
  table/matrix cross-references so each skill reads standalone; aligned "installed" → "available".
- **`handover`** — defined "required gate" inline for projects that don't designate one.

## [0.1.0] — 2026-08-24

First public release.

### Added
- **10 engineering-discipline skills**, ported to be project-agnostic (no hard-coded doc paths,
  standalone, evidence-first method intact): `diagnose-first`, `test-first`, `blast-radius`,
  `pre-mortem`, `audit-this`, `codebase-review`, `grill-me`, `explain`, `handover`, `teach-me`.
- **`adapt` skill** — maps a project's own docs into a root `SKILLS_CONFIG.md` the other skills
  read; offers but never forces new structure; preserves user edits on re-run.
- Install paths for `npx skills` and manual copy (Claude Code + Codex); README, CONTRIBUTING.
- CI validation (`scripts/validate.sh` + GitHub Actions workflow) enforcing the porting standard.
- MIT license.

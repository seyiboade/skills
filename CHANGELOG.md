# Changelog

All notable changes to this skills pack are documented here. Format follows
[Keep a Changelog](https://keepachangelog.com/); versioning is [SemVer](https://semver.org/).

## [Unreleased]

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

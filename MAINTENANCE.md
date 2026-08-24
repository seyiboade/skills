# Maintenance

## Release cadence

These skills describe how AI coding agents should work, so they can drift when the agents
themselves change. To keep them current:

- **Monthly platform-tracking review.** Once a month, skim the release notes for the target agents
  — Claude Code and OpenAI Codex — for anything that affects skill discovery, the `SKILL.md`
  format, trigger phrasing, or the install paths documented in the README. Open an issue for each
  change that needs a skill or doc update.
- **Patch/minor releases** follow [SemVer](https://semver.org/): a wording or trigger fix is a
  patch; a new skill or a changed install contract is a minor; a breaking change to the skill
  format or removal of a skill is a major. Update `VERSION` and `CHANGELOG.md` in the same change.
- **CI is the bar.** Every change must keep `bash scripts/validate.sh` at exit 0 (all five gates).
  See [CONTRIBUTING.md](CONTRIBUTING.md) for the porting standard P1–P7 that new skills must meet.

## Reporting issues

Open a GitHub issue with the skill name, the agent and version you ran it under, and what you
expected versus what happened. Security-sensitive reports: note that skills run with the agent's
full permissions — read a skill's `SKILL.md` before installing it.

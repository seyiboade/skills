---
name: adapt
description: Wire this skills pack to a specific project by mapping the project's own docs (code map, hazards, current-state, diagnostics, reviews/sessions/learning locations) into a root SKILLS_CONFIG.md the other skills read, offering but never forcing new structure, and preserving user edits on re-run. Use after installing the pack, or when the user says adapt these skills to my project, configure the skills, or set up the skills.
---

# Adapt

Configure the installed skills for THIS project. The other skills degrade gracefully without any
config; this skill makes them precise by pointing them at the user's existing docs. Never rename,
move, or overwrite the user's files, and never create files or directories the user did not accept.

## Roles the skills read

Only these roles are consumed by the pack. Map a role only if a real doc fills it; leave the rest
unmapped (skills fall back to discovery, then to code alone).

- `code-map` — architecture/overview map (read by blast-radius, codebase-review)
- `hazards` — known gotchas / failure-mode catalogue (blast-radius, pre-mortem)
- `current-state` — current status / state-of-the-project doc (codebase-review, handover)
- `diagnostics` — debugging playbook / known-issues (diagnose-first)
- `reviews-dir` — directory where retained review reports belong (codebase-review)
- `sessions-dir` — directory for dated handover/session notes (handover)
- `learning-dir` — directory for the teach-me learning workspace (teach-me)

## Workflow

1. **Detect.** Report which clients' skill directories exist — Claude Code (`.claude/skills/` in a
   project, `~/.claude/skills/` for the user) and Codex (`.agents/skills/` in a project,
   `~/.agents/skills/` for the user) — and which pack skills are present. State what you found; do
   not assume.
2. **Classify the project.** Infer fresh vs existing from repo contents and confirm with the user.
   A fresh/empty project needs no mapping — skip to step 6 and offer scaffolding only if asked.
3. **Propose a mapping.** For each role, search the project for a real candidate (e.g. a
   `docs/architecture*`, `README` architecture section, `GOTCHAS`/`KNOWN_ISSUES`, `STATUS.md`,
   `CHANGELOG`, a reviews or notes directory). Present the proposed role→path mapping as a table
   and let the user confirm or correct each line. Never move or rename their files.
4. **Write `SKILLS_CONFIG.md`** at the project root, listing only confirmed roles, plus the pack
   version and per-skill checksums (see Format). Confirm before overwriting an existing config.
5. **Offer scaffolding** only for roles the user wants and lacks. Create nothing on decline. If
   accepted, create the single named file/dir the user approved — never a wider tree unasked.
6. **Validate.** Confirm every mapped path exists and each installed `SKILL.md` parses
   (frontmatter `name` + `description`). Print a one-line fresh-session discovery hint per detected
   client (Claude: start a new session so skills are rediscovered, then invoke by name or trigger;
   Codex: `$<skill>`).
7. **Re-run / update.** On a later run, recompute checksums: report any skill whose file differs
   from the recorded checksum as user-modified and never overwrite it — surface the diff and let
   the user decide. Refresh the version line only after the user accepts.

## `SKILLS_CONFIG.md` format

```markdown
# Skills Config
- code-map: docs/architecture/overview.md
- hazards: docs/gotchas.md
- current-state: STATUS.md
# unmapped roles are simply omitted
version: <the VERSION file at the pack root at configure time; omit this line if absent>
checksums:
- diagnose-first: <sha256 of its SKILL.md>
```

A missing file, missing role, or absent config always means fall through to discovery, then to
code alone. No skill may fail because this file or a role is absent.

Do not invent roles no skill reads, map a role to a doc that does not fill it, rename or relocate
the user's files, or create scaffolding the user did not explicitly accept.

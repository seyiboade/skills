---
name: adapt
description: Wire this skills pack to a project by mapping the project's own docs (code map, hazards, current-state, diagnostics, reviews/sessions/learning dirs) into a root SKILLS_CONFIG.md the other skills read, and optionally wiring its CLAUDE.md/AGENTS.md to use the skills, the engineering standards, and the always-on plain-english writing default; never forcing structure, preserving user edits on re-run. Use after install, or when the user says adapt these skills to my project or wire my CLAUDE.md.
---

# Adapt

Configure the installed skills for THIS project. The other skills degrade gracefully without any
config; this skill makes them precise by pointing them at the user's existing docs. Never rename,
move, or overwrite the user's files, and never create files or directories the user did not accept.

## Roles the skills read

Only these roles are consumed by the pack. Map a role only if a real doc fills it; leave the rest
unmapped (skills fall back to discovery, then to code alone).

- `code-map`: architecture/overview map (read by blast-radius, codebase-review)
- `hazards`: known gotchas / failure-mode catalogue (blast-radius, pre-mortem)
- `current-state`: current status / state-of-the-project doc (codebase-review, handover)
- `diagnostics`: debugging playbook / known-issues (diagnose-first)
- `glossary`: shared domain-term glossary, the source of truth for one-term-per-concept
  (plain-english)
- `reviews-dir`: directory where retained review reports belong (codebase-review)
- `sessions-dir`: directory for dated handover/session notes (handover)
- `learning-dir`: directory for the teach-me learning workspace (teach-me)

## Workflow

1. **Detect.** Report which clients' skill directories exist (Claude Code: `.claude/skills/` in a
   project, `~/.claude/skills/` for the user; Codex: `.agents/skills/` in a project,
   `~/.agents/skills/` for the user) and which pack skills are present. State what you found; do
   not assume.
2. **Classify the project.** Infer fresh vs existing from repo contents and confirm with the user.
   A fresh/empty project needs no mapping; skip to step 6 and offer scaffolding only if asked.
3. **Propose a mapping.** For each role, search the project for a real candidate (e.g. a
   `docs/architecture*`, `README` architecture section, `GOTCHAS`/`KNOWN_ISSUES`, `STATUS.md`,
   `CHANGELOG`, a reviews or notes directory). Present the proposed role→path mapping as a table
   and let the user confirm or correct each line. Never move or rename their files.
4. **Write `SKILLS_CONFIG.md`** at the project root, listing only confirmed roles, plus the pack
   version and per-skill checksums (see Format). Confirm before overwriting an existing config.
5. **Offer scaffolding** only for roles the user wants and lacks. Create nothing on decline. If
   accepted, create the single named file/dir the user approved, never a wider tree unasked. Then
   offer to wire the project's governing file so the skills actually get used (see **Governing
   instructions** below); this is opt-in and separate from `SKILLS_CONFIG.md`.
6. **Validate.** Confirm every mapped path exists and each installed `SKILL.md` parses
   (frontmatter `name` + `description`). Print a one-line fresh-session discovery hint per detected
   client (Claude: start a new session so skills are rediscovered, then invoke by name or trigger;
   Codex: `$<skill>`).
7. **Re-run / update.** On a later run, recompute checksums: report any skill whose file differs
   from the recorded checksum as user-modified, surface the diff, and leave the file untouched;
   the user decides what happens to it. Refresh the version line only after the user accepts.

## `SKILLS_CONFIG.md` format

```markdown
# Skills Config
- code-map: docs/architecture/overview.md
- hazards: docs/gotchas.md
- current-state: STATUS.md
- glossary: docs/GLOSSARY.md
# unmapped roles are simply omitted
version: <the VERSION file at the pack root at configure time; omit this line if absent>
checksums:
- diagnose-first: <sha256 of its SKILL.md>
```

A missing file, missing role, or absent config always means fall through to discovery, then to
code alone. No skill may fail because this file or a role is absent.

## Governing instructions (CLAUDE.md / AGENTS.md)

The skills work without this, but a project's governing file is what makes an agent actually reach
for them. Handle it as a distinct, opt-in step: never fold it into `SKILLS_CONFIG.md`, and never
write project facts you have not verified.

1. **Detect.** Report which of `CLAUDE.md` (read by Claude Code) and `AGENTS.md` (read by Codex)
   exist at the project root. If only one exists, name the client currently left uncovered.
2. **Recommend single-source, do not impose.** The portable pattern is real content in `AGENTS.md`
   plus a one-line `CLAUDE.md` containing `@AGENTS.md`, so both clients read the same rules. Offer it.
3. **If neither exists, offer to create; ask first.** For a codebase-derived draft, point the user
   at the built-in `/init` (Claude Code) rather than reproducing it here; adapt only adds the skills
   section. If the user wants a minimal stub now, create ONE file: a one-line mission placeholder for
   them to fill, plus the managed block below. Nothing more.
4. **If it exists, add or refresh only a bounded, marked block.** Insert or update in place the
   single block between `<!-- SKILLS:START -->` and `<!-- SKILLS:END -->`; touch nothing outside the
   markers. Show the diff and confirm before writing. A later re-run updates only this block.

Managed block template (keep it short; a governing file is read every session). Fill the two
bracketed slots from **Engineering standards and the plain-english directive** below; leave the
`plain-english` lines verbatim:

```markdown
<!-- SKILLS:START (managed by the adapt skill; edit anything outside these markers freely) -->
## Skills

This project has the skills pack installed. Use the skills by name or trigger: diagnose-first
on a bug, test-first before non-trivial code, blast-radius before a cross-cutting change, handover to
wrap up. Their project wiring (which of this project's own docs fill each role) is in
`SKILLS_CONFIG.md` at the root.

**Write all prose in plain English, always** (replies, docs, READMEs, comments, commit messages):
lead with the point, translate a term before using it, and cut chatbot filler. Never use em dashes;
use a period, comma, colon, or parentheses. Also banned: inflated copulas ("serves as"), negative
parallelism ("not just X, Y"), significance inflation, rule-of-three padding. Re-read your prose
once before sending (the `plain-english` self-audit).

**Engineering standards:** follow [<name>](<path>).
<!-- SKILLS:END -->
```

Never overwrite content outside the markers, create a governing file the user did not accept, impose
the single-source layout, or insert unverified project facts.

## Engineering standards and the plain-english directive

The block above carries two standing rules. The `plain-english` lines are fixed: always write them
as shown. A skill's body enters context only when it triggers, so the always-loaded governing file
is the only place a writing standard becomes permanent. And the lines must NAME the banned tells
(em dashes first): a summary like "write plainly" does not change an agent's writing habits, only
specific named bans do. The **Engineering standards** line is per-project; resolve it in this order
and never invent standards a project has not agreed to:

1. **Link an existing standard.** Search the project for one it already keeps: a
   `CONTRIBUTING`/`STYLE`/`STANDARDS`/`CONVENTIONS` doc, an architecture-decisions folder, a coding
   guidelines page. If one fits, point the line at it and stop.
2. **Offer a starter when there is none.** Tell the user the pack ships a portable, project-agnostic
   `ENGINEERING_STANDARDS.md` (principles + checkable practices). If they cloned the repo, point the
   line straight at it. Otherwise (the usual case after `npx skills add`, where only skill folders
   are installed) offer to create ONE file in their project from the starter below, then point the
   line at that file. Create nothing on decline; leave the line as a `<!-- todo -->` note instead.
3. **Never impose.** Do not copy another project's domain-specific rules in, and do not assert a
   language or tool the project does not use.

Engineering-standards starter (write verbatim into the one file the user accepts, nothing more):

```markdown
# Engineering Standards

Principles (the why):
- Deep modules over shallow: hide real work behind a small, simple interface.
- Hide information; no leaky abstractions; callers need not know internals or call order.
- Define errors out of existence: prefer an empty result to raising for "nothing to do".
- Reuse before reinvention, but never build a shared abstraction for a single caller.
- YAGNI: build for the cases you have, not the ones you imagine.
- Names reveal intent; comments explain why, not what.
- Complexity is incremental: pay a little now to avoid paying a lot later.
- Match the conventions already in the surrounding code.
- Do not repeat work; cache only when the cost is real and staleness is clear.

Practices (the checkable how):
- Annotate public boundaries; make illegal states unrepresentable; validate input at the
  boundary and trust your own types inside.
- Maximum behavior behind the minimum public interface; colocate a one-use helper.
- Intention-revealing, domain-exact names; no catch-alls (data, info, stuff, tmp2).
- Catch specific exceptions; name magic values; comments say why.
- Test behavior through public interfaces; wait on conditions, never on the clock; grow tests
  one behavior at a time.
- Keep the fast pre-commit gate fast; type-check and lint on real-bug rules.

Make it yours: name your language and tooling, the one gate command that must pass, and your
domain glossary. Write all prose in plain English, always; never use em dashes.
```

Glossary starter (scaffold on request; then map the `glossary` role to it in `SKILLS_CONFIG.md`).
The glossary is the source of truth for one-term-per-concept, which `plain-english` reads from:

```markdown
# Glossary

The canonical word for each load-bearing domain concept. Use these exact terms in code, docs, and
prose, with no synonyms. Add a concept here before you coin a term for it.

| Term | Meaning |
|------|---------|
| <term> | <one-line definition; note any word NOT to use for it> |
```

Do not invent roles no skill reads, map a role to a doc that does not fill it, rename or relocate
the user's files, or create scaffolding the user did not explicitly accept.

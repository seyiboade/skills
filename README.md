# Skills Pack

Eleven light, project-agnostic **engineering-discipline skills** for AI coding agents — Claude
Code, OpenAI Codex, and any agent that reads the open `SKILL.md` format. They add evidence-first
habits (diagnose before fixing, test before editing, trace consequences, hand off with proof) to
whatever project you drop them into. No framework, no lock-in: each skill is a single Markdown file.

## Install

### With `npx skills` (recommended — works for 70+ agents)

```bash
npx skills add seyiboade/skills
```

Pick skills interactively, or name them:

```bash
npx skills add seyiboade/skills --skill diagnose-first --skill test-first
npx skills add seyiboade/skills --skill '*'      # everything
npx skills add seyiboade/skills -g               # install globally (all your projects)
```

Update later with:

```bash
npx skills update
```

In Claude Code, run `/reload-skills` (or start a new session) to pick up freshly installed skills.

### Manual (no Node.js)

Copy the skill folders you want out of `skills/` into your agent's skills directory:

| Agent | Project scope | Global scope |
|---|---|---|
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `.agents/skills/` | `~/.codex/skills/` |

Each skill is a self-contained `skills/<name>/SKILL.md`; copy the whole `<name>/` folder.

> **Security:** skills run with your agent's full permissions. Read a skill's `SKILL.md` before
> installing it.

## Skills

Trigger a skill by name (`$audit-this` in Codex, `/audit-this` or a matching request in Claude
Code) or just describe the situation — each description below lists what makes it fire.

| Skill | What it does | Say / trigger |
|---|---|---|
| **diagnose-first** | Blocks fix proposals until evidence identifies the cause, then fixes the source. | a bug or failed check appears; "diagnose first", "don't guess" |
| **test-first** | Gates non-trivial edits behind an approved falsifiable plan and a RED test. | cross-cutting / multi-file / public-contract changes; "test first" |
| **blast-radius** | Traces a change's upstream, downstream, state, concurrency, data, and release consequences. | cross-cutting changes, shared state, public interfaces; "what could this break" |
| **pre-mortem** | Assumes an approved change already failed and reasons back to 3–5 failure modes. | after planning a non-trivial change; "how could this fail" |
| **audit-this** | Reassesses a proposal without editing it, labeling HIGH/MEDIUM/LOW confidence. | "audit this", "are you sure", "one more pass" |
| **codebase-review** | Audits a whole subsystem for correctness, security, tests, and more. | broad subsystem health / audit questions |
| **grill-me** | Interviews you before design when material choices are unresolved. | "grill me"; a cross-cutting change needing decisions first |
| **explain** | Walks through how code or a workflow actually works, tracing real calls. | "explain this", "walk me through", "what happens when…" |
| **handover** | Closes a session with health evidence, verified state, and a next-session prompt. | "handover", "wrap up", context running low |
| **teach-me** | Runs a multi-session teaching workspace for a topic you want to learn. | "teach me", "I want to learn…" |
| **adapt** | Wires the pack to your project by mapping your own docs into `SKILLS_CONFIG.md`. | after install; "adapt these skills to my project" |

## Adapt to your project

The discipline skills work immediately with zero configuration — where they'd benefit from your
project's own docs (an architecture map, a gotchas list, a status doc), they look for them and
otherwise work straight from the code. To make them precise, run the **adapt** skill once:

> adapt these skills to my project

It finds your existing docs, proposes a mapping, and (only with your confirmation) writes a
`SKILLS_CONFIG.md` at your project root that the other skills read. It never renames or moves your
files, and never creates structure you didn't accept.

## Contributing

New skills must meet the same bar as these (project-agnostic, standalone, evidence-first, CI-clean).
See [CONTRIBUTING.md](CONTRIBUTING.md). Release cadence and how these stay current with Claude Code
and Codex changes: [MAINTENANCE.md](MAINTENANCE.md).

## License

See [LICENSE](LICENSE).

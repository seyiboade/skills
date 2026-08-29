# Skills Pack

Thirteen light, project-agnostic **engineering-discipline skills** for AI coding agents: Claude
Code, OpenAI Codex, and any agent that reads the open `SKILL.md` format. They add evidence-first
habits (diagnose before fixing, test before editing, trace consequences, hand off with proof) to
whatever project you drop them into. No framework, no lock-in: each skill is a single Markdown file.

## Install

### With `npx skills` (recommended; works for 70+ agents)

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

In Claude Code, start a new session to pick up freshly installed skills.

### Manual (no Node.js)

Copy the skill folders you want out of `skills/` into your agent's skills directory:

| Agent | Project scope | Global scope |
|---|---|---|
| Claude Code | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `.agents/skills/` | `~/.agents/skills/` |

Each skill is a self-contained `skills/<name>/SKILL.md`; copy the whole `<name>/` folder.

> **Security:** skills run with your agent's full permissions. Read a skill's `SKILL.md` before
> installing it.

## Skills

Trigger a skill by name (`$audit-this` in Codex, `/audit-this` or a matching request in Claude
Code) or just describe the situation; each description below lists what makes it fire.

| Skill | What it does | Say / trigger |
|---|---|---|
| **diagnose-first** | Blocks fix proposals until evidence identifies the cause, then fixes the source. | a bug or failed check appears; "diagnose first", "don't guess" |
| **test-first** | Gates non-trivial edits behind an approved falsifiable plan and a RED test. | cross-cutting / multi-file / public-contract changes; "test first" |
| **blast-radius** | Traces a change's upstream, downstream, state, concurrency, data, and release consequences. | cross-cutting changes, shared state, public interfaces; "what could this break" |
| **pre-mortem** | Assumes an approved change already failed and reasons back to 3–5 failure modes. | after planning a non-trivial change; "how could this fail" |
| **audit-this** | Reassesses a proposal without editing it, labeling HIGH/MEDIUM/LOW confidence. | "audit this", "are you sure", "one more pass" |
| **codebase-review** | Audits a whole subsystem for correctness, security, tests, and more. | broad subsystem health / audit questions |
| **grill-me** | Interviews you before design when material choices are unresolved. | "grill me"; a cross-cutting change needing decisions first |
| **mockup** | Sketches two or more throwaway options (ASCII, HTML, or a runnable spike) so you can decide when stuck. | "mock this up", "show me options", stuck on a layout |
| **explain** | Walks through how code or a workflow actually works, tracing real calls. | "explain this", "walk me through", "what happens when…" |
| **handover** | Closes a session with health evidence, verified state, and a next-session prompt. | "handover", "wrap up", context running low |
| **teach-me** | Runs a multi-session teaching workspace for a topic you want to learn. | "teach me", "I want to learn…" |
| **plain-english** | The default for all prose: leads with the point, strips AI-slop tells, keeps the meaning. | every reply/doc/README by default; "plain english", "unslop", "humanize" |
| **adapt** | Wires the pack to your project by mapping your own docs into `SKILLS_CONFIG.md`. | after install; "adapt these skills to my project" |

## Adapt to your project

The discipline skills work immediately with zero configuration; where they'd benefit from your
project's own docs (an architecture map, a gotchas list, a status doc), they look for them and
otherwise work straight from the code. To make them precise, run the **adapt** skill once:

> adapt these skills to my project

It finds your existing docs, proposes a mapping, and (only with your confirmation) writes a
`SKILLS_CONFIG.md` at your project root that the other skills read. It never renames or moves your
files, and never creates structure you didn't accept.

## Engineering standards

The pack ships a portable, project-agnostic [ENGINEERING_STANDARDS.md](ENGINEERING_STANDARDS.md):
principles (deep modules, define errors out of existence, reuse before reinvention, YAGNI) plus
checkable practices (validate at the boundary, test behavior through public interfaces, keep the
gate fast). When you wire your governing file, **adapt** links your own standards if you already keep
them, or offers to scaffold a short starter from this one, and references it so agents apply it every
session. Next to it sits a standing "write all prose in plain English" line that keeps the
**plain-english** standard permanently on (a skill body loads only on trigger; the always-loaded
governing file is what makes it permanent).

## Contributing

New skills must meet the same bar as these (project-agnostic, standalone, evidence-first, CI-clean).
See [CONTRIBUTING.md](CONTRIBUTING.md). Release cadence and how these stay current with Claude Code
and Codex changes: [MAINTENANCE.md](MAINTENANCE.md).

## Origin & credits

This pack grew out of real friction using AI coding agents. Working with Claude Code without any
skills, the same problems kept recurring: no dependable way to hand a session off to the next one,
agents naming a bug's cause with confidence before actually diagnosing it, and changes made without
tracing what else they might break. Each skill here started as a fix for one of those moments,
developed iteratively with Claude, and refined through research into how others were approaching the
same problems.

It's a blend of original ideas and prior art from the engineering-discipline-skills space. With
thanks to:

- **[Matt Pocock's skills](https://github.com/mattpocock/skills)**: a public, MIT-licensed
  collection of composable engineering skills (planning, TDD, debugging, handoff) that helped shape
  the "small, standalone, discipline-encoding" approach.
- **[Superpowers](https://github.com/obra/superpowers)** by Jesse Vincent: an agentic skills
  framework whose emphasis on brainstorming-before-code and systematic debugging is kindred to the
  habits here.
- The **anti-AI-slop skill community**: public prose-cleaning skills such as
  [poteto/noodle](https://github.com/poteto/noodle), [theclaymethod/unslop](https://github.com/theclaymethod/unslop),
  and [jalaalrd/anti-ai-slop-writing](https://github.com/jalaalrd/anti-ai-slop-writing), plus Matt
  Pocock's `wait-what`, whose approaches informed the **plain-english** skill. Its "keep technical
  writing exact" section also borrows the compatible principles of **Simplified Technical English
  (ASD-STE100)**, the aerospace controlled-language standard.
- The **[Agent Skills](https://agentskills.io) open format**, which makes a single `SKILL.md`
  portable across many agents.
- **Claude** (Anthropic): the co-author these skills were built with.

Attribution is meant to be accurate and generous, not to claim endorsement; the wording and
structure of these skills are original to this pack. Spot something that should be credited
differently? Open an issue.

## License

See [LICENSE](LICENSE).

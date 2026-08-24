# Contributing

Thanks for improving the pack. Every skill here is **project-agnostic** — it works in any
codebase without assuming a particular structure. New or changed skills must hold that line and
pass CI.

## The bar (porting standard)

A skill is one folder under `skills/<name>/` containing exactly one file, `SKILL.md`. It must:

1. **No hard-coded project paths.** Never require a specific doc to exist (e.g. `docs/…`). If a
   skill benefits from a project doc, resolve it in three tiers: (a) read the mapped path from
   `SKILLS_CONFIG.md` if present; (b) else search the project for an equivalent; (c) else work
   from the code alone. Scaffolding is offered, never required.
2. **Standalone.** Reference sibling skills only conditionally ("if the X skill is available");
   the skill must function when installed alone.
3. **No named external agents or tools** that aren't part of the open ecosystem.
4. **Method intact.** Keep evidence gates, HIGH/MEDIUM/LOW confidence labels, and falsifiable
   setup/action/expected/broken-signal checks. These are the point.
5. **Frontmatter.** `name` matches the folder; `description` (third person, ≤500 chars) states both
   what the skill does and when it should trigger, in language that generalizes across projects.
6. **`SKILL.md` only** — no companion files in the skill folder.
7. **Tight body** — numbered steps, closing with the skill's guardrail ("Do not …").

## Before opening a PR

Run the validator locally — it is the same command CI runs:

```bash
sh scripts/validate.sh
```

All gates must pass. If you add a skill, also add its row to the README skills table and a
CHANGELOG entry. New skills should come with trigger examples (prompts that should and should not
fire the skill) so their `description` can be tuned.

## Proposing a new skill

Open an issue describing the discipline it enforces and the situations that should trigger it
before writing it, so we can confirm it doesn't overlap an existing skill.

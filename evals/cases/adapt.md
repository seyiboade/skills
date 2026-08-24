# Eval cases: `adapt`

Wires the pack to a specific project by mapping the project's own docs into `SKILLS_CONFIG.md`.
Discriminates project-pack configuration from generic "set up / adapt" requests about unrelated tooling or code.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | I just installed this skills pack into my Django repo — adapt the skills to my project. |
| 2 | Configure the skills to point at our existing docs; our code map lives in `ARCHITECTURE.md` and our gotchas in `docs/pitfalls.md`. |
| 3 | Set up the skills for this monorepo so blast-radius and codebase-review know where our maps are. |
| 4 | We keep session notes in `notes/sessions/` and reviews in `reviews/` — wire the pack to those locations. |
| 5 | Adapt these skills to my project. I don't want you creating new folders, just map what already exists. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Set up ESLint and Prettier for this repo. | Generic tooling setup, not pack configuration |
| 2 | Adapt this parser function so it also handles null inputs. | "Adapt" a piece of code, not the skills pack |
| 3 | Configure our webpack build to split vendor chunks. | Build config, unrelated to `SKILLS_CONFIG.md` |
| 4 | Install the npm dependencies and get the dev server running. | Environment bootstrap, not skill mapping |
| 5 | Map our Postgres schema into TypeScript types. | Schema mapping, not doc-role mapping for the pack |

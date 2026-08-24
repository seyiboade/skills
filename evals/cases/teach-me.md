# Eval cases: `teach-me`

Runs a structured, multi-session teaching workspace for one topic — mission, sources, glossary, lessons, learning records.
Discriminates "teach me a topic over time" from a single one-off code walkthrough, review, or debugging request.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Teach me Rust — I want to actually learn it properly over the next few weeks. |
| 2 | I want to learn how Kubernetes works from the ground up. Set up a course for me. |
| 3 | Teach me distributed consensus; build me a real learning path, not a one-off answer. |
| 4 | Help me learn async programming deeply — lessons, a glossary, the whole thing. |
| 5 | Start a learning workspace so I can master SQL query optimization step by step. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Explain what this one async function does. | One-off walkthrough → explain |
| 2 | Walk me through how this file handles retries. | Single code walkthrough → explain |
| 3 | Review my Rust code for idiomatic issues. | Audit → codebase-review |
| 4 | Why does this goroutine deadlock? | Failure → diagnose-first |
| 5 | Give me a quick one-line definition of a mutex. | Trivial lookup, not a course |

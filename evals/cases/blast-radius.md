# Eval cases: `blast-radius`

Enumerates the consequences of a proposed change before it lands — upstream callers, downstream effects, shared state, release surface.
Discriminates "trace the impact of a change I'm about to make" from explaining, reviewing, or diagnosing an already-broken thing.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | I want to rename the shared `sessionKey` config value — what could this break? |
| 2 | Before I change the auth middleware to async, trace everything downstream of it. |
| 3 | We're about to alter the `orders` table schema. What's the blast radius across the services? |
| 4 | If I change the default timezone handling in the date util, what else is affected? |
| 5 | Planning to swap our JSON serializer for a faster one — what depends on the current output format? |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Explain how the auth middleware works today. | Walkthrough → explain, no proposed change |
| 2 | Review the whole notifications subsystem for problems. | Broad audit → codebase-review |
| 3 | Checkout is throwing 500s in prod — why? | Existing failure → diagnose-first |
| 4 | List the files I touched in this branch. | Mechanical diff listing, not consequence tracing |
| 5 | We planned the schema migration; imagine it failed in prod and reason backward. | Post-plan failure imagination → pre-mortem |

# Eval cases: `grill-me`

Interviews the owner before design when material behavior, domain, data-scope, persistence, security, or UX decisions are unresolved.
Discriminates "lock down my requirements" from facts discoverable in code, bug reports, or explanation requests.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Grill me before we design this — I want to build multi-tenant billing and I know I've missed decisions. |
| 2 | I want to add real-time collaboration to the editor. Ask me what you need before proposing anything. |
| 3 | Help me lock down the requirements for the new permissions system before we write code. |
| 4 | We're planning a data-retention feature. Quiz me on the choices that matter first. |
| 5 | Before you draft a plan for the payments rewrite, interview me on the open decisions. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | What does the `calculateTax` function currently do? | Discoverable from code → explain |
| 2 | The nightly job crashed — find out why. | Failure → diagnose-first |
| 3 | Rename this variable from `tmp` to `buffer`. | Trivial change, no decisions to interview on |
| 4 | Review the billing subsystem for weaknesses. | Broad audit → codebase-review |
| 5 | Walk me through how the current permissions check works. | Walkthrough → explain |

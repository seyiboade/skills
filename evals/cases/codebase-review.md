# Eval cases: `codebase-review`

Audits a whole subsystem or area for health across correctness, reliability, reuse, security, tests — without editing.
Discriminates broad area audits from single-diff review, one-bug chasing, explanations, or single-change impact tracing.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Do a broad review of our payments module — how healthy is it overall? |
| 2 | Audit the checkout subsystem for correctness, security, and test coverage. |
| 3 | I inherited this notifications service. Assess its overall quality and where the risks are. |
| 4 | Give me a subsystem health report on the API gateway layer. |
| 5 | Review the whole authentication area and rank what needs attention. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Review this diff I'm about to commit. | Single diff → not a subsystem audit |
| 2 | Explain how the caching layer decides what to evict. | Walkthrough → explain |
| 3 | This one endpoint returns stale data — figure out why. | Single bug → diagnose-first |
| 4 | I'm changing the logging format; what could break? | Single-change impact → blast-radius |
| 5 | Are you sure about the conclusion you just gave? | Reassess a proposal → audit-this |

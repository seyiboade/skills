# Eval cases: `pre-mortem`

After planning a non-trivial change, imagines it has already failed in the real environment and reasons backward to failure modes.
Discriminates post-plan failure imagination from tracing impact (blast-radius), diagnosing an actual failure, or explaining a plan.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | We've planned the database migration. Run a pre-mortem before we implement it. |
| 2 | Imagine this rollout failed for a real user after passing CI — reason backward to how. |
| 3 | The plan looks good on paper. How could this actually fail in production? |
| 4 | Before we build this, assume it's failed six months from now. What went wrong? |
| 5 | Do a pre-mortem on the caching change we just designed. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | This migration already failed in staging — diagnose it. | Real, present failure → diagnose-first |
| 2 | If I change this shared config, what could it break? | Impact tracing of a change → blast-radius |
| 3 | Explain the steps in the migration plan again. | Walkthrough → explain |
| 4 | Review the migration scripts for correctness. | Audit → codebase-review |
| 5 | Are you sure this plan is the right approach? | Reassess a proposal → audit-this |

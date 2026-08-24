# Eval cases: `explain`

Explains how existing code or a workflow actually works in plain English by tracing real calls one or two levels deep.
Discriminates one-off walkthroughs from reviewing, debugging, multi-session teaching, or reassessing a proposal.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Walk me through what happens when a user clicks "Submit" on the signup form. |
| 2 | Explain how a request flows through our middleware stack from entry to response. |
| 3 | How does our caching layer actually decide what to store and evict? |
| 4 | I'm new here — walk me through how the job queue picks up and runs tasks. |
| 5 | What happens end to end when the webhook handler receives a payment event? |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Review this code and tell me what's wrong with it. | Audit → codebase-review |
| 2 | This is broken — fix it. | Failure → diagnose-first |
| 3 | Teach me distributed systems over the next few weeks. | Multi-session course → teach-me |
| 4 | Are you sure your explanation of the flow is correct? | Reassess a claim → audit-this |
| 5 | Before I refactor this module, what could it break? | Change impact → blast-radius |

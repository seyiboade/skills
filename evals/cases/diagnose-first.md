# Eval cases: `diagnose-first`

Blocks fix proposals until current evidence identifies the cause of a bug, failure, or unexpected behavior.
Discriminates real failures from pure feature requests, explanations, or broad reviews with no bug present.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | The login button does nothing when clicked — no error, nothing in the console. |
| 2 | Our integration tests started failing after I rebased on main. Not sure why. |
| 3 | Users are reporting intermittent 500s on the checkout endpoint since this morning. |
| 4 | This function is returning `null` for inputs that should have a value. What's going on? |
| 5 | The CSV export produces an empty file now — it worked last week. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Add a "sign out" button to the navbar. | Pure feature request, no bug |
| 2 | Build a CSV export feature for the reports page. | New feature, nothing is broken |
| 3 | Explain how the router matches incoming requests. | Walkthrough → explain |
| 4 | Review the auth module for overall quality. | Broad audit → codebase-review |
| 5 | Before I change the pricing logic, write the tests first. | Planned change with tests → test-first |

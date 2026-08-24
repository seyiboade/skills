# Eval cases: `handover`

Closes a material session with executed health evidence, verified state/doc-index updates, a dated record, and a next-session prompt.
Discriminates session wrap-up from mid-work continuation, explanations of the process, or unrelated status questions.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Let's wrap up for today — capture where we are for the next session. |
| 2 | I'm running low on context. Do a handover so someone can pick this up cleanly. |
| 3 | We're done with this chunk of work; write up the state and what's left. |
| 4 | Hand this off — verified state, remaining work, and the exact command to re-run the tests. |
| 5 | End of session. Update the status doc and give me a next-session prompt. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Explain how our handover process is supposed to work. | Explanation → explain |
| 2 | Let's keep going — start the next feature. | Continue working, not wrapping up |
| 3 | What's the current stock market doing today? | Unrelated status question |
| 4 | Review the module we just changed for problems. | Audit → codebase-review |
| 5 | The build failed at the end — why? | Failure → diagnose-first |

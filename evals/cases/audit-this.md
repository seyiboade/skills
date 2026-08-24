# Eval cases: `audit-this`

Reassesses a recent proposal or conclusion without editing it — challenges load-bearing claims, labels confidence, lists what's unverified.
Discriminates "re-examine what you just told me" from requests to explain, implement, or run a broad new subsystem audit.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Audit this. I'm not fully convinced the caching approach you just recommended holds up. |
| 2 | Are you sure about that root-cause conclusion? Give it another pass. |
| 3 | One more pass on your recommendation — what are you least confident about? |
| 4 | You said the migration is safe. Challenge that before I sign off. |
| 5 | Double-check the reasoning behind the plan you just gave me; flag anything unverified. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Run a full security audit of the payments subsystem. | Broad subsystem audit → codebase-review, not proposal reassessment |
| 2 | Explain again how the retry logic works. | Explanation request → explain |
| 3 | Okay, go ahead and implement the change you proposed. | Asks to act on the proposal, not re-examine it |
| 4 | Audit our AWS bill and tell me where the spend is going. | Cost review, no recent proposal in the thread |
| 5 | Write the tests for the plan you just wrote. | Move to test-first, not challenge the plan |

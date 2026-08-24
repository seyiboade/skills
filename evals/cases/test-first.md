# Eval cases: `test-first`

Blocks non-trivial product-code edits until a falsifiable plan is approved and a focused test is proven RED before implementation.
Discriminates non-trivial change-with-tests from trivial edits, explaining the test setup, debugging a failing test, or reviewing the suite.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Let's add multi-currency support to checkout. Test first, before any implementation. |
| 2 | I want to change the pricing engine to tiered rates — write the tests before the code. |
| 3 | Implement rate limiting on the API, TDD-style, with a plan I approve first. |
| 4 | Add idempotency keys to the payment handler; drive it with tests from the start. |
| 5 | We're building the new permissions check. Give me a test plan and a red test before coding. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Fix this typo in the README. | Trivial, non-product change |
| 2 | Explain how our test runner discovers and executes specs. | Walkthrough → explain |
| 3 | This unit test is failing — figure out why. | Debugging a failure → diagnose-first |
| 4 | Review the test suite for gaps and flakiness. | Broad audit → codebase-review |
| 5 | Bump the copyright year in the footer string. | Trivial edit, no test plan warranted |

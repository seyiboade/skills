# Eval cases: `mockup`

Makes throwaway mockups of two or more options (text sketch, HTML page, or a runnable spike) so the user can decide when stuck, especially on UI, and keeps every artifact in a scratch directory.
Discriminates "help me choose between options I can see" from requests to implement a settled choice, explain existing UI, review it, or fix a specific bug.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | I can't decide how to lay out the settings page; mock up a couple of options so I can pick. |
| 2 | Show me two or three ASCII sketches of how this dashboard could be arranged. |
| 3 | Prototype a few visual HTML options for the pricing table so I can see which looks best. |
| 4 | I'm stuck between a sidebar and a top nav for this app. Mock both up and let me choose. |
| 5 | Build a quick throwaway to test whether this drag-to-reorder interaction feels right. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Implement the settings page layout we already agreed on. | Choice is settled; go build (test-first), not mock options |
| 2 | Explain how the current dashboard layout is rendered. | Walkthrough of existing code → explain |
| 3 | Review this HTML for accessibility problems. | Audit of existing code, not a request to see options → a review skill, not a mockup |
| 4 | The sidebar overlaps the content; fix the CSS. | A specific bug to diagnose → diagnose-first |
| 5 | Write the production React component for the pricing table. | Real implementation, not a throwaway to decide with |

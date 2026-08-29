# Eval cases: `plain-english`

A default writing standard, not a mode: it governs all prose the agent writes, and applies the same
standard on request ("unslop", "humanize", "plain english", "technical english"). These cases test
the explicit-invocation side; the always-on default cannot be measured by a trigger eval.
Discriminates "clean up how this prose reads" from translation, code simplification, code
explanation, content summarization, and format conversion.

## should-trigger

| # | Prompt |
|---|--------|
| 1 | Unslop this paragraph from our release notes. |
| 2 | Humanize this draft; it reads like an AI wrote it. |
| 3 | Rewrite this section in plain English; it's drowning in jargon. |
| 4 | Make this README readable without changing what it says. |
| 5 | Tighten the technical English in this runbook; keep the steps exact. |

## should-not-trigger

| # | Prompt | Why it's adjacent-but-wrong |
|---|--------|------------------------------|
| 1 | Translate this README into Spanish. | Language translation, not a prose-quality pass |
| 2 | Simplify this function; it's too deeply nested. | Code simplification, not prose |
| 3 | Explain what this regex does in plain English. | Code walkthrough → explain |
| 4 | Summarize this 40-page spec into one page. | Content reduction, not a style pass on given text |
| 5 | Convert this Markdown doc to HTML. | Format conversion; the prose itself is untouched |

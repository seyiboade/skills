---
name: explain
description: Explains how a project's code or workflow actually works in plain English by tracing real calls and state one or two levels deep, citing file:line. Use for one-off walkthroughs when someone says explain this, walk me through, or what happens when I click or call this. Teaching, not review — it does not audit code or invent product semantics.
---

# Explain

1. Ask for or infer the exact code path, user action, request, or concept.
2. Read the entry point and follow actual calls/state one or two levels deep. Cite `file:line`.
3. Lead with the visible outcome, then translate technical terms before relying on them.
4. Explain why the path is built that way and which failure or invariant it addresses.
5. Distinguish pure/local behavior from external service, runtime, device, UI, persistence, or human
   boundaries and where automated proof stops.
6. State the unverified boundaries — at least one, or explicitly say there are none.
7. Add a compact flow only when branching materially helps or the user asks.

Do not turn the walkthrough into a review or invent domain/product semantics.

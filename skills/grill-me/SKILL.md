---
name: grill-me
description: Interviews the owner before design when a material behavior, domain rule, data scope, persistence, compatibility, security, release, or UX choice is unresolved. Use when the user says grill me, or when a cross-cutting change cannot safely proceed without owner decisions being locked first.
---

# Grill Me

1. Restate the goal in one line so the user can correct it.
2. Ask substantive questions in batches of three or four, grouped by decision area.
3. Phrase options as concrete behavior and trade-offs. Mark a recommendation clearly, with why,
   but do not choose for the user.
4. Cover only material forks: exact scope; domain/rule evidence; user-visible behavior; stale/error
   handling; persistence; authority/security; compatibility; migration/rollback; runtime/release proof.
5. When explicitly invoked ("grill me"), let the user end the interview. End each section with a
   verbatim rider, "Anything else about {section} you want to flag that I haven't asked about?",
   because you are worse than the owner at knowing what you have missed.
6. For automatic use, stop after one or two batches once material forks close.
7. Summarize locked decisions, open questions, and out-of-scope items in plain English.
8. Draft a plan that traces each material choice to the owner's answer and wait for approval before
   non-trivial product code.

Do not grill for facts discoverable from current code/docs. Do not hide an architecture or risk
decision inside a technical option the owner cannot evaluate. Do not under-ask: asking one or two
questions when six would catch a real misalignment is the costlier mistake. Extra questions are
cheap; a wrong design's rework is not. Batch them (step 2) rather than trimming them.

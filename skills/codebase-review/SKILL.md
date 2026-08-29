---
name: codebase-review
description: Audits a whole subsystem or area without editing product or governance files, covering correctness, reliability, reuse, maintainability, performance, security, accessibility, and tests, citing file:line with HIGH/MEDIUM/LOW confidence. Use for broad subsystem health or audit questions, not for reviewing one diff or chasing one bug.
---

# Codebase Review

1. Orient before reviewing. Source current state and the area map in this order: if the project
   root has `SKILLS_CONFIG.md` with `current-state` and `code-map` roles mapped, read those docs;
   else search the project for an equivalent status note and architecture map; else derive the
   target area and its functional siblings this session from actual calls and ownership, not
   filenames alone. Never require a file.
2. Settle scope with the user before reviewing. Use the grill-me skill if it is available (else ask
   directly) to get two answers: which review areas apply, from correctness/data safety,
   async/state/re-entry, reuse/module depth, performance, security/authority, accessibility/UI,
   tests/runtime coverage, compatibility/release; and how many reviewer agents to fan out. Cover
   exactly the areas chosen.
3. Show the user the scope, concerns, files, and expected evidence before a large review spend. When
   subagents are available, fan out reviewer agents across the chosen areas, up to the number agreed
   in step 2, so breadth does not cost depth.
4. Inspect actual implementation, callers, tests, and executed evidence. Cite `file:line`; label
   material uncertainty HIGH / MEDIUM / LOW.
5. For cross-cutting state, data, authority, persistence, or event paths, trace the full blast
   radius (use the blast-radius skill if it is available). Search for existing capabilities before
   proposing new modules or dependencies.
6. Return a severity-ranked report with current capability, defects, reuse opportunities, missing
   proof, unsupported boundaries, and work order. Write a retained file only when the user asks:
   put it under the `reviews-dir` role if `SKILLS_CONFIG.md` maps one, else ask the user where
   retained reports belong. Never invent a docs tree unasked.
7. For a broad audit, independent review is strongly recommended: have a separate session or a
   reviewer agent, if one is available, re-check the report.

Do not edit code, infer behavior from plans, or recommend a rewrite before tracing current code.

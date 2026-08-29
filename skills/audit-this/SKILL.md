---
name: audit-this
description: Reassesses a proposal or conclusion without editing it by challenging load-bearing claims, labeling HIGH/MEDIUM/LOW confidence, naming the highest-impact improvement, and listing what remains unverified. Use when the user says audit this, are you sure, one more pass, or otherwise challenges confidence in a recent answer.
---

# Audit This

Audit the current proposal; do not defend or silently rewrite it.

1. Restate the proposal in one sentence.
2. List realistic failure modes in descending probability. Give each HIGH / MEDIUM / LOW
   confidence and name the evidence that would change the rating.
3. Extract every load-bearing claim from the last one or two turns and label its confidence. For
   any LOW claim, read the relevant source before continuing or retract it.
4. Name the single highest-impact change you would make. If more than one issue is critical, name
   each; do not collapse real problems into one to fit the format. The full ranked list stays in
   step 2.
5. List what was not verified: unread files, untraced callers/downstreams, unrun commands, untested
   data/runtime shapes, external dependencies, and higher-layer claims supported only by lower-layer
   automation.
6. Conclude whether the proposal stands, needs revision, or needs more evidence.

Do not capitulate merely because the user pushed back. Disagree with evidence when warranted. If
self-audit shares too much context with the author, recommend an independent review in a separate
session or by a reviewer agent if one is available.

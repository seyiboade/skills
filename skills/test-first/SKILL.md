---
name: test-first
description: Blocks non-trivial product-code edits until the user approves a falsifiable setup-action-expected plan, a focused test is proven RED before implementation where applicable, and required real-runtime cases are defined. Use for cross-cutting, multi-file, public-contract, persistence, or security changes, or when the user says test first.
---

# Test First

## Plan gate

Create a `## Test Plan` table before product code:

| ID | Setup | Action | Expected | Broken signal | Layer |
|---|---|---|---|---|---|

1. Cover the golden path and applicable empty/absent, invalid, stale, unauthorized, overlapping,
   partial-failure, retry, cancellation, compatibility, migration, persistence, and rollback states.
2. For each row, name the exact broken value or state. Confirm Expected rejects it. Rewrite or drop
   a row that passes both working and broken implementations.
3. Mark the proof layer: pure/unit, component, integration, build/package, clean install, real
   runtime/service/device, or human review. Do not use a lower layer to claim a higher outcome.
4. Present the matrix. Do not edit non-trivial product implementation until approved.

## RED before implementation

1. Write the smallest focused test at the narrowest honest public boundary.
2. Run it against unchanged implementation.
3. Require the predicted failure for the predicted reason.
4. Implement the minimum behavior, rerun to GREEN, then refactor safely.

For external/runtime orchestration, extract a pure seam (a boundary you can test without the real
runtime) only when it improves the design; do not
build a fake model that merely mirrors the implementation. Define the one-off real-runtime check (a
manual, throwaway verification in the actual runtime/service/device, not a retained test) before
code and execute it after automation is green.

## Hand-off

If a pre-mortem skill is available, run it and fold its failure-mode detectors into the plan;
otherwise cover its intent briefly inline: name the plan's likely failure modes. If a blast-radius
skill is available, run it for cross-cutting state, data, async, authority, persistence,
public-contract, or release paths; otherwise note the cross-cutting consequences inline. Obtain plan
approval before non-trivial product code. Independent review is additional proof.

Do not edit non-trivial product implementation before the plan is approved and the predicted-RED
test has failed for the predicted reason.

---
name: pre-mortem
description: Imagines an approved non-trivial change has already failed in the real environment and reasons backward to three to five concrete failure modes, each with prevent-now versus accept-risk and a falsifiable detector. Use after planning a non-trivial change, or when asked how this could fail.
---

# Pre-mortem

Run as a separate announced hand-off after planning, before implementation. If test-first or
blast-radius skills are available, run this after their planning; otherwise run it on its own.

Frame the scenario: the change passed easy checks but failed for a real user, request, dataset,
runtime, service, device, deployment, or shared workspace.

For three to five realistic failures, record:

- **Visible failure:** exact user/system result.
- **Missed assumption:** why the plan allowed it.
- **Prevent or detect now:** boundary, test, runtime case, operational check, or message.
- **Decision:** `PREVENT-NOW` or `ACCEPT-RISK`; only the owner accepts risk.
- **Broken signal:** exact faulty value/state that the check's expected outcome rejects.

Consider applicable wrong-scope/authority, stale identity/state, re-entry/concurrency, partial
write, retry/idempotency, cache invalidation, compatibility/migration, security/disclosure,
shared-workspace, rollback, and lower-layer-proof gaps. For a fuller catalogue, resolve the
`hazards` role in this order: if the project root has `SKILLS_CONFIG.md` with `hazards` mapped, read
that doc; else search the project for an equivalent gotchas/pitfalls doc; else the checklist above is
self-sufficient. Never require a file to exist.

Insert the results as `## Pre-mortem` in the plan and add new detectors to the test matrix if a
test-first plan exists; otherwise list them as standalone checks. This thought exercise supplements
tests; it never replaces them.

Do not list failure modes that are obviously impossible just to fill the section, and do not settle
for "can't think of three." If you cannot find three plausible failures, read the code and plan
longer and try again: a pre-mortem only helps when you are genuinely trying to break your own design.

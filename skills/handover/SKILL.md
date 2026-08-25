---
name: handover
description: Closes a material session with executed health evidence, verified state and doc-index updates, a bounded dated record, explicit unverified limits, and a self-contained next-session prompt. Use on handover, wrap-up, when context runs low, or after material work.
---

# Handover

Confirm before creating records when nothing material changed.

1. Resolve the current-state doc: if the project root has `SKILLS_CONFIG.md` with a `current-state`
   role mapped, read that; else discover an existing status/state doc (`STATUS.md`, `NOTES.md`, or a
   docs equivalent); else proceed from code and Git alone. If the project maintains a doc index
   (mapped or discoverable), read it too — otherwise skip it.
2. Run applicable target verification: focused tests, the project's required gate (its mandatory
   pre-merge suite — the CI command, lint+test script, or whatever the project designates; if none
   is designated, the focused tests are the gate), packaging/clean-install, real-runtime cases for
   changed user actions, and independent review for non-trivial work.
3. Stop and triage a failed required gate. Only the owner may accept a known failure; record the
   exact failure, scope, and decision.
4. Update the current-state doc only with verified current facts, pending work, limitations, dates,
   and exact rerun commands. Remove stale claims it supersedes without rewriting historical records.
   If no state doc exists, OFFER to create one project-root state file (e.g. `STATUS.md`); never
   silently create a docs tree.
5. When useful later, create one concise dated note in the sessions location — the `sessions-dir`
   role if mapped, else alongside the state doc — capturing outcome, files changed, skills used,
   executed evidence, owner decisions, remaining work, and unsupported boundaries. Do not stand up a
   docs tree without asking.
6. If the project maintains a doc index, update it for every new/moved/deleted document. Skip this
   step entirely when no such index exists.
7. Return a short self-contained next-session prompt with current state, first task, exact evidence
   command, safety boundaries, and the one file/block to read for detail.
8. If sessions share a checkout, write only owned paths and serialize collision-prone handover,
   index, staging, or shared-state updates.

Do not call partial work shipped, lower-layer automation real-runtime proof, or remembered Git state
current. Never turn a handover into a history dump.

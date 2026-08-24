---
name: diagnose-first
description: Blocks fix proposals until current evidence identifies the cause, then fixes the source and adds only two or three justified guards. Use automatically when a bug, unexpected behavior, or failed check appears, or when the user says diagnose first or do not guess.
---

# Diagnose First

Do not propose or implement a fix before the evidence gate passes.

1. State setup, action, actual result, expected result, runtime/version, and whether mutation or an
   external side effect may have begun.
2. List current evidence. Each item is a user-confirmed reproduction, current log/error, code path
   read this turn with `file:line`, or executed test/measurement.
3. With zero evidence, stop at a diagnostic plan. Source the plan in this order: if the project root
   has `SKILLS_CONFIG.md` with a `diagnostics` role mapped, use that doc; else use any project
   debugging playbook you can find; else derive the plan from the failing code path and error
   itself. Never require a file to exist.
4. State one hypothesis with HIGH / MEDIUM / LOW confidence and the next observation that falsifies it.
5. Isolate the earliest layer where actual diverges from expected.
6. Gather evidence until cause is HIGH confidence. Retract disproved hypotheses.
7. Trace backward to the original trigger and propose the source fix there.
8. Harden only the entry boundary and one or two proven re-entry/failure points.
9. Hand evidence to the test-first skill if it is available; if a blast-radius skill is available,
   use it for cross-cutting state, data, async, persistence, authority, or release paths.

Never call a real-runtime problem fixed from lower-layer automation alone. Distinguish clean failure
from possible partial mutation or external side effects.

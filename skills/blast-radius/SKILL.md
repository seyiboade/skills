---
name: blast-radius
description: Enumerates the consequences of a change before it lands by tracing upstream callers, downstream effects, shared state, concurrency, data/authority, and release surface, each labeled HIGH/MEDIUM/LOW with file:line evidence. Use automatically for cross-cutting changes, shared state, public interfaces, event or async paths, persistence, or release surfaces, or when the user asks what could this break.
---

# Blast Radius

1. State the proposed behavior change and the exact user/request/event trigger.
2. Orient before tracing. Source the map and hazards in this order: if the project root has
   `SKILLS_CONFIG.md` with `code-map` and `hazards` roles mapped, read those docs; else search the
   project for an equivalent architecture map or gotchas list; else trace callers and consumers
   directly with search tools and fall back to the hazard checklist in step 3. Never require a file.
3. Trace:
   - **Upstream:** callers, UI/API/CLI events, callbacks, jobs, external inputs, and authority.
   - **Downstream:** calls, queues, retries, redraws/responses, persistence, consumers, and messages.
   - **State read/written:** ownership, aliases, caches, invalidation, transactions/partial writes.
   - **Re-entry/concurrency:** overlapping actions, cancellation, ordering, idempotency, lifecycle.
   - **Data/security:** validation, secrets, sensitive data, trust changes, retention, disclosure.
   - **Compatibility/release:** public contracts, versions, migrations, packaging, rollback.
4. Label each affected outcome HIGH / MEDIUM / LOW impact and cite current `file:line` evidence.
5. Add falsifiable automated/integration/real-runtime rows for every material downstream. Name a
   broken value or state that Expected rejects.
6. If the project maintains a code map or architecture doc, update it with the eventual change.

Blast radius is not a list of changed files. It is the user, state, data, authority, runtime, and
failure consequences of the change.

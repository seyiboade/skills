# Engineering Standards

A portable, project-agnostic starting standard. Drop it into any codebase, in any language, and
fill in the few project-specific parts at the bottom. It has two halves: **Principles** (the *why*,
the judgment behind good code) and **Practices** (the *how*, concrete rules you can check a diff
against). Read the principles when you are deciding a design; check the practices when you are
reviewing a change.

The `adapt` skill can wire this into your project: it links your own standards if you already have
them, or scaffolds a short starter from these when you don't, and references it from your governing
file so agents actually apply it.

---

## Principles: the why

1. **Deep modules over shallow.** A good module hides a lot of work behind a small, simple
   interface. Its value is how much it does divided by how hard it is to use: grow the top, shrink
   the bottom. If a new function's signature is as fiddly as its body, it is shallow; fold it into a
   deeper boundary or rethink the seam.
2. **Hide information; no leaky abstractions.** Each module keeps its design decisions private. A
   caller should not have to know the internals, pass an internal detail, or call things in a
   specific order to get correct behavior.
3. **Define errors out of existence.** The best error handling is an interface where the error
   cannot happen. Prefer returning an empty result over raising for the "nothing to do" case, so
   every caller need not guard it. Do not use this to swallow a *real* failure, only the nuisance
   cases that were never truly errors.
4. **Reuse before reinvention, but not prematurely.** If a capability already exists, call it, link
   it, or copy it rather than growing a second one; two ways to do the same thing is a tax forever.
   Before writing non-trivial new code, search for an existing solution and reuse it or say plainly
   why a new one is justified. But do not build a shared abstraction for a single caller.
5. **YAGNI: no speculative generality.** Build for the cases you have, not the ones you imagine.
   Configuration and extension points you add "just in case" are complexity you pay for now and may
   never use.
6. **Names reveal intent; comments explain why.** A name says what a thing is *for*. A comment earns
   its place by explaining a non-obvious *reason*, not by restating what the line already shows.
   `# increment i` over `i += 1` is noise; a note on why an operation must stay on one thread is not.
7. **Complexity is incremental; no tactical tornado.** Big messes are built one small shortcut at a
   time. Pay a little now (a clean boundary, a real name) to avoid paying a lot later. Code added
   under deadline pressure is the most suspect; give it the most scrutiny, not the least.
8. **Consistency with the surrounding code.** Match the conventions already in the file and module:
   naming, structure, error style. Surprise is a cost; a reader who understands one part should
   recognize the next. A new case should look like the existing ones, not invent its own pattern.
9. **Do not repeat work; cache deliberately.** The cheapest work is the work you skip. Do expensive
   things once and feed the result to everything that needs it. Reach for a cache on purpose, aware
   that it adds an "is it stale?" question, and only when the cost is real and the invalidation is
   clear.

## Practices: the checkable how

**Types and data shapes**
- Annotate the boundaries you publish; let obvious locals infer. Every public function states its
  parameter and return types even when the language does not force it.
- Make illegal states unrepresentable. When a container grows a cluster of optional fields where
  only some combinations are valid, split it into one shape per valid state with a discriminant. A
  bag of optionals is a smell.
- Validate at the boundary, trust inside. Check untrusted input the moment it arrives (raw text,
  file paths, CLI/env, network) and convert it to a known-good type there. Past that boundary,
  trust your own types instead of re-checking on every internal call.
- Prefer a named data structure over a loose, untyped map for anything with a known shape.

**Modules and structure**
- Keep the maximum behavior behind the minimum public interface. A class with three public methods
  and real internal logic beats fifteen thin ones that only delegate. Do not add a layer that just
  renames a call without hiding anything.
- Colocate. A helper used in one place lives with it. Promote it to a shared location only when a
  *second real* caller appears, not in anticipation of one.
- A long function with clear sections is often better than several vaguely named short ones. Extract
  a helper when two or more callers need it, or when a good name genuinely helps the reader, not
  reflexively by line count.

**Naming**
- Intention-revealing, domain-first. Use the exact word the domain uses, with no synonyms: if the
  domain says "record", the code says `record`, not `row`, `entry`, or `item`. Avoid catch-all
  names like `data`, `info`, `stuff`, `helper`, `tmp2`.
- Follow your language's established conventions for case and structure rather than importing another
  language's.

**Errors and comments**
- Catch the specific exception you can handle, not a blanket catch-all that hides unrelated failures.
- Give a non-obvious constant a name instead of leaving a bare magic value in an expression.
- Comments explain *why*. Delete comments that restate the code.

**Tests**
- Test behavior through public interfaces only, so a test survives an internal rewrite and reads
  like something a real caller would do. Name it for the observable behavior. Never reach into
  private internals, and never assert on a mock instead of on real behavior.
- Wait on conditions, never on the clock. Poll for the state you expect with a timeout ceiling; a
  fixed sleep passes on your machine and fails in CI.
- Grow tests one behavior at a time: one failing test, the minimum code to pass, then refactor.
  Do not batch-write every test and then all the code.
- Keep test-only hooks out of production classes.

**Feedback loop and tooling**
- Keep the fast pre-commit gate fast, so it runs after every change; the rate of feedback is the
  speed limit. Push slow, heavy checks to a separate stage.
- Type-check and lint, focused on real-bug rules rather than style noise that fires on every
  legitimate line. Agree the configuration before adopting it.

## Make it yours

These are the few things a standard cannot decide for you. Fill them in for your project:

- **Language and tooling.** Name your languages, your formatter, your linter and type-checker, and
  the exact rule sets you enforce.
- **The gate command.** State the one command that must pass before a change is done, and roughly
  how long it should take.
- **Domain glossary.** Keep a shared `GLOSSARY.md` as the single source of truth for load-bearing
  domain terms, so everyone (and every agent) uses the same word for the same thing. Add a new
  concept there before naming it in code, and take the canonical term from it when you write. The
  `plain-english` standard reads from this glossary; the `adapt` skill can scaffold a starter.
- **Prose.** Write everything (replies, docs, READMEs, comments, commit messages) in plain English
  at all times: lead with the point, translate a term before using it, cut AI-slop filler, and
  never use em dashes. This is a default, not a mode. (If you installed the pack, this is the
  `plain-english` skill.)

---

*Distilled from widely held software-design principles, with thanks to John Ousterhout (deep
modules, define errors out of existence), Matt Pocock (boundary typing and the checkable-practice
framing), Kent Beck (grow one test at a time), and Eric Evans (ubiquitous domain language). The
wording here is original to this pack; adapt it freely.*

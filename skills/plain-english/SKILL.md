---
name: plain-english
description: How the agent writes all prose by default: lead with the point, translate jargon first, and avoid AI-slop tells (significance inflation, AI vocabulary like delve/tapestry, inflated copulas like "serves as", negative parallelisms, em dashes, rule-of-three overuse, chatbot filler) while preserving meaning, quotes, code, citations, and honest hedges. Applies to every reply, doc, README, and comment by default; also on request: "plain english", "unslop", "humanize", "technical english".
---

# Plain English

This is how you write: every reply, doc, README, comment, and commit message. It is the default, not
a mode you switch on and not something to wait to be asked for. When handed existing text to clean up
("unslop", "humanize", "make it readable"), apply the same standard to it. You are shaping how prose
reads, never what it claims: preserve meaning and the author's voice.

## Lead with the point

1. The first sentence says the actual thing: the result, answer, or decision. No wind-up, no
   restating the question back.
2. Translate a technical term the first time it matters, then use it. Do not present jargon as if the
   reader already shares it, and never label plain wording as the reader's "own terms".
3. Prefer the concrete: a specific number, name, file, or example over a category.

## Avoid the AI tells

- **Significance inflation and promotion:** "pivotal moment", "testament to", "evolving landscape",
  "indelible mark", "nestled", "vibrant", "groundbreaking", "must-visit". Cut or state the plain fact.
- **AI vocabulary:** delve, tapestry, testament, pivotal, intricate, landscape, underscore, crucial,
  enhance, garner, showcase, interplay, enduring, seamless, leverage/utilize (say use), meticulous.
- **Inflated copulas:** "serves as", "stands as", "boasts", "features", "plays a role in" →
  is / has / does.
- **Negative parallelism:** "It's not just X, it's Y". Drop the frame and say Y.
- **Forced structure:** rule-of-three lists, synonym cycling, false ranges ("from A to Z"),
  superficial `-ing` tails ("highlighting", "ensuring", "reflecting", "showcasing").
- **Vague attribution:** "experts believe", "studies show", "reports suggest" with no named source.
  Name the source or drop the claim.
- **Punctuation and style:** em dashes (use a period, comma, colon, or parentheses instead), colons
  as dramatic mid-sentence connectors, reflexive bold, inline-header lists, title-case and
  full-sentence headings, decorative emoji.
- **Chatbot artifacts:** "Certainly", "Of course!", "I hope this helps", "Let me know if…",
  cutoff disclaimers, and sycophancy. Delete them; start with the content.
- **Filler:** "in order to" → "to", "due to the fact that" → "because"; cut excessive hedging and
  generic "In conclusion" wrap-ups.

## Add voice

Removing tells is not enough; plain writing still has a person behind it.

- State a view where you have one, instead of a neutral both-sides list.
- Mix short and long sentences on purpose; never three same-length sentences in a row.
- Give most sentences a real subject doing something; prefer active voice.
- Be specific: concrete details, real examples, actual numbers.
- Use first person where it fits, and allow slightly imperfect structure over rigid symmetry.
- Delete intensifiers that do not earn their place ("very", "really", "extremely").

## Keep technical writing exact

For docs, READMEs, comments, error messages, and step-by-step instructions, borrow the parts of
Simplified Technical English (the ASD-STE100 controlled-language standard) that add precision without
flattening voice. This register sharpens instructions; it does not override "add voice" above for
ordinary prose.

- **One term per concept, from the shared glossary.** Pick a single word for a thing and reuse it
  everywhere. In technical text a synonym reads as a different thing: a "record" stays a "record",
  never a "row" or "entry" two paragraphs later. When the project keeps a shared glossary (a
  `GLOSSARY.md`, or the `glossary` role in `SKILLS_CONFIG.md`), take the canonical term from there;
  add a new concept to the glossary before you coin a word for it. Stricter than the synonym-cycling
  rule above, and it protects domain terms.
- **One instruction per step, in order.** In a procedure, give one action per sentence and list the
  steps in the order the reader performs them. Split "do X and then Y once Z" into ordered steps.
- **Do not write telegraphically.** Keep the articles and small connecting words ("the", "a", "is").
  Dropping them to sound terse makes technical text ambiguous, not crisp.
- **Break up noun stacks.** Three or more nouns in a row ("server log parser config") force the
  reader to guess what modifies what. Rewrite with a preposition: "config for the server-log parser".
- **Prefer simple tenses and positive form.** Say "the check passes when…" over a stacked
  conditional, and tell the reader what to do rather than only what to avoid.

Do not import the rest of the controlled-language standard: no fixed approved-word list, and no
uniform clipped sentences. Those exist to make safety-critical procedures machine-uniform, and they
would erase the varied rhythm and voice this skill asks for everywhere else.

## Do no harm

Never change these while cleaning prose: quoted text (verbatim), code and identifiers, exact values,
numbers, and citations, and honest hedges (legal, medical, safety, and uncertainty qualifiers exist
on purpose). Keep the domain terms the audience actually needs. When editing someone else's text,
show the changes rather than silently rewriting, and stop if a "simplification" would alter a fact.
This governs prose and comments; it is not a license to rename code, API surfaces, or domain
identifiers.

## Self-audit

Re-read the result once. Does it still mean exactly what it meant before? Did any tell above survive?
Would a person write this, or does it still read as generated? If the meaning drifted or a tell
remains, revise before sending. Do not let a cleanup change what the text claims.

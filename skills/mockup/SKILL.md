---
name: mockup
description: Makes throwaway mockups of two or more options so you can decide when stuck, especially on UI. Picks the cheapest fidelity that settles the question: a text/ASCII sketch shown inline, a visual HTML page, or a small runnable spike to feel out behavior. Offers the options through AskUserQuestion and keeps every artifact in a scratch directory, never in product code. Use when the user says mock this up, show me options, prototype this, or is stuck choosing a layout or approach.
---

# Mockup

Unstick a decision by seeing the options, cheaply and disposably. A mockup is a throwaway made to
answer one question, not the start of the real build. It never touches product code.

1. Frame the question. State in one line what the mockup must answer: which option to choose (which
   layout, flow, or approach), or whether an approach works at all. If the choice is already made,
   say so and stop; a mockup is for deciding, not for building a settled thing.
2. Pick the cheapest fidelity that actually settles it. When it is not obvious, ask with the
   AskUserQuestion tool (in clients without it, list the choices and ask). The ladder:
   - Text sketch: for layout, hierarchy, flow, state, or wording. Fastest. Draw it inline in
     monospace/box characters; no files needed.
   - HTML page: when the look is what decides (spacing, type, density, color). One self-contained
     file per option that the user opens in a browser.
   - Runnable spike: when behavior or feasibility is the question (does this interaction feel right,
     does this data shape hold up). The smallest throwaway script or component that shows it; run it
     and show the output.
3. Make it a real choice. When the question is which option, build two to four genuinely different
   directions, not one plus small tweaks; each explores a distinct idea, and none is a strawman.
   When the question is whether something works, build the smallest thing that proves or disproves
   it.
4. Keep everything in scratch. Write every artifact into a scratch or throwaway directory the
   project already uses (for example a `scratch/` or `tmp/` folder), else create one the user names.
   Name files so they read as disposable. Never edit product files and never wire a mockup into the
   build.
5. Present the options and get the pick. Use the AskUserQuestion tool (in clients without it, show
   the options in your reply and ask the user to choose): one question for the decision, each option
   a distinct direction with a short label. Show each text sketch inline in your reply, or place it
   in the option preview where previews render mockups. For an HTML page or a spike, name the file to
   open and give one line on the tradeoff. Let the user choose, combine, or reject.
6. Record the pick, drop the rest. State the chosen direction and why in one line. Offer to delete
   the other artifacts. The mockup is not the implementation: when the user is ready to build for
   real, hand off to the normal flow (test-first for non-trivial code).

Do not mock up a decision already made, ship a mockup as product code, leave artifacts outside the
scratch directory, or dress up one favored option against weak alternatives. Prefer the cheapest
fidelity that answers the question; reach for an HTML page or a spike only when look or behavior is
what decides.

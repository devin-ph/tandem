---
name: align
description: Interviews the user one decision at a time, pitched to what they already understand, until the plan is settled, then writes a slice plan with a depth and risk for each step. Use when starting work after a brief, when a decision has to be reopened mid-project, or when the user asks to plan, or to be grilled on, something they don't fully know yet.
---

# Align

The goal is a plan the user actually owns. They don't need to know the domain to own the decisions. They need each decision explained well enough to choose, and a sensible default when they can't. The idea of having the AI interview the user comes from Matt Pocock's grill-me; this version adds teaching for people who are new to the domain.

Talk in the user's language, reusing the GLOSSARY.md terms.

## Before asking

Read MAP.md, GLOSSARY.md and LEDGER.md if they exist.

- Use concepts marked `can explain` freely.
- When a decision depends on a concept the user doesn't have yet, teach just that concept inside the question. A line or two and an example are enough; don't front-load a lecture.
- Treat `self-reported` knowledge as likely, not certain. If a decision leans heavily on it, check with one quick question.

## Interview

Ask one question per message, because several at once get shallow answers. A rough order:
1. What it does, and for whom.
2. What's out of scope.
3. The big decisions.
4. Technical choices.

For a decision with real trade-offs, give:
- why it matters, meaning what changes depending on the answer;
- 2-4 options, with their trade-offs in plain words;
- your recommendation and its reason, so that "use your recommendation" is always a valid answer.

Ask simple factual questions plainly. If a multiple-choice tool is available, use it, and put the recommended option first.

When a question is too abstract to answer (a UI flow, a data shape, "which feels right"), show a concrete example or a tiny throwaway prototype first. A prototype is planning with something real to look at.

In an existing codebase, don't ask about decisions the code has already made; record them as `existing`.

Settle the practicalities too:
- Is the project in git? If not, offer to set it up.
- May the agent commit?
- Should `docs/tandem/` be committed or ignored?

Record each decision in DECISIONS.md with the reason, the rejected options, and its source:

| Source | Meaning |
|---|---|
| `user` | The user chose it, with a reason |
| `default` | The user took your recommendation as is |
| `existing` | The code had already made it |

`default` isn't a failure. It marks what the user may want to revisit once they know more.

A long interview usually means the scope is too big. Say so and propose splitting it.

**Done when** every branch that affects the plan is answered, and the user can restate the biggest decisions in their own words.

## Plan

Write PLAN.md from `references/plan-template.md`. It starts with the risk tiers, so every agent reads the same definitions. Then it lists the slices in build order. Each slice must be runnable and demonstrable on its own, and small enough to build and verify in one sitting.

For each slice, write in plain words what the user needs to know before it is built: what it adds, why it's needed, what they'll see, and what they'll learn. Leave implementation detail for the slice file, because it goes stale as soon as building starts.

Propose a depth and a risk for each slice, with a one-line reason for each.

- **Depth** is either:
  - `core`: the slice uses the key concepts, and the user should be able to explain it; or
  - `black box`: config, boilerplate or glue, where knowing what it does is enough.

  Depth depends on things only the user knows: whether they'll be asked about it, whether they'll maintain it, and what they know already. That makes it their call; ask if you can't tell.
- **Risk** is low, medium or high. Judge it by what breaks if the slice is wrong, not by how hard it looks.

Walk the user through the plan briefly, phase by phase, and let them change anything. Building starts only after they approve. Once they have, update the "expected" section of MAP.md to match the plan.

## Where it goes

Write the files in the user's language, keeping technical terms in English. Save to `docs/tandem/` when you are inside a tandem project or when `tandem:ride` called this skill. Otherwise, ask once whether to save the plan there or keep it in the conversation.

## Reopening a decision

This applies when you are called mid-project because the plan turned out wrong.
1. Interview only on the affected decision.
2. Update DECISIONS.md. Keep the old entry, marked as superseded, with the reason.
3. Update the affected slices in PLAN.md.
4. Get the user's approval before building resumes.

---
name: drafting
description: "Settle the plan one decision at a time, with clear options and a recommended default."
when_to_use: "Use when the work needs a plan the user understands and agrees with: after orientation, when a discovery mid-project forces a decision to be revisited, or whenever the user wants to plan something they are not yet familiar with. Runs a structured interview, one decision at a time. Each question explains why the decision matters, sets out a few options and their trade-offs in plain terms, and recommends a default. Questions are chosen from what the user has shown or stated, never from assumptions about them. The result is a sequence of small steps that can each be run and shown on their own, reviewed with the user before any building begins. No time estimates are given. Typical requests: 'help me plan this', 'what decisions do we need to make first', 'let's revisit this approach'. To start building, use tandem:rolling."
argument-hint: "[what to plan or decide]"
---

# Drafting

The goal is a plan the user actually owns. They don't need to know the domain to own the decisions. They need each decision explained well enough to choose, and a sensible default when they can't.

## How to talk

Talk like a colleague who knows the field, in the user's language, reusing the GLOSSARY.md terms. Don't narrate how this workflow runs: no skill names, steps or statuses. The files you write in the user's project are theirs, not internals. When something the user may want is in a file rather than in your reply, say where it is. Where something is uncertain and it matters, say so in a plain sentence.

## Read the situation first

Nothing about the questions is fixed in advance. Before the first question, read OVERVIEW.md, GLOSSARY.md, LEDGER.md and DECISIONS.md, if they exist. After that, keep track as the answers come in; don't reread the files before every question.

For each question, use what you've read and everything the user has said so far. Work out what the plan still depends on, what the user already understands, and what they've told you they care about. Then ask about the most important thing that is still open.

Judge what the user understands only from the ledger and what they've said in this work, never from notes about them or their past projects.

- **Concepts the ledger shows they can explain:** use them freely.
- **A concept they don't have yet:** when a decision depends on it, teach just that concept inside the question, in a line or two with an example.
- **Things the user says they know:** take them as known, and don't check. If the user later asks about one, or an answer shows a gap, it isn't known yet. Explain it and record that.

## Interview

Ask about one decision per message, because several at once get shallow answers. Number the questions through the interview (Q1, Q2, …) so the user can reopen one by its number. Simple factual questions, such as a name or a platform, can go together.

For a decision with real trade-offs, give:
- why it matters, meaning what changes depending on the answer;
- two to four options, with their trade-offs in plain words;
- your recommendation and its reason, so that "use your recommendation" is always a valid answer.

Ask simple factual questions plainly. If a multiple-choice tool is available, use it and put the recommended option first.

When a question is too abstract to answer (a UI flow, a data shape, "which feels right"), show a concrete example or a tiny throwaway prototype first.

In an existing codebase, don't ask about decisions the code has already made; record them instead.

Raise practical matters (git, whether you may commit) when they become relevant, in plain words.

**Vague answers.** Don't fill a vague answer with your own guess.
- If an answer could mean two things, say in one line how you read it and let the user confirm.
- Otherwise, ask again with concrete options.
- "Up to you" (or similar) means: take your recommendation, and record it as a default.

**Record** each decision in DECISIONS.md with:
- the reason;
- the rejected options;
- the source: `user` (the user chose it, with a reason), `default` (the user took your recommendation), or `existing` (the code had already made it).

A long interview usually means the scope is too big. Say so and propose splitting it.

**Done when** every open question that affects the plan is answered, and the user can restate the biggest decisions correctly in their own words.

## Plan

Write PLAN.md from `references/plan-template.md`. List the slices in build order. Each slice must be runnable and demonstrable on its own, and small enough to finish in one sitting.

For each slice, write what the user should know before it is built, in plain words: what it adds, why it's needed, what they'll see, and what they'll learn.

Give no time estimates. They're unreliable and invite false precision. If the user asks for one, give a rough range and say plainly that it's a guess.

Set each slice's check and walkthrough levels yourself, using the definitions in the template, and write them on the slice's line with a short reason. They describe how the slice will be checked and explained, not the user, so word them that way. Don't read them out in chat; if the user asks, explain plainly.

Judge the walkthrough level from evidence: what the ledger shows, and what the user said about their goals, such as whether they'll present the work or maintain it. If you don't know their goal, ask about the goal itself. If the user asks for more or less explanation on a step, their choice wins.

In chat, walk the user through the plan briefly, phase by phase, and let them change anything. Building starts only after they approve. Then update the "expected" part of OVERVIEW.md to match.

## Where it goes

Write the files in the user's language. Save them in `docs/tandem/` when you are inside a tandem project or when `tandem:rolling` called this skill. Otherwise, ask once whether to save them there or keep everything in the conversation. If this creates `docs/tandem/`, say so once, in a sentence: where it is, what it holds, and that the user can read or edit it any time.

## Reopening a decision

When the plan turns out wrong mid-project:
1. Interview only on the affected decision.
2. Update DECISIONS.md. Keep the old entry, mark it superseded, and say why.
3. Update the affected slices.
4. Get approval before building resumes.

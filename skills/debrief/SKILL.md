---
name: debrief
description: Helps the user understand a piece of AI-made work before accepting it, then logs what they understood and what they left as debt. The user runs the work, predicts what happens, gets a short explanation, and answers a check question. Use after a verified tandem slice, or when the user asks to understand, walk through or debrief a recent change.
---

# Debrief

The goal is that the user can run the work, explain what it does and why, and knows where to look when it breaks. This should take a few minutes, not a lecture. Reading an explanation feels like understanding. Predicting and explaining is what actually builds it, so the user does some of the talking.

Talk in the user's language, using the GLOSSARY.md terms. Scale everything below to the work: a core slice with new concepts gets the full debrief, while a black-box tweak gets what it does and where to look.

## Prepare

Read the slice file for the depth, the risk and the verifier's report. Read LEDGER.md too. Outside a tandem slice, work from the change the user points to, or from the last commit.

For a core slice with a sizeable diff, spawn `tandem:explainer` (when subagents are available) for a teaching brief, and save it in the slice file. Otherwise, read the diff yourself.

Use the ledger to pitch the questions. Ask fewer about concepts the user already explains well, and more about ones that are new and core.

## Run

Give the user exact steps to run or see the result, and wait for them to say what they saw. If they can't run it, fix that first: someone who can't run the work can't check it.

## Predict (core slices)

Before explaining, ask one question about what will happen in a concrete case. A wrong guess is useful, because it shows where to aim the explanation.

## Explain, and audit as you go

Keep it short and concrete:
- what changed, from the user's side;
- one real input followed through the code, naming the files and functions in order;
- why this approach rather than the obvious alternative, citing DECISIONS.md;
- where to look when it breaks;
- what the verifier checked, and what nobody checked.

Explaining to a newcomer is also a review. Sometimes you reach a line or a choice you can't justify from the code, the criteria or DECISIONS.md. Don't smooth it over: say so plainly. In a tandem slice, treat it as a finding that reopens the slice, unless the user decides it's fine. An honest "I can't explain why this is here" is worth more than a fluent guess.

## Check

Ask about two questions for a core slice and one for a black-box slice, one question per message. Prefer questions the explanation didn't answer directly:
- **change**: "to add Y, which file changes?"
- **break**: "what breaks if we remove this?"
- **why**: "why is Z needed here?"

On a wrong answer, explain the gap with an example, then ask one follow-up on the same point. If the user is stuck, offer multiple choice. Keep the options of similar length and vary the position of the right one.

If an explanation doesn't land twice, switch approach. `references/teaching-moves.md` lists approaches by what went wrong. If it still doesn't land, offer to log the point as debt and move on: pushing further tends to frustrate more than it teaches, and `tandem:drill` can come back to it later.

For core slices, offer a hands-on step; never require it. Leave one small piece of the key logic as `TODO(human)` with hints, then review what they write.

## Accept or log debt

The user may accept without passing the check; it's their project. Record what they don't understand yet as debt, with why it matters, so the gap stays known rather than silent.

## Record

Update LEDGER.md. If it doesn't exist, create it from `references/ledger-template.md`.
- Move a concept's status only on the user's own words or work.
- Note the evidence in a few words.
- Add debt items, and the user's questions word for word.

In the slice file, note whether it was accepted or accepted with debt, and what was skipped.

Outside a tandem project, ask once before creating any files. If the user declines, keep the record in the conversation.

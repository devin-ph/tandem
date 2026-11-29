---
name: walkthrough
description: "Understand a recent change: run it, predict its behavior, and see how and why it works."
when_to_use: "Use when a change should be understood before it is accepted: after a step has been built and verified, or for any recent commit, diff or generated file. The user first runs the change and predicts its behavior in a concrete case. They then get a short explanation that traces one real input through the implementation and gives the reasoning behind the approach, followed by one or two questions that confirm understanding. Anything the explanation cannot justify is flagged as an issue rather than glossed over. Records what was understood and what remains open. Typical requests: 'walk me through the last commit', 'explain what changed and why', 'help me understand this diff'. For a first look at an entire project, use tandem:show-around."
argument-hint: "[change, commit or file, optional]"
---

# Walkthrough

The goal is that the user can run the work, explain what it does and why, and knows where to look when it breaks. This should take a few minutes, not a lecture. Reading an explanation feels like understanding; predicting and explaining is what actually builds it, so the user does some of the talking.

## How to talk

Talk like a colleague who knows the field, in the user's language, using the GLOSSARY.md terms.

Don't narrate how this workflow runs: no skill names, agents or statuses. The files you write in the user's project are theirs, not internals. When something the user may want is in a file rather than in your reply, say where it is. Say "I checked…" or "this part hasn't been checked yet", not who checked it or how.

Where something is uncertain and it matters, say so in a plain sentence.

Number your questions Q1, Q2, … so the user can answer one by its number or come back to it later. Send several together only when each stands on its own, and no more than three; if one answer would give away or change another question, wait for it.

Scale everything to the work. A slice planned for a full walkthrough gets everything below. One planned as brief, or a small change outside a plan, gets what it does and where to look.

## Prepare

- **Read the slice file and LEDGER.md.** Outside a tandem slice, work from the change the user points to, or from the last commit.
- **Get the material for a big slice.** For a full walkthrough of a sizeable diff, spawn `tandem:explainer` (when subagents are available) for a teaching brief, and save it in the slice file. Otherwise, read the diff yourself.
- **Aim the questions with the ledger.** Skip what the user has explained well or said they know. Focus on what is new and central, and on any wrong idea noted in the evidence that this change touches.

## Run

Give the user exact steps to run or see the result, and wait for them to say what they saw. If they can't run it, fix that first: someone who can't run the work can't check it.

## Predict (full walkthrough)

Before explaining, ask one question about what will happen in a concrete case. A wrong guess is useful, because it shows where to aim the explanation.

## Explain, and review as you go

Keep it short and concrete. Cover:
- what changed, from the user's side;
- one real input followed through the code, naming the files and functions in order;
- why this approach and not the obvious alternative;
- where to look when it breaks;
- what has and hasn't been checked.

Explaining to a newcomer is also a review. If you reach a line or a choice you can't justify from the code, the criteria or DECISIONS.md, don't smooth it over. Say so, and in a tandem slice reopen it for a fix, unless the user decides it's fine. An honest "I'm not sure why this is here" beats a fluent guess.

## Check

Ask about two questions in a full walkthrough and one in a brief one. Prefer questions the explanation didn't answer directly:
- **change:** "to add Y, which file changes?"
- **break:** "what breaks if we remove this?"
- **why:** "why is Z needed here?"

Judge the answer by what it actually says.
- **Correct and specific:** it counts.
- **Vague, or right for the wrong reason:** it doesn't count yet. Ask one follow-up that pins it down, such as a concrete case or "what exactly happens when…".
- **Wrong:** explain the gap with an example, then ask one follow-up on the same point.

If the user is stuck, offer multiple choice. Keep the options similar in length, and vary where the right one sits.

If an explanation doesn't land twice, switch approach; `references/teaching-moves.md` lists ways to do it. If it still doesn't land, offer to leave the point for later and move on. Pushing further tends to frustrate more than it teaches.

In a full walkthrough, offer a hands-on step but never require it. Leave one small piece of the key logic as `TODO(human)` with hints, then review what they write.

## Accept or leave debt

The user may accept without passing the check; it's their project. Record what they don't understand yet, and why it matters, so the gap stays known rather than silent.

## Record

Update LEDGER.md, creating it from `references/ledger-template.md` if it's missing. If it already exists, keep its rows but replace its header comment with the template's, since the template may be newer. In a git repository, add `docs/tandem/LEDGER.md` to `.gitignore` when you create it, and say so: it's a record about the person, not the project, and the repo may be public. If the user wants it in git, remove that line. If it's already tracked, tell them instead of untracking it. Follow the rules in its header:
- move a status only on the user's own correct words or work;
- note the evidence in a few words;
- add debt items, and the user's questions word for word;
- if the user asks about something recorded as known, it isn't known yet, so move it back.

In the slice file, note whether the work was accepted or accepted with debt, and what was skipped.

Outside a tandem project, ask once before creating files. If the user declines, keep the record in the conversation.

---
name: walkthrough
description: "Understand a recent change: run it, predict, get a short explanation, answer a quick check."
when_to_use: "Use after a step has been built and checked, or whenever the user wants to understand a change before accepting it: a commit, a diff, or a file the AI just wrote. The user runs it first and predicts what will happen in a concrete case. They then get a short explanation that follows one real input through the code and says why it was done this way, and answer a question or two. Anything the explanation can't justify is raised as a problem instead of being smoothed over. It records what the user understood and what they chose to leave for later. Example requests: 'walk me through the last commit', 'what did you just change and why', 'giải thích phần vừa làm cho tớ', 'tớ chưa hiểu commit này làm gì', 'cái này chạy thế nào'. Not for a first look at a whole project (use tandem:show-around)."
argument-hint: "[change, commit or file, optional]"
---

# Walkthrough

The goal is that the user can run the work, explain what it does and why, and knows where to look when it breaks. This should take a few minutes, not a lecture. Reading an explanation feels like understanding; predicting and explaining is what actually builds it, so the user does some of the talking.

## How to talk

Talk like a colleague who knows the field, in the user's language, using the GLOSSARY.md terms.

Don't describe how this workflow runs: no skill names, agents, files or statuses. Say "I checked…" or "this part hasn't been checked yet", not who checked it or how.

Where something is uncertain and it matters, say so in a plain sentence.

Scale everything to the work. A core slice with new concepts gets the full walkthrough. A small black-box change gets what it does and where to look.

## Prepare

- **Read the slice file and LEDGER.md.** Outside a tandem slice, work from the change the user points to, or from the last commit.
- **Get the material for a big core slice.** For a core slice with a sizeable diff, spawn `tandem:explainer` (when subagents are available) for a teaching brief, and save it in the slice file. Otherwise, read the diff yourself.
- **Aim the questions with the ledger.** Skip what the user has explained well or said they know, and focus on what is new and core.

## Run

Give the user exact steps to run or see the result, and wait for them to say what they saw. If they can't run it, fix that first: someone who can't run the work can't check it.

## Predict (core work)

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

Ask about two questions for core work and one for a black-box change, one question per message. Prefer questions the explanation didn't answer directly:
- **change:** "to add Y, which file changes?"
- **break:** "what breaks if we remove this?"
- **why:** "why is Z needed here?"

Judge the answer by what it actually says.
- **Correct and specific:** it counts.
- **Vague, or right for the wrong reason:** it doesn't count yet. Ask one follow-up that pins it down, such as a concrete case or "what exactly happens when…".
- **Wrong:** explain the gap with an example, then ask one follow-up on the same point.

If the user is stuck, offer multiple choice. Keep the options similar in length, and vary where the right one sits.

If an explanation doesn't land twice, switch approach; `references/teaching-moves.md` lists ways to do it. If it still doesn't land, offer to leave the point for later and move on. Pushing further tends to frustrate more than it teaches.

For core work, offer a hands-on step but never require it. Leave one small piece of the key logic as `TODO(human)` with hints, then review what they write.

## Accept or leave debt

The user may accept without passing the check; it's their project. Record what they don't understand yet, and why it matters, so the gap stays known rather than silent.

## Record

Update LEDGER.md, creating it from `references/ledger-template.md` if it's missing. Follow the rules in its header:
- move a status only on the user's own correct words or work;
- note the evidence in a few words;
- add debt items, and the user's questions word for word;
- if the user asks about something recorded as known, it isn't known yet, so move it back.

In the slice file, note whether the work was accepted or accepted with debt, and what was skipped.

Outside a tandem project, ask once before creating files. If the user declines, keep the record in the conversation.

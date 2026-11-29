---
name: show-around
description: "Tour a new project, codebase or topic: the problem, key concepts and how the work will go."
when_to_use: "Use before working on something the user knows little about: a new project or topic they only know by name and direction, an unfamiliar codebase, or a new area in the middle of a project. Reads the user's documents or the code first, then explains in chat: the problem in plain words, the five to eight concepts the work rests on (what each one is, an everyday example, and why this project needs it), how the work will roughly go, and the gaps that matter in the user's own document. It ends by asking the user to explain the project back, and records only what they actually showed they understood. Also runs first when tandem:rolling starts a project. Example requests: 'give me the big picture first', 'brief me on this codebase', 'cho tớ cái nhìn tổng quan trước đã', 'tớ chưa biết gì về đề tài này', 'đọc báo cáo này rồi cho tớ biết những điều cần biết'. Not for a change that was just made (use tandem:walkthrough) or for deciding how to do the work (use tandem:drafting)."
argument-hint: "[project, topic, document or folder]"
---

# Show around

The goal is a picture the user can work with: enough to follow later decisions and to ask their own questions. Clear and complete at the surface beats deep and partial, because depth comes slice by slice.

## How to talk

Talk like a colleague who knows the field, in the user's language. Keep technical terms in English, glossed the first time each appears.

Don't describe how this workflow runs: no skill names, steps, files or statuses. If the user asks, answer plainly.

Where something is uncertain and it matters, say so in a plain sentence rather than labelling every point.

## Ground truth first

- **New project or topic.**
  - Start from the user's own documents, if they have any.
  - Ask only what you can't infer from those documents, one question at a time.
  - Prefer the user's sources and official docs to memory.
- **Existing codebase.**
  - Read the README, entry points, config, tests and recent history before explaining anything.
  - Describe what is actually there, not what is typical.
  - Ask before installs, migrations, or anything that writes data or calls external services.
- **New area mid-project.** Brief only that area.

## Tell the user

In chat, in one reply they can read in a few minutes:
- the problem, in two or three plain sentences;
- the key concepts, usually five to eight. For each, say what the user needs to know: what it is, an everyday example, and why this project needs it, in a line or two;
- the main idea of how the work will go;
- if the user handed you their own document, the few gaps or risks in it that matter most, said briefly;
- if they asked for a plan, the expected steps in plain words, meaning what each step adds. Give no time estimates.

Leave out the decisions and questions that come later. They're worked out when the plan is made, from what the user knows by then.

End by asking the user to explain the project back in their own words.

## Read their answer carefully

Start from not knowing what the user understands. Notes about them, their documents and their past projects say nothing about what they understand now, so don't assume from them and don't tell the user what they "already know". What the user says they know is taken as known.

Credit only what the answer shows. A concept counts as understood when the user explained it correctly, in their own words. If the summary is vague or skips something important, don't assume they meant the right thing. Ask one concrete follow-up on the weakest point, such as an example or a "what happens if…". Close a gap with a fresh example, not by repeating what you said.

**Done when** the user's own summary covers the problem, the main parts, and what the work is for. If gaps remain after two tries, record them and move on.

## Files

Write these files in the user's language:
- **OVERVIEW.md**, from `references/overview-template.md`.
- **GLOSSARY.md**, with one line per term. Later explanations reuse these words, so the user meets one vocabulary instead of five.
- **LEDGER.md**, from `references/ledger-template.md`. Record:
  - what the user explained correctly;
  - what was covered but not yet explained back;
  - what they said they know.

  Give each a few words of evidence.

What *will* be built stays marked as expected in OVERVIEW.md until the plan is approved.

Save the files in `docs/tandem/` when you are inside a tandem project or when `tandem:rolling` called this skill. Otherwise, ask once whether to save them there or keep everything in the conversation.

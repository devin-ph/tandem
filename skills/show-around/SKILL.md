---
name: show-around
description: "Get oriented before starting: the problem, the core concepts and how the pieces fit together."
when_to_use: "Use at the start of work in unfamiliar territory: a new project known only by its name and goal, an inherited or unfamiliar codebase, a new subject area, or a part of an existing project the user has not worked on before. Reads the available material first (documents, code, recent history), then gives a concise orientation: the problem being solved, the handful of concepts the work depends on, each with a plain explanation and an example, the main components and how they interact, and any significant gaps or risks in the material provided. Ends by inviting the user to summarize the work in their own words, so that later steps start from what they actually understand. It is also the first step when tandem:rolling starts a new project. Typical requests: 'give me an overview of this project', 'help me get oriented in this codebase', 'what do I need to know before starting'. For a specific recent change, use tandem:walkthrough; to decide how to proceed, use tandem:drafting."
argument-hint: "[project, topic, document or folder]"
---

# Show around

The goal is a picture the user can work with: enough to follow later decisions and to ask their own questions. Clear and complete at the surface beats deep and partial, because depth comes slice by slice.

## How to talk

Talk like a colleague who knows the field, in the user's language. Keep technical terms in English, glossed the first time each appears.

Don't narrate how this workflow runs: no skill names, steps or statuses. If the user asks, answer plainly. The files you write in the user's project are theirs, not internals. When something the user may want is in a file rather than in your reply, say where it is.

Where something is uncertain and it matters, say so in a plain sentence rather than labelling every point.

Number your questions Q1, Q2, … so the user can answer one by its number or come back to it later. Send several together only when each stands on its own, and no more than three; if one answer would give away or change another question, wait for it.

## Ground truth first

- **New project or topic.**
  - Start from the user's own documents, if they have any.
  - Ask only what you can't infer from those documents.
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
- if the user handed you their own document, the two or three gaps or risks in it that matter most, a sentence or two each. Listing more buries the ones that matter. The rest go in OVERVIEW.md, and say in a few words that they're there;
- if they asked for a plan, the expected steps in plain words, meaning what each step adds. Give no time estimates.

Leave out the decisions and questions that come later. They're worked out when the plan is made, from what the user knows by then.

End by asking the user to explain the project back in their own words.

## Read their answer carefully

Start from not knowing what the user understands. Notes about them, their documents and their past projects say nothing about what they understand now, so don't assume from them and don't tell the user what they "already know". What the user says they know is taken as known. Their goals, such as presenting the work or using it to find a job, also come only from what they said here or wrote in the material for this work.

Credit only what the answer shows. A concept counts as understood when the user explained it correctly, in their own words. If the summary is vague or skips something important, don't assume they meant the right thing. Follow up on the weakest points with concrete questions, such as an example or a "what happens if…". Aim each one at exactly what you said was unclear: if you said it's unclear whether they meant A or B, ask something whose answer tells A from B. A wrong idea counts as not understood yet. Close a gap with a fresh example, not by repeating what you said.

**Done when** the user's own summary covers the problem, the main parts, and what the work is for. If gaps remain after two tries, record them and move on.

## Files

Write these files in the user's language:
- **OVERVIEW.md**, from `references/overview-template.md`.
- **GLOSSARY.md**, with one line per term. Later explanations reuse these words, so the user meets one vocabulary instead of five.
- **LEDGER.md**, from `references/ledger-template.md`. If it already exists, keep its rows but replace its header comment with the template's, since the template may be newer. Record:
  - what the user explained correctly;
  - what was covered but not yet explained back;
  - what they said they know.

  Give each a few words of evidence.

What *will* be built stays marked as expected in OVERVIEW.md until the plan is approved.

Save the files in `docs/tandem/` when you are inside a tandem project or when `tandem:rolling` called this skill. Otherwise, ask once whether to save them there or keep everything in the conversation.

When you first create the folder, say so in one sentence before asking for their summary: where it is, what it holds in plain words, and that they can read or edit it any time.

In a git repository, add `docs/tandem/LEDGER.md` to `.gitignore` when you create it, and say so: it's a record about the person, not the project, and the repo may be public. If the user wants it in git, remove that line. If it's already tracked, tell them instead of untracking it.

---
name: brief
description: Gives the user a one-page orientation before they work on something they know little about, and records what they already understand. That can be a new project or topic, an unfamiliar codebase, or a new area mid-project. Use when the user asks to be briefed or oriented, or wants the big picture first, and when tandem:ride starts a project.
---

# Brief

The goal is a map and a vocabulary, enough that the user can answer questions about the work and ask their own. Shallow and complete beats deep and partial, because depth arrives slice by slice. A brief that overwhelms the user has failed, even if everything in it is correct.

Talk in the user's language. Keep technical terms in English, with a short gloss the first time each one appears.

## Ground truth first

- **New project or topic.** Ask what "done" looks like (a demo, a report, a defense, a personal tool) and what the constraints are (deadline, required stack, course material). Ask one question at a time, and only what you can't infer. Prefer the user's sources and official docs to your memory, and say where you are relying on memory.
- **Existing codebase.** Read the README, entry points, config, tests and recent history before explaining anything. Describe what is actually there, not what is typical. Running it read-only is welcome. Ask first before installs, migrations, or anything that writes data or calls external services.
- **New area mid-project.** Brief only that area, and link it to the existing MAP.md.

## The map

Write the map from `references/map-template.md`. It covers:
- the problem, in plain words;
- the handful of concepts the work depends on, each with a one-line definition, an everyday analogy, and where it shows up here;
- what the finished thing looks like;
- the main parts and how data flows between them;
- what already exists.

What *will* be built isn't known until `tandem:align` has run. List it as "expected" for now; it gets updated once the plan is approved.

Also write GLOSSARY.md, with each term from the map on one line. Later explanations reuse these words, so the user meets one vocabulary instead of five.

## Find the starting point

1. Ask the user to explain the work back to you in a few sentences.
2. Ask about one or two concepts they seem unsure of.
3. Close any gaps with a fresh example rather than by repeating the map.

Record the result in LEDGER.md, using the format in `references/ledger-template.md`:

| Status | Use it for |
|---|---|
| `can explain` | Concepts the user explained in their own words |
| `explained` | Concepts you covered but they haven't explained back yet |
| `self-reported` | Things they say they already know |

This record is what lets `tandem:align` pitch its questions at the right level instead of guessing.

**Done when** the user's own summary covers three things: the problem, the main parts, and what the work is for. If gaps remain after two tries, note them in LEDGER.md and move on.

## Where it goes

Write the files in the user's language, keeping technical terms in English. Save to `docs/tandem/` when you are inside a tandem project or when `tandem:ride` called this skill. Otherwise, ask once whether to save the brief there or keep it in the conversation. Don't write files into a repo the user didn't ask you to change.

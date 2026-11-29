# tandem

Build with AI without falling behind.

AI can plan, build and test faster than you can follow. If you just watch and approve, you end up with **comprehension debt**: work that runs, that you can't explain, and that you can't fix. tandem gives the building to the AI and keeps two things with you: **the decisions** and **the understanding**. Both are backed by evidence: the work is checked by an agent that didn't build it, and your understanding is recorded from your own explanations.

## The flow

```
show-around  →  drafting  →  rolling  ──►  each step: tests first → build → verify → walkthrough
(big picture)   (the plan)   (the loop)                                                  │
                               ▲                                                          │
                               └──────────────────────── pop-quiz (review, rehearse) ◄────┘
```

| Skill | What it does | You can say |
|---|---|---|
| `/tandem:show-around` | Gives you the big picture before you start: the problem, the key ideas and what each means for you | "show me around this codebase first" |
| `/tandem:drafting` | Drafts and settles the plan with you, one decision at a time, each with options and a recommended default | "help me plan this, one question at a time" |
| `/tandem:rolling` | Starts or continues the project. It works out what comes next and runs the build loop | `/tandem:rolling build the login page` |
| `/tandem:walkthrough` | Walks you through a change before you accept it: run it, predict, get a short explanation, answer a check | "walk me through the last commit" |
| `/tandem:pop-quiz` | Asks a few questions on earlier work: a warm-up, a pass over weak spots, or a tougher round of reviewer-style questions | "quiz me on this project" |

`rolling` runs only when you call it, so it never takes over unrelated work. The other four skills are also used by `rolling`, and each one works on its own. Every skill has a short description for the `/` menu and a longer `when_to_use` that tells Claude when it fits, with typical example requests.

## Agents

| Agent | Role | Tools |
|---|---|---|
| `tandem:builder` | Implements one slice from its slice file | Read, Edit, Write, Bash, Grep, Glob |
| `tandem:test-writer` | Writes tests from the acceptance criteria before the build, for slices with standard or thorough checks | Read, Write, Edit, Bash, Grep, Glob |
| `tandem:verifier` | Checks the slice on the real artifact and reruns the whole suite. It never sees the builder's report. | Read, Grep, Glob, Bash (no edit tools) |
| `tandem:explainer` | Drafts a teaching brief from the diff, including anything it couldn't justify | Read, Grep, Glob, Bash (read-only use) |

The main thread orchestrates and teaches: it holds the conversation and asks you the questions, which subagents can't do. Restricting the verifier's tools reduces risk without guaranteeing anything, since Bash can still write. Its instructions forbid changes too.

## State

Everything lives in `docs/tandem/` inside your project. The folder belongs to the workflow, so your own docs stay untouched, and any fresh session or agent can pick up from the files. You don't need to open them, since everything you need to read comes to you in chat, but they're yours to read or edit any time. `LEDGER.md` is kept out of git by default, because it's about you rather than the project.

| File | Written by | Holds |
|---|---|---|
| `OVERVIEW.md` | show-around | Problem, core concepts, parts and flow, what exists |
| `GLOSSARY.md` | show-around, updated as you go | One vocabulary for the whole project |
| `DECISIONS.md` | drafting | Each decision, its reason, rejected options, and whether it was yours, a default, or already in the code |
| `PLAN.md` | drafting | The slices in plain words, each with one line on how it will be checked and explained (not read out in chat) |
| `slices/NN-*.md` | rolling | Each step's brief, tests, builder and verifier reports, and walkthrough notes |
| `LEDGER.md` | show-around, walkthrough, pop-quiz | What you understand (with evidence), your comprehension debt, your questions |

## Design notes

- **Few commitments, many defaults.** Four things always hold:
  - done needs independent evidence;
  - pre-written tests are the requirement;
  - nothing irreversible happens without asking;
  - your understanding is judged only from your own responses (what you explain, predict, write, ask, or say you know), never from notes about you or your past projects. What you say you know is taken as known, until you ask about it again.

  Everything else is a default the agent adapts to the situation.
- **No machinery in the conversation.** Replies talk about your project, not about skills, steps or agents. You're told once where the files are, and anything changed in your project is said in a line. Uncertainty is said in plain words where it matters, not stamped on every point.
- **Questions are chosen in the moment.** Nothing is scripted ahead: each question comes from what you've shown you understand and what you've said you care about.
- **No time estimates.** Plans say what each step adds, not how many weeks it takes.
- **Reasons, not rules.** Every instruction carries its purpose, so the agent can make the right call in cases the text never mentions.
- **Ceremony scales with stakes.** A typo is not a slice. A slice with light checks gets a builder and a quick check. One with thorough checks gets tests first, edge cases and your review of the plan.
- **One question for unclear cases.** *What will the user understand after this step, and what evidence shows the work is done?*

## Install

This folder is both the plugin and its own marketplace (`.claude-plugin/marketplace.json`), so it installs the same way from GitHub or from disk.

From GitHub, in Claude Code 2.1.275 or later:

```
/plugin install tandem --marketplace devin-ph/tandem
```

On older versions, add the marketplace first:

```
/plugin marketplace add devin-ph/tandem
/plugin install tandem@tandem
```

From a local folder, with no repo needed:

```bash
claude plugin marketplace add path/to/tandem
claude plugin install tandem@tandem
```

To try it for one session without installing:

```bash
claude --plugin-dir path/to/tandem
```

A local install reads the folder itself, so your edits apply from the next session. A GitHub install picks up new commits after `/plugin marketplace update tandem`.

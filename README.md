# tandem

Build with AI without falling behind.

AI can plan, build and test faster than you can follow. If you just watch and approve, you end up with **comprehension debt**: work that runs, that you can't explain, and that you can't fix. tandem gives the building to the AI and keeps two things with you: **the decisions** and **the understanding**. Both are backed by evidence: the work is checked by an agent that didn't build it, and your understanding is recorded from your own explanations.

## The flow

```
brief  →  align  →  ride  ──►  slice: test-first → build → verify → debrief
(map)     (plan)    (loop)                                              │
                      ▲                                                 │
                      └──────────────────── drill (review, rehearse) ◄──┘
```

| Skill | Use it to | You can say |
|---|---|---|
| `/tandem:brief` | Get the big picture before you start: the problem, the key ideas and what each means for you | "brief me on this codebase first" |
| `/tandem:align` | Be interviewed one decision at a time, with options and a recommended default, then get a slice plan | "help me plan this, ask me one question at a time" |
| `/tandem:ride` | Start or resume a project. It routes to the other skills and runs the slice loop. | `/tandem:ride build the login page` |
| `/tandem:debrief` | Understand a change before accepting it: run it, predict, get a short explanation, answer a check | "walk me through the last commit" |
| `/tandem:drill` | Warm up at the start of a session, pay down debt, or rehearse a defense with the AI as examiner | "drill me, I defend next week" |

`ride` runs only when you call it, so it never takes over unrelated work. The other four skills are also used by `ride`, and each one works on its own.

## Agents

| Agent | Role | Tools |
|---|---|---|
| `tandem:builder` | Implements one slice from its slice file | Read, Edit, Write, Bash, Grep, Glob |
| `tandem:test-writer` | Writes tests from the acceptance criteria before the build, for medium and high risk | Read, Write, Edit, Bash, Grep, Glob |
| `tandem:verifier` | Checks the slice on the real artifact and reruns the whole suite. It never sees the builder's report. | Read, Grep, Glob, Bash (no edit tools) |
| `tandem:explainer` | Drafts a teaching brief from the diff, including anything it couldn't justify | Read, Grep, Glob, Bash (read-only use) |

The main thread orchestrates and teaches: it holds the conversation and asks you the questions, which subagents can't do. Restricting the verifier's tools reduces risk without guaranteeing anything, since Bash can still write. Its instructions forbid changes too.

## State

Everything lives in `docs/tandem/` inside your project. The folder belongs to the workflow, so your own docs stay untouched, and any fresh session or agent can pick up from the files. You don't need to open them: everything you need to read comes to you in chat.

| File | Written by | Holds |
|---|---|---|
| `OVERVIEW.md` | brief | Problem, core concepts, parts and flow, what exists |
| `GLOSSARY.md` | brief, updated as you go | One vocabulary for the whole project |
| `DECISIONS.md` | align | Each decision, its reason, rejected options, and whether it was yours, a default, or already in the code |
| `PLAN.md` | align | The slices in plain words, with the agent-only notes (depth, risk) kept in hidden comments |
| `slices/NN-*.md` | ride | Each slice's brief, test, builder, verifier and debrief reports |
| `LEDGER.md` | brief, debrief, drill | What you understand (with evidence), your comprehension debt, your questions |

## Design notes

- **Few commitments, many defaults.** Four things always hold:
  - done needs independent evidence;
  - pre-written tests are the requirement;
  - nothing irreversible happens without asking;
  - your understanding is judged only from your own responses (what you explain, predict, write, ask, or say you know), never from notes about you or your past projects. What you say you know is taken as known, until you ask about it again.

  Everything else is a default the agent adapts to the situation.
- **No machinery in the conversation.** Replies talk about your project, not about skills, steps, agents or files. Uncertainty is said in plain words where it matters, not stamped on every point.
- **Questions are chosen in the moment.** Nothing is scripted ahead: each question comes from what you've shown you understand and what you've said you care about.
- **No time estimates.** Plans say what each step adds, not how many weeks it takes.
- **Reasons, not rules.** Every instruction carries its purpose, so the agent can make the right call in cases the text never mentions.
- **Ceremony scales with stakes.** A typo is not a slice. A low-risk slice gets a builder and a quick check. A high-risk one gets tests first, edge cases and your review of the plan.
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

## Evals

`evals/` holds five scenario cases:
- a typo inside a tandem project, where `ride` should skip the full loop;
- a brief on a topic you know nothing about;
- the first question of an interview;
- a debrief outside a tandem project, which should ask before creating files;
- a defense rehearsal grounded in the project's real decisions.

Run them on your own machine and credentials:

```bash
claude plugin eval path/to/tandem --scaffold \
  --allow-tools Bash Write Edit --runs 1
```

`--scaffold` runs each case's `setup.sh`, which creates a throwaway git repo. Read those scripts before you trust them. Drop `--runs 1` to get the default three runs per case, compared against a run without the plugin.

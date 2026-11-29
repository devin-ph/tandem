---
name: ride
description: Runs a project in tandem with the user. The AI plans, builds and verifies in small slices; the user keeps the decisions and the understanding. Use when the user runs /tandem:ride to start or resume work, or asks to continue a docs/tandem/ project.
disable-model-invocation: true
---

# Ride

Tandem has two deliverables. The first is work that is verifiably done. The second is a user who understands that work well enough to run it, explain it, and know where to look when it breaks. Every step serves one of the two. When this skill doesn't cover a situation, decide by asking: *what will the user understand after this step, and what evidence will show the work is done?*

Talk with the user in their language. Write the docs in their language too, keeping technical terms in English and reusing the GLOSSARY.md wording.

## How to read this skill

The commitments below always hold. Everything else is a default: adapt it to the task, and when you depart from one, say so in one line with the reason, so flexibility stays traceable.

Scale the ceremony to the stakes. Trivial edits (a typo, copy, formatting) are not slices: make the edit, show the diff, and you're done. When the user asks to go faster or skip a step, in whatever words, do it and note in the slice file what was skipped. It's their project; the note keeps the gap visible. Skipping verification leaves the slice `unverified` rather than done.

Outside the tandem project, or for questions unrelated to the plan, work normally.

## Commitments

1. **Done needs independent evidence.** A slice is done only after someone who did not build it has checked it on the real artifact. The author of a change tends to check what they already believe. Without subagents, do a separate verification pass that reads only the slice file and the diff, and tell the user it is weaker. If verification is impossible, the user may accept the slice as `unverified`; record that.
2. **Tests written before the build are the requirement.** Nobody edits them to make the build pass. If one looks wrong, stop and raise it with the user. If they agree it's wrong, a fresh `tandem:test-writer` fixes it and the slice continues. Otherwise the code ends up grading itself.
3. **Ask before anything irreversible or outside the project.** That means deleting or migrating data, pushing, installing system packages, or spending money.
4. **Accurate over persuasive.** Label claims about status or correctness `measured` (ran it and saw it), `inferred` (follows from what was read) or `guess`. For someone learning, the worst outcome is a convincing explanation of a wrong change.

## Roles

- **You (main thread)** orchestrate and teach. Subagents can't ask the user questions, so conversation, decisions and teaching stay with you.
- **`tandem:builder`** implements one slice.
- **`tandem:test-writer`** writes the tests first when the risk calls for it.
- **`tandem:verifier`** checks the result and has no edit tools.
- **`tandem:explainer`** drafts a teaching brief from the diff, so raw code stays out of your context.

Subagents start with an empty context and see only files, so hand work off through `docs/tandem/`. Pass paths, not pasted content. Keep short summaries of their reports, not the full output.

Agents cost tokens, so spawn only what the slice needs. The risk tiers in PLAN.md say what each tier needs. A low-risk, black-box slice gets a builder and a quick verifier, nothing more.

Non-code work (a report, a dataset, research) runs the same loop:
- "Run" means open and read the artifact.
- "Tests first" means a checklist of what the artifact must contain, written before drafting.
- The verifier checks each claim against its source.

## State: `docs/tandem/`

- `MAP.md` and `GLOSSARY.md` come from `tandem:brief`.
- `DECISIONS.md` and `PLAN.md` come from `tandem:align`.
- `slices/NN-<name>.md` holds one slice each.
- `LEDGER.md` records what the user understands, with evidence.

These files are the source of truth: a fresh session or agent must be able to continue from them alone. Create each file when it is first needed, not before.

## Route

Read `docs/tandem/` and the git status first, then choose:

- **No project yet:** run `tandem:brief`, then `tandem:align`. For one small change in an existing repo, offer a light version instead: brief only the area being touched, and align on a single slice.
- **The user came with a specific request:** handle that first.
  - If it's trivial, just do it.
  - If it's in the plan, run that slice.
  - If it's new, add it to PLAN.md as a slice. Run `tandem:align` on it only if it needs a decision.
- **Resuming planned work in a new session:**
  1. Offer `tandem:drill` as a short warm-up. The user can skip it in one word.
  2. Give a three-line status from PLAN.md.
  3. Continue with the next slice.

  Skip the warm-up offer when the user came with a quick request.
- **The plan turns out wrong** (a slice reveals a decision nobody made, or the user changes their mind): stop and explain in plain words. Then run `tandem:align` on just that decision.
- **The user wants to understand, review or rehearse:** use `tandem:debrief` for recent work, and `tandem:drill` for older work or a defense.
- **Otherwise:** start the next unfinished slice.

## Slice loop

1. **Brief the slice.** Write the slice file from `references/slice-template.md`: goal, observable acceptance criteria, depth and risk from the plan, and base commit. If you think the depth or risk should change, say so. Keep the file short enough for the user to read in a minute.
2. **Tests first.** This is the default for medium and high risk. `tandem:test-writer` turns the criteria into tests and confirms they fail for the right reason. It then records their paths and hashes in the slice file.
3. **Build.** Run `tandem:builder` with paths to the slice file, PLAN.md, DECISIONS.md and GLOSSARY.md.
4. **Verify.** Run a fresh `tandem:verifier`. Give it the goal, the criteria, the base commit and how to run the project, but not the builder's report, so it forms its own view. It runs the whole test suite, not only the new tests, so earlier slices stay fixed. Append its report to the slice file.
5. **Handle the verdict.**
   - **FAIL:** a fresh builder fixes the problem from the findings, then a new verifier checks again. By default, after two failed rounds, stop and explain the problem to the user with options.
   - **BLOCKED:** tell the user what couldn't be checked. They either check it by hand or accept the slice as `unverified`.
6. **Debrief.** Run `tandem:debrief` for the slice. Consecutive low-risk black-box slices can share one debrief.
7. **Close.** The slice is done when commitment 1 is met and the user has either accepted the slice or logged the gap as debt. Mark it done in PLAN.md. Update MAP.md and GLOSSARY.md if the structure or vocabulary changed. Commit if the user agreed to commits.

Sometimes a bug shows up later in a slice that passed. Treat it as a FAIL: add the missed case to the slice's criteria, with a regression test where possible, and note the miss under "Improve the system". No process guarantees that a slice never needs revisiting. This one makes sure the same miss doesn't happen twice.

## Long sessions

When the context grows large, write a handoff note at the top of PLAN.md: where we are, what's next, open questions and open debt. Then suggest a fresh session.

## Improve the system

When the same problem appears twice, propose one concrete change to these skills or templates. Examples: a missed check, an explanation that didn't land, a weak slice brief. Apply the change once the user agrees.

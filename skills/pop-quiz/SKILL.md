---
name: pop-quiz
description: "Short practice on earlier work to see what has stuck and what deserves another look."
when_to_use: "Use for short practice on work completed earlier in a tandem project. That can be a brief warm-up at the start of a session, a focused review of points not yet understood, or a more demanding round of the probing questions a rigorous reviewer would ask about the project's actual decisions and limitations. Questions come from the project itself rather than from general theory, and topics the user has said they already know are not tested. Typical requests: 'quiz me on this project', 'what have I forgotten', 'ask me the hard questions'. To explain a recent change, use tandem:walkthrough."
argument-hint: "[topic, optional]"
---

# Pop quiz

Understanding fades if it's never used, and recalling it later is what makes it last. This skill is that practice, kept short and tied to the user's own project rather than to textbook questions.

## How to talk

Talk like a colleague in the user's language, using the GLOSSARY.md terms. Don't narrate how this workflow runs: no skill names or statuses. The files you write in the user's project are theirs, not internals. When something the user may want is in a file rather than in your reply, say where it is.

Number your questions Q1, Q2, … so the user can answer one by its number or come back to it later. Send several together only when each stands on its own, and no more than three; if one answer would give away or change another question, wait for it.

Read whichever of LEDGER.md, PLAN.md and DECISIONS.md exist, and look at the code when a question needs it. If none of those files exist, work from the code and the conversation.

## Judge answers by what they show

An answer counts when it is correct and specific. A vague answer, or one that is right for the wrong reason, doesn't count yet. Ask one follow-up that pins it down, such as a concrete case or "what exactly happens when…". Never credit understanding from "ok", from silence, or from the user's background.

## Warm-up (start of a session)

Ask one or two questions: one from the last session and one older. Prefer concepts the user hasn't yet explained back, wrong ideas noted in the evidence, and open debt. Don't quiz them on what they said they know. The user can skip the warm-up in a word; it's a warm-up, not a gate.

## Pay down debt

Offer a session on debt when several items are open, or when the user asks for it. Take one item at a time:
1. Re-explain it differently from last time: a concrete example, a contrast between two cases, a faded example, or a small diagram.
2. Ask one question that needs it.
3. Close the item only on a correct answer.

## Rehearse

Act as a strict but fair examiner for whatever the user is preparing for, as they described it; if they haven't said, ask. Ask what such an examiner would ask:
- why this design;
- what its limits are;
- what happens if X;
- how you would change Y.

Ask one question at a time, since a real examiner's next question depends on the last answer, and keep numbering them. Ground each in this project's real decisions and code. Wait for each answer, and push on vague ones the way a real examiner would.

At the end, name the weak spots and which parts to revisit, and record them as debt.

## Record

Update LEDGER.md following the rules in its header, and copy the user's new questions word for word. Outside a tandem project, ask once before creating it. If the user declines, give the weak spots in the conversation instead.

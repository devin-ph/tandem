# Plan: <project>

<!-- For agents. Nothing here is secret; it just isn't needed in chat.

Handoff note. Write it when a session ends or the context gets long:
where we are · what's next · open questions · open debt.

Each slice has one line under its heading: its check level with a short reason, then its walkthrough level.
Write it in the user's language, level words included; agents read the levels by meaning.
It describes how the slice will be checked and explained, not the user.
Don't read it out in chat. If the user asks, explain it plainly; if they want more or less, theirs wins.

Checks are set by what breaks if the slice is wrong:
  light:    copy, styling, docs, isolated helpers, throwaway experiments.
            No tests first; the verifier runs it once.
  standard: feature logic, data handling, anything later slices build on.
            Tests first; the verifier runs the full suite and uses the feature for real.
  thorough: money, auth, deleting or migrating data, privacy, security, anything hard to undo.
            Tests first; the verifier also tries edge cases and misuse;
            the user sees the planned change, in plain words, before building.
  For non-code work, "tests first" means a checklist of what the artifact must contain.

Walkthrough:
  full:  the slice uses the key concepts; run, predict, explain, check, and a hands-on offer.
  brief: config, glue, boilerplate; what it does and where to look.
-->

## 01. <name> [ ] todo / [x] done
_Checks: light | standard | thorough, because <a few words> · Walkthrough: full | brief_
- **Adds:** one sentence a newcomer understands.
- **Why:** ...
- **You'll see:** ...
- **You'll learn:** concepts, using the GLOSSARY terms.

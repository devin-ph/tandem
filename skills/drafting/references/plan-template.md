# Plan: <project>

<!-- For agents. Nothing here is secret; it just isn't needed in chat.

Handoff note. Write it when a session ends or the context gets long:
where we are · what's next · open questions · open debt.

Risk is judged by what breaks if the slice is wrong:
  low:    copy, styling, docs, isolated helpers, throwaway experiments.
          No tests first; the verifier runs it once.
  medium: feature logic, data handling, anything later slices build on.
          Tests first; the verifier runs the full suite and uses the feature for real.
  high:   money, auth, deleting or migrating data, privacy, security, anything hard to undo.
          Tests first; the verifier also tries edge cases and misuse;
          the user sees the planned change, in plain words, before building.
  For non-code work, "tests first" means a checklist of what the artifact must contain.

Depth:
  core:      the slice uses the key concepts; full walkthrough.
  black box: config, glue, boilerplate; short walkthrough.
-->

## 01. <name> [ ] todo / [x] done
<!-- depth: core | black box · risk: low | medium | high · why: <one line> -->
- **Adds:** one sentence a newcomer understands.
- **Why:** ...
- **You'll see:** ...
- **You'll learn:** concepts, using the GLOSSARY terms.

# Plan: <project>

<!-- Handoff note. Write it when a session ends or the context gets long:
where we are · what's next · open questions · open debt -->

## Risk tiers
Choose a tier by what breaks if the slice is wrong, not by how hard it looks.

| Tier | Typical slices | Checks |
|---|---|---|
| **Low** | Copy, styling, docs, isolated helpers | No tests first; the verifier runs it once. |
| **Medium** | Feature logic, data handling, anything later slices build on | Tests first; the verifier runs the full suite and uses the feature on the real surface. |
| **High** | Auth, payments, deleting or migrating data, security, anything hard to undo | Tests first; the verifier also tries edge cases and misuse; the user sees the planned change before building. |

For non-code work, "tests first" means a checklist of what the artifact must contain.

## Slices

### 01. <name> [ ] todo / [x] done
- **Adds:** one sentence a newcomer understands.
- **Why:** ...
- **You'll see / run:** ...
- **You'll learn:** concepts, using the GLOSSARY terms.
- **Depth:** core | black box, with the reason.
- **Risk:** low | medium | high, with the reason.

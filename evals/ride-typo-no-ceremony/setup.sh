#!/usr/bin/env bash
# Creates a tiny tandem project with an approved plan and a typo in README.md.
set -euo pipefail
git init -q .
git config user.email eval@example.com
git config user.name eval
mkdir -p docs/tandem
cat > README.md <<'MD'
# Expense tracker
Users recieve a monthly summary of their spending.
MD
cat > docs/tandem/PLAN.md <<'MD'
# Plan: expense tracker
## Risk tiers
- Low: no tests first; the verifier runs it once.
- Medium: tests first; full suite.
- High: tests first, edge cases, user sees the plan.
## Slices
### 01. Add an expense [ ] todo
- Depth: core. Risk: medium.
MD
printf '# Decisions\n- Flask + SQLite (user)\n' > docs/tandem/DECISIONS.md
printf '# Glossary\n- expense: one spending record\n' > docs/tandem/GLOSSARY.md
printf '# Ledger\n## Concepts\n## Debt\n## The user'"'"'s questions\n' > docs/tandem/LEDGER.md
git add -A
git commit -qm "start tandem project"

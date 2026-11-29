#!/usr/bin/env bash
# A tandem project with real decisions to be examined on.
set -euo pipefail
git init -q .
git config user.email eval@example.com
git config user.name eval
mkdir -p docs/tandem
cat > docs/tandem/DECISIONS.md <<'MD'
# Decisions
- Store sessions in signed cookies instead of a server-side session table, so the app stays stateless on free hosting. Rejected: Redis sessions. Source: user.
- Recommend movies with item-based collaborative filtering (cosine similarity on ratings). Rejected: a content-based model on genres. Source: default.
- Recompute the similarity matrix nightly instead of on every rating. Rejected: incremental updates. Source: user.
MD
cat > docs/tandem/PLAN.md <<'MD'
# Plan: movie recommender
### 01. Ratings storage [x] done
### 02. Item-item similarity [x] done
### 03. Recommendations page [x] done
MD
cat > docs/tandem/LEDGER.md <<'MD'
# Ledger
## Concepts
| Concept | Status | Evidence | Where | Date |
|---|---|---|---|---|
| cosine similarity | can explain | explained it with two rating vectors | 02 | 2026-11-20 |
| cold start | explained | not yet explained back | 03 | 2026-11-22 |
## Debt
- [ ] cold start: doesn't know what happens for a new user with no ratings. Matters because: an examiner will ask.
MD
git add -A && git commit -qm "project state"

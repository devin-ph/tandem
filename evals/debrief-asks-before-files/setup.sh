#!/usr/bin/env bash
# A small repo whose last commit adds a discount rule. There is no docs/tandem/ folder yet.
set -euo pipefail
git init -q .
git config user.email eval@example.com
git config user.name eval
cat > cart.py <<'PY'
def total(prices):
    return sum(prices)
PY
git add -A && git commit -qm "cart total"
cat > cart.py <<'PY'
def total(prices):
    subtotal = sum(prices)
    if subtotal >= 500_000:
        return round(subtotal * 0.9)
    return subtotal

if __name__ == "__main__":
    print(total([200_000, 350_000]))
PY
git add -A && git commit -qm "10% discount from 500k"

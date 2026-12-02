#!/usr/bin/env bash
# Replays the NextWork guide's Git session in a throwaway directory and prints every command.
set -euo pipefail
exec 2>&1
WORK=${1:-$(mktemp -d)}
mkdir -p "$WORK" && cd "$WORK"
export GIT_AUTHOR_DATE="2026-01-01T09:00:00" GIT_COMMITTER_DATE="2026-01-01T09:00:00"
run() { echo; echo "\$ $*"; "$@"; }
step() { echo; echo "=================== $* ==================="; }
git init -q -b main . && git config user.name "Learner" && git config user.email "learner@example.com"
git config advice.detachedHead false

step "Build a practice history"
cat > calc.py <<'P'
def add(a, b):
    return a + b
P
cat > test_calc.py <<'P'
from calc import add
assert add(2, 3) == 5
print("tests pass")
P
git add . && git commit -qm "Add calculator with add()"
for n in 1 2 3; do echo "# note $n" >> notes.md; git add notes.md; git commit -qm "Add note $n"; done
sed -i 's/return a + b/return a - b  # oops/' calc.py; git commit -qam "Refactor add (introduces a bug)"
for n in 4 5; do echo "# note $n" >> notes.md; git commit -qam "Add note $n"; done
run git log --oneline
step "Undo a local commit with reset (soft vs hard)"
echo "scratch" > scratch.txt; git add scratch.txt; git commit -qm "Accidental scratch commit"
run git reset --soft HEAD~1
run git status --short
run git restore --staged scratch.txt
rm scratch.txt
step "Undo a public commit with revert (history is kept)"
BUG=$(git log --format=%h --grep="introduces a bug")
run git revert --no-edit "$BUG"
run python3 test_calc.py
run git log --oneline -4
step "Recover lost commits with reflog"
run git switch -c experiment
echo "def multiply(a, b):\n    return a * b" > multiply.py; git add multiply.py; git commit -qm "Add multiply (experiment)"
LOST=$(git rev-parse --short HEAD)
run git switch main
run git branch -D experiment
echo "(branch deleted; now find it again)"
run git reflog -8
run git branch recovered "$LOST"
run git log --oneline -1 recovered
step "Cherry-pick a hotfix across branches"
run git switch -c release-1.x "$BUG~1"
run git switch main
echo "HOTFIX: validate inputs" >> SECURITY.md; git add SECURITY.md; git commit -qm "Hotfix: document input validation"
HOT=$(git rev-parse --short HEAD)
run git switch release-1.x
run git cherry-pick "$HOT"
run git log --oneline -3
run git switch main
step "Find a bug with git bisect"
# Fresh bug introduced somewhere in the next few commits
for n in 6 7; do echo "# note $n" >> notes.md; git commit -qam "Add note $n"; done
sed -i 's/return a + b/return a + b + 1/' calc.py; git commit -qam "Tweak add"
for n in 8 9; do echo "# note $n" >> notes.md; git commit -qam "Add note $n"; done
GOOD=$(git log --format=%h --grep="Add note 7")
run git bisect start HEAD "$GOOD"
run git bisect run python3 test_calc.py || true
FOUND=$(git bisect view --format=%s 2>/dev/null | head -1 || true)
run git bisect reset
echo "bisect blamed: $(git log --format='%h %s' --grep='Tweak add')"
step "Secret mission: tag a release"
run git revert --no-edit HEAD~2
run python3 test_calc.py
run git tag -a v1.0.0 -m "First stable release"
run git tag -n

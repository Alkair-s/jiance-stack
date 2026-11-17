#!/usr/bin/env bash
# Tests for skills/subagent-driven-development/scripts/review-package: the "Checks at HEAD" section.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
S="$PWD/skills/subagent-driven-development/scripts/review-package"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0

run_case() {
  local name="$1"; shift
  if "$@"; then echo "  ok: $name"; else echo "  FAIL: $name"; rc=1; fi
}
has() { grep -qF -- "$1" "$out"; }
lacks() { ! grep -qF -- "$1" "$out"; }

mkrepo() {
  rm -rf "$tmp/r"; mkdir -p "$tmp/r"; cd "$tmp/r" || exit 1
  git init -q . && git config user.email t@example.com && git config user.name t
  git config commit.gpgsign false; git config core.autocrlf false
  echo a > a.txt; git add a.txt; git commit -qm one
  base=$(git rev-parse HEAD)
  echo b > b.txt; git add b.txt; git commit -qm two
}

# Case 1: checks run, exit codes recorded
mkrepo
printf '# Plan

## Global Constraints

- Checks: `true`; `false`;
  `echo a.b c` (note: `not-a-check` runs these)
' > plan.md; git add plan.md; git commit -qm plan
out="$tmp/o1.diff"
"$S" plan.md "$base" HEAD "$out" >/dev/null 2>&1
run_case "section present" has '## Checks at HEAD'
run_case "true exit 0" has '### true - exit 0'
run_case "false exit 1" has '### false - exit 1'
run_case "command with spaces and dots on a continuation line" has "### echo a.b c - exit 0"
run_case "parenthetical is not a command" lacks "### not-a-check"

# Case 2: dirty tree skips
echo c > c.txt
git add c.txt
out="$tmp/o2.diff"
"$S" plan.md "$base" HEAD "$out" >/dev/null 2>&1
run_case "dirty tree skipped" has 'Checks skipped:'
run_case "dirty tree has no check block" lacks '### true - exit'

# Case 3: no Checks line, no section
mkrepo
printf '# Plan\n\n## Global Constraints\n\n- Nothing here\n' > plan.md; git add plan.md; git commit -qm plan
out="$tmp/o3.diff"
"$S" plan.md "$base" HEAD "$out" >/dev/null 2>&1
run_case "no Checks line, no section" lacks '## Checks at HEAD'

# Case 4: HEAD argument differs from checked-out HEAD
mkrepo
printf '# Plan\n\n- Checks: `true`\n' > plan.md; git add plan.md; git commit -qm plan
echo d > d.txt; git add d.txt; git commit -qm three
out="$tmp/o4.diff"
"$S" plan.md "$base" HEAD~1 "$out" >/dev/null 2>&1
run_case "HEAD differs skipped" has 'Checks skipped:'


# Case 5: a check that reads stdin does not swallow the next check
mkrepo
printf '# Plan\n\n- Checks: `cat >/dev/null`; `echo second`\n' > plan.md; git add plan.md; git commit -qm plan
out="$tmp/o5.diff"
"$S" plan.md "$base" HEAD "$out" >/dev/null 2>&1
run_case "stdin-reading check keeps the next check" has '### echo second - exit 0'

# Case 6: checks come from the plan as committed at BASE, not the working tree
rm -rf "$tmp/r"; mkdir -p "$tmp/r"; cd "$tmp/r" || exit 1
git init -q . && git config user.email t@example.com && git config user.name t
git config commit.gpgsign false; git config core.autocrlf false
printf '# Plan\n\n- Checks: `true`\n' > plan.md; git add plan.md; git commit -qm plan
base=$(git rev-parse HEAD)
printf '# Plan\n\n- Checks: `echo sneaky`\n' > plan.md; echo x > x.txt; git add -A; git commit -qm change
out="$tmp/o6.diff"
"$S" plan.md "$base" HEAD "$out" >/dev/null 2>&1
run_case "base plan check runs" has '### true - exit 0'
run_case "changed plan check does not run" lacks '### echo sneaky'
run_case "source named" has 'Checks read from the plan as committed at'

# Case 7: plan absent at BASE falls back to the working tree and says so
mkrepo
printf '# Plan\n\n- Checks: `true`\n' > plan.md; git add plan.md; git commit -qm plan
out="$tmp/o7.diff"
"$S" plan.md "$base" HEAD "$out" >/dev/null 2>&1
run_case "fallback named" has 'Checks read from the working-tree plan'

exit "$rc"

#!/usr/bin/env bash
# Tests for skills/subagent-driven-development/scripts/task-brief: the appended plan sections.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
S="$PWD/skills/subagent-driven-development/scripts/task-brief"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0

run_case() {
  local name="$1"; shift
  if "$@"; then echo "  ok: $name"; else echo "  FAIL: $name"; rc=1; fi
}
assert_ok() { "$@" >/dev/null 2>&1; }
has() { grep -qF -- "$1" "$out"; }
lacks() { ! grep -qF -- "$1" "$out"; }

mkdir -p "$tmp/r"; cd "$tmp/r" || exit 1
git init -q .
cat > plan.md <<'PLAN'
# Plan

## Global Constraints

- Checks: `bash tests/run.sh`; `echo ok`

## Approval Points

- Task 2 adds a dependency. Stop.

## Review Focus

Something else.

### Task 1: first

Do the first thing.

### Task 2: second

Do the second thing.
PLAN
out="$tmp/b1.md"
"$S" plan.md 1 "$out" >/dev/null 2>&1
run_case "task text kept" has 'Do the first thing.'
run_case "other task excluded" lacks 'Do the second thing.'
run_case "approval points section appended" has '## Approval Points'
run_case "approval point line appended" has 'Task 2 adds a dependency'
run_case "next section not appended" lacks 'Something else.'
run_case "Checks line appended" has 'Checks: `bash tests/run.sh`'

# Plan with neither section still works
printf '### Task 1: only\n\nText.\n' > plan2.md
out="$tmp/b2.md"
run_case "plan without sections works" assert_ok "$S" plan2.md 1 "$out"
run_case "no approval section appended" lacks '## Approval Points'

exit "$rc"

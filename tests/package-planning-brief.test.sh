#!/usr/bin/env bash
# Tests for scripts/package-planning-brief.sh. Needs skills/planning-brief staged or committed.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
. tests/lib.sh

S=scripts/package-planning-brief.sh
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
zip="$out/planning-brief.zip"
rc=0

run_case() {
  local name="$1"; shift
  if "$@"; then echo "  ok: $name"; else echo "  FAIL: $name"; rc=1; fi
}

zip_starts_with_pk() { [ "$(head -c 2 "$zip")" = "PK" ]; }
zip_has() { [ "$(grep -ac "$1" "$zip")" -ge 1 ]; }
zip_lacks() { [ "$(grep -ac "$1" "$zip")" -eq 0 ]; }

run_case "zip created" assert_exit 0 bash "$S" "$out"
run_case "zip starts with PK" zip_starts_with_pk
run_case "zip holds the skill" zip_has 'planning-brief/SKILL.md'
run_case "zip holds the template" zip_has 'planning-brief/references/brief-template.md'
run_case "nothing else (no skills/)" zip_lacks 'skills/'
run_case "nothing else (no templates/)" zip_lacks 'templates/'

exit "$rc"

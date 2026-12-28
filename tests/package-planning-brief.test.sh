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
zip_license_matches() { [ "$(unzip -p "$zip" planning-brief/LICENSE 2>/dev/null)" = "$(git show :LICENSE)" ]; }
run_case "zip holds the repo's LICENSE" zip_license_matches
run_case "nothing else (no skills/)" zip_lacks 'skills/'
run_case "nothing else (no templates/)" zip_lacks 'templates/'

# Run from outside the repo (a plain directory and another git repo): the script
# must package its own repo's skill, not look for one in the caller's directory.
repo="$PWD"
elsewhere="$out/elsewhere"
other_repo="$out/other-repo"
mkdir -p "$elsewhere" "$other_repo"
git -C "$other_repo" init -q
from_elsewhere() { (cd "$1" && bash "$repo/$S" "$2" >/dev/null 2>&1 && [ -f "$2/planning-brief.zip" ]); }
run_case "works from a plain directory" from_elsewhere "$elsewhere" "$out/z1"
run_case "works from another git repo" from_elsewhere "$other_repo" "$out/z2"
run_case "relative out-dir is the caller's" from_elsewhere "$elsewhere" "rel-out"

exit "$rc"

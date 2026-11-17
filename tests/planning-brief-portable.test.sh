#!/usr/bin/env bash
# planning-brief must run as an uploaded skill outside Claude Code: no tool names,
# no plugin references, no paths that leave the skill folder.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

hits="$(git grep -nE 'jiance-stack:|\.\./\.\./|Skill tool|Agent tool|(^|[^A-Za-z])Bash([^A-Za-z]|$)|Read tool' -- skills/planning-brief)"
if [ -n "$hits" ]; then
  echo "  FAIL: non-portable text in skills/planning-brief:" >&2
  echo "$hits" >&2
  exit 1
fi
echo "  ok: skills/planning-brief is portable"

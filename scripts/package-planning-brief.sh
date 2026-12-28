#!/usr/bin/env bash
# Usage: package-planning-brief.sh [out-dir]   (default: dist)
# Writes <out-dir>/planning-brief.zip from the git index, so only staged or
# committed files of skills/planning-brief ship, plus the repo's LICENSE. Run it from anywhere; it packages
# the jiance-stack clone it lives in. A relative out-dir is taken from the
# caller's directory. Upload the zip to claude.ai.
# Exit 0 on success, 1 when the skill folder or LICENSE is not in the index. Needs git 2.38 or newer.
set -uo pipefail

out_dir="${1:-dist}"
case "$out_dir" in /*|[A-Za-z]:*) ;; *) out_dir="$PWD/$out_dir" ;; esac
# Work in the repo this script belongs to, not the caller's directory.
cd "$(dirname "$0")/.." && cd "$(git rev-parse --show-toplevel)" || exit 1

tree="$(git write-tree)" || { echo "FAIL: cannot write the index tree"; exit 1; }
if ! git cat-file -e "$tree:skills/planning-brief" 2>/dev/null; then
  echo "FAIL: skills/planning-brief is not staged"
  exit 1
fi

license="$(git show "$tree:LICENSE")" || { echo "FAIL: LICENSE is not staged"; exit 1; }

mkdir -p "$out_dir" || exit 1
zip="$out_dir/planning-brief.zip"
rm -f "$zip"
git archive --format=zip --prefix=planning-brief/ --add-virtual-file="planning-brief/LICENSE:$license
" -o "$zip" "$tree:skills/planning-brief" || exit 1
echo "wrote $zip"

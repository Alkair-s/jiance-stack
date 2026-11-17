#!/usr/bin/env bash
# Usage: package-planning-brief.sh [out-dir]   (default: dist)
# Writes <out-dir>/planning-brief.zip from the git index, so only staged or
# committed files of skills/planning-brief ship. Upload the zip to claude.ai.
# Exit 0 on success, 1 when the skill folder is not in the index.
set -uo pipefail

out_dir="${1:-dist}"
case "$out_dir" in /*|[A-Za-z]:*) ;; *) out_dir="$PWD/$out_dir" ;; esac
cd "$(git rev-parse --show-toplevel)" || exit 1

tree="$(git write-tree)" || { echo "FAIL: cannot write the index tree"; exit 1; }
if ! git cat-file -e "$tree:skills/planning-brief" 2>/dev/null; then
  echo "FAIL: skills/planning-brief is not staged"
  exit 1
fi

mkdir -p "$out_dir" || exit 1
zip="$out_dir/planning-brief.zip"
rm -f "$zip"
git archive --format=zip --prefix=planning-brief/ -o "$zip" "$tree:skills/planning-brief" || exit 1
echo "wrote $zip"

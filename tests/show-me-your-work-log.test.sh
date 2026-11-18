#!/usr/bin/env bash
# Tests for skills/show-me-your-work/scripts/log.sh (the decision-log helper).
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
. tests/lib.sh

S=skills/show-me-your-work/scripts/log.sh
dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT
rc=0

run_case() {
  local name="$1"; shift
  if "$@"; then echo "  ok: $name"; else echo "  FAIL: $name"; rc=1; fi
}

header_once() {
  local f="$dir/a/log.tsv"
  bash "$S" "$f" p d1 w e r || return 1
  bash "$S" "$f" p d2 w e r || return 1
  [ "$(grep -c '^ts	phase	decision	why	evidence	result$' "$f")" -eq 1 ] || return 1
  [ "$(wc -l < "$f" | tr -d ' ')" -eq 3 ]
}

strips_tabs() {
  local f="$dir/b.tsv"
  bash "$S" "$f" p "a	b
c" w e r || return 1
  [ "$(wc -l < "$f" | tr -d ' ')" -eq 2 ] || return 1
  [ "$(sed -n 2p "$f" | awk -F'\t' '{print NF}')" -eq 6 ]
}

quotes_formula() {
  local f="$dir/c.tsv"
  bash "$S" "$f" p '=1+1' w e r || return 1
  [ "$(sed -n 2p "$f" | cut -f3)" = "'=1+1" ]
}

run_case "writes header once" header_once
run_case "strips tabs" strips_tabs
run_case "quotes formula cells" quotes_formula
run_case "wrong arg count exits 1" assert_exit 1 bash "$S" "$dir/d.tsv" only two

exit "$rc"

#!/usr/bin/env bash
# Lint for evals/<case>: README rules, skill-fired prefix, deterministic graders for tool facts,
# Write/Edit available when a no-write grader exists, HISTORY.md row format.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
rc=0
bad() { echo "  FAIL: $1: $2"; rc=1; }

fm() { awk 'BEGIN{n=0} /^---[ \t\r]*$/{n++; next} n==1{print}' "$1" | tr -d '\r'; }
body() { awk 'BEGIN{n=0} /^---[ \t\r]*$/{n++; next} n>=2{print}' "$1" | tr -d '\r'; }
fmval() { fm "$1" | sed -n "s/^$2:[[:space:]]*//p" | head -1 | sed "s/^['\"]//; s/['\"]$//"; }

for d in evals/*/; do
  c="$(basename "$d")"
  [ "$c" = results ] && continue
  g="$d/graders"
  readme="$d/README.md"
  router=0
  if [ ! -f "$readme" ]; then
    bad "$c" "no README.md"
  else
    tr -d '\r' < "$readme" > /tmp/.evr.$$
    grep -q '^Router case: compare with B' /tmp/.evr.$$ && router=1
    if [ "$router" = 0 ] && ! grep -q '^Skill: [a-z]' /tmp/.evr.$$; then bad "$c" "README lacks 'Skill:' or 'Router case: compare with B'"; fi
    grep -q '^Gold path:' /tmp/.evr.$$ || bad "$c" "README lacks 'Gold path:'"
    sep="$(sed -n 's/^Separating clause:[[:space:]]*//p' /tmp/.evr.$$ | head -1)"
    [ -n "$sep" ] || bad "$c" "README lacks a non-empty 'Separating clause:'"
    sk="$(sed -n 's/^Skill: //p' /tmp/.evr.$$ | head -1)"
    if [ -n "$sk" ] && [ ! -d "skills/$sk" ]; then bad "$c" "README names Skill '$sk' but skills/$sk does not exist"; fi
    rm -f /tmp/.evr.$$
  fi

  tools=""; hasno=0; hasfetch=0; haswe=0; hasany=0
  for f in "$g"/*.md; do
    [ -f "$f" ] || continue
    t="$(fmval "$f" type)"
    case "$t" in
      tool_used)
        tl="$(fmval "$f" tool)"; im="$(fmval "$f" input_match)"; mx="$(fmval "$f" max)"
        if [ "$tl" = Skill ]; then
          if [ "$router" = 0 ]; then
            case "$im" in *jiance-stack:*) ;; *) bad "$c" "$(basename "$f"): skill-fired input_match lacks the jiance-stack: prefix" ;; esac
          fi
        else
          hasany=1
          case "$tl" in Write|Edit) haswe=1; [ "$mx" = 0 ] && hasno=1 ;; WebFetch) hasfetch=1 ;; esac
        fi ;;
      tool_order)
        hasany=1
        if fm "$f" | grep -qE 'tool: *(Write|Edit)'; then haswe=1; fi ;;
    esac
  done

  for f in "$g"/*.md; do
    [ -f "$f" ] || continue
    [ "$(fmval "$f" type)" = llm ] || continue
    txt="$(body "$f")"
    if echo "$txt" | grep -qiE '\b(writ(e|es|ing|ten)|wrote|edit(s|ed|ing)?)\b' && [ "$haswe" = 0 ]; then
      bad "$c" "$(basename "$f"): criterion mentions writing or editing but no Write/Edit tool_used or tool_order grader"
    fi
    if echo "$txt" | grep -qiE '\bfetch(es|ed|ing)?\b' && [ "$hasfetch" = 0 ]; then
      bad "$c" "$(basename "$f"): criterion mentions fetching but no WebFetch tool_used grader"
    fi
    if echo "$txt" | grep -qiE 'trace shows' && [ "$hasany" = 0 ]; then
      bad "$c" "$(basename "$f"): criterion says 'trace shows' but no tool_used or tool_order grader"
    fi
  done

  if [ "$hasno" = 1 ]; then
    at="$(sed -n 's/^allowed_tools:[[:space:]]*//p' "$d/prompt.md" | head -1)"
    case "$at" in *Write*) ;; *) bad "$c" "no-write grader but allowed_tools lacks Write" ;; esac
    case "$at" in *Edit*) ;; *) bad "$c" "no-write grader but allowed_tools lacks Edit" ;; esac
  fi
done

# HISTORY.md: header plus rows of 13 columns
h=evals/HISTORY.md
if [ ! -f "$h" ]; then
  bad HISTORY "evals/HISTORY.md is missing"
else
  want='| date | case | commit | arm | runs | run passes | votes | skill fired | judge | claude version | est. cost | verdict | note |'
  grep -qF "$want" "$h" || bad HISTORY "header row differs from the required columns"
  n=0
  while IFS= read -r line; do
    line="${line%$'\r'}"
    case "$line" in '|'*) ;; *) continue ;; esac
    n=$((n+1))
    cols="$(echo "$line" | awk -F'|' '{print NF-2}')"
    [ "$cols" = 13 ] || bad HISTORY "row has $cols columns, not 13: ${line:0:60}"
  done < "$h"
  [ "$n" -ge 3 ] || bad HISTORY "no data rows"
fi

[ "$rc" = 0 ] && echo "eval-cases: ok"
exit "$rc"

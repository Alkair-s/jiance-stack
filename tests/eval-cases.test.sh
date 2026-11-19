#!/usr/bin/env bash
# Lint for evals/<case>: README rules, skill-fired prefix, deterministic graders for tool facts,
# Write/Edit available when a no-write grader exists, Task/WebFetch allowed for Agent/WebFetch graders,
# exact tool names, path facts anchored to the path field, HISTORY.md as one table with consistent rows.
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
    case "$c" in router-*|verify-claims|plan-has-gates) ;; *) [ "$router" = 1 ] && bad "$c" "only router-*, verify-claims and plan-has-gates may be router cases" ;; esac
    if [ "$router" = 0 ] && ! grep -q '^Skill: [a-z]' /tmp/.evr.$$; then bad "$c" "README lacks 'Skill:' or 'Router case: compare with B'"; fi
    grep -q '^Gold path:' /tmp/.evr.$$ || bad "$c" "README lacks 'Gold path:'"
    sep="$(sed -n 's/^Separating clause:[[:space:]]*//p' /tmp/.evr.$$ | head -1)"
    [ -n "$sep" ] || bad "$c" "README lacks a non-empty 'Separating clause:'"
    sk="$(sed -n 's/^Skill: //p' /tmp/.evr.$$ | head -1)"
    if [ -n "$sk" ] && [ ! -d "skills/$sk" ]; then bad "$c" "README names Skill '$sk' but skills/$sk does not exist"; fi
    rm -f /tmp/.evr.$$
  fi

  tools=""; hasno=0; hasfetch=0; haswe=0; hasany=0; plainw=0; plaine=0; toolset=" "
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
          hasany=1; toolset="$toolset$tl "
          case "$tl" in Write|Edit) haswe=1; [ "$mx" = 0 ] && hasno=1 ;; WebFetch) hasfetch=1 ;; esac
          if [ "$mx" = 0 ] && [ -z "$im" ]; then [ "$tl" = Write ] && plainw=1; [ "$tl" = Edit ] && plaine=1; fi
        fi ;;
      tool_order)
        hasany=1
        toolset="$toolset$(fm "$f" | grep -oE 'tool: *[A-Za-z]+' | sed 's/tool: *//' | tr '
' ' ')"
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
    if echo "$txt" | grep -qiE 'trace (shows|holds)|in the trace|the trace'; then
      m=0
      for t in $toolset; do
        case "$t" in Agent) echo "$txt" | grep -qiE 'Agent|subagent|reviewer' && m=1 ;; *) echo "$txt" | grep -qE "$t" && m=1 ;; esac
      done
      [ "$m" = 1 ] || bad "$c" "$(basename "$f"): criterion speaks of the trace but names no tool that a tool_used or tool_order grader checks"
    fi
    if echo "$txt" | grep -qiE 'changes? no file|no file (is|was|changes)|creates? no file'; then
      [ "$plainw" = 1 ] && [ "$plaine" = 1 ] || bad "$c" "$(basename "$f"): criterion says no file changes but Write max 0 and Edit max 0 graders (no input_match) are not both present"
    fi
  done

  if [ "$hasno" = 1 ]; then
    at="$(sed -n 's/^allowed_tools:[[:space:]]*//p' "$d/prompt.md" | head -1)"
    case "$at" in *Write*) ;; *) bad "$c" "no-write grader but allowed_tools lacks Write" ;; esac
    case "$at" in *Edit*) ;; *) bad "$c" "no-write grader but allowed_tools lacks Edit" ;; esac
  fi

  at="$(sed -n 's/^allowed_tools:[[:space:]]*//p' "$d/prompt.md" | head -1)"
  case "$toolset" in *" Agent "*) case "$at" in *Task*) ;; *) bad "$c" "Agent grader but allowed_tools lacks Task (the subagent tool is Task there)" ;; esac ;; esac
  case "$toolset" in *" WebFetch "*) case "$at" in *WebFetch*) ;; *) bad "$c" "WebFetch grader but allowed_tools lacks WebFetch" ;; esac ;; esac
done

# input_match: no bare '/' outside [\/] (Windows traces use backslashes)
for f in evals/*/graders/*.md; do
  [ -f "$f" ] || continue
  fm "$f" | grep -E 'input_match' | while IFS= read -r l; do
    v="${l#*input_match:}"; v="$(printf '%s' "$v" | sed 's/\[\\\\\/\]//g')"
    case "$v" in */*) echo "  FAIL: $f: input_match has a bare / (use [\\/]): $l" ;; esac
  done
done > /tmp/.evslash.$$
if [ -s /tmp/.evslash.$$ ]; then cat /tmp/.evslash.$$; rc=1; fi
rm -f /tmp/.evslash.$$

# tool: is matched exactly, so an alternation ('Edit|Write') counts 0 calls.
# Write/Edit path facts are anchored to the path field: an unanchored path pattern
# also matches file content that only names the path.
for f in evals/*/graders/*.md; do
  [ -f "$f" ] || continue
  if fm "$f" | grep -qE 'tool:[[:space:]]*[A-Za-z]+[[:space:]]*\|'; then
    echo "  FAIL: $f: tool: holds an alternation (the harness matches tool exactly)"
  fi
  fm "$f" | awk '
    { line=$0 }
    match(line, /tool:[ \t]*[A-Za-z]+/) { t=substr(line, RSTART, RLENGTH); sub(/tool:[ \t]*/, "", t); tool=t }
    match(line, /input_match:.*/) { v=substr(line, RSTART+12); sub(/[ \t]*}[ \t]*$/, "", v); print tool "\t" v }
  ' | while IFS="$(printf '\t')" read -r tl v; do
    case "$tl" in Write|Edit) ;; *) continue ;; esac
    case "$v" in *file_path*) continue ;; esac
    if printf '%s' "$v" | grep -qE '\[\\+/\]|\[\.\]|\\\.[A-Za-z]|[A-Za-z0-9_]\.[A-Za-z]{2,}'; then
      echo "  FAIL: $f: $tl path pattern not anchored to the path field (use '\"file_path\"[ ]*:[ ]*\"[^\"]*<path>'): $v"
    fi
  done
done > /tmp/.evpath.$$
if [ -s /tmp/.evpath.$$ ]; then cat /tmp/.evpath.$$; rc=1; fi
rm -f /tmp/.evpath.$$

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
  # all rows in one table: no other line between the header and the last row
  first="$(grep -n '^|' "$h" | head -1 | cut -d: -f1)"; last="$(grep -n '^|' "$h" | tail -1 | cut -d: -f1)"
  cnt="$(grep -c '^|' "$h")"
  [ -n "$first" ] && [ $((last - first + 1)) = "$cnt" ] || bad HISTORY "rows are not one table (a non-row line sits between table rows)"
  # runs = n of run passes = number of vote groups; verdict from the allowed set
  tr -d '\r' < "$h" | awk -F'|' '/^\| [0-9]{4}-/{
    for (i=2;i<=NF;i++) { gsub(/^[ \t]+|[ \t]+$/, "", $i) }
    runs=$6; split($7, kp, "/"); ng=split($8, vg, " ")
    if (runs != kp[2] || runs != ng) print "  FAIL: HISTORY: runs " runs ", run passes " $7 " and " ng " vote groups disagree: " substr($0,1,60)
    if ($13 !~ /^(proven|guard|unproven|unproven \(.+\))$/) print "  FAIL: HISTORY: verdict not proven, guard or unproven (...): " $13
  }' > /tmp/.evhist.$$
  if [ -s /tmp/.evhist.$$ ]; then cat /tmp/.evhist.$$; rc=1; fi
  rm -f /tmp/.evhist.$$
fi

[ "$rc" = 0 ] && echo "eval-cases: ok"
exit "$rc"

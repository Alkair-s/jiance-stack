#!/usr/bin/env bash
# Tests for scripts/eval-skill-ablation.sh. Runs against a throwaway fixture repo (EVAL_REPO_ROOT), never
# touching a tracked file, with a stub `claude` first on PATH. No agent run, no cost.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
S="$PWD/scripts/eval-skill-ablation.sh"
rc=0
ok() { echo "  ok: $1"; }
bad() { echo "  FAIL: $1"; rc=1; }

[ -f "$S" ] || { bad "script missing: $S"; exit 1; }

tmp="$(mktemp -d "${TMPDIR:-/tmp}/ablation-test.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT
stub="$tmp/stub"; marker="$tmp/claude-ran"; fx="$tmp/fx"
mkdir -p "$stub" "$fx"
printf '#!/bin/sh\necho ran > "%s"\nexit 1\n' "$marker" > "$stub/claude"; chmod +x "$stub/claude"

(
  cd "$fx" || exit 1
  git init -q . && git config user.email t@example.com && git config user.name t && git config core.autocrlf false
  mkdir -p evals/c1 skills/sk skills/other
  printf '# c1\n' > evals/c1/README.md
  printf -- '---\nname: sk\n---\n' > skills/sk/SKILL.md
  printf -- '---\nname: other\n---\n' > skills/other/SKILL.md
  git add evals skills && git commit -qm fixture
) || { bad "fixture setup failed"; exit 1; }

export EVAL_REPO_ROOT="$fx"
PATH="$stub:$PATH"

out="$(bash "$S" c1 sk --dry-run 2>&1)"; code=$?
[ "$code" = 0 ] && ok "dry run exits 0" || bad "dry run exit $code: $out"
case "$out" in *"absent: skills/sk"*) ok "skill absent in the copy" ;; *) bad "no 'absent: skills/sk' line: $out" ;; esac
case "$out" in *"present: skills/other"*) ok "other skills stay in the copy" ;; *) bad "other skill not confirmed present" ;; esac
case "$out" in *"--ablation none"*) ok "--ablation none" ;; *) bad "--ablation none missing" ;; esac
case "$out" in *"--judge-model sonnet"*) ok "--judge-model sonnet" ;; *) bad "--judge-model sonnet missing" ;; esac
case "$out" in *"--runs 3"*) ok "default runs 3" ;; *) bad "default --runs 3 missing" ;; esac
case "$out" in *"evals/results/c1-sminus.json"*) ok "json path" ;; *) bad "json path missing" ;; esac
out2="$(bash "$S" c1 sk --runs 1 --dry-run 2>&1)"
case "$out2" in *"--runs 1"*) ok "--runs 1" ;; *) bad "--runs 1 not honored" ;; esac
bash "$S" nope sk --dry-run >/dev/null 2>&1 && bad "unknown case should fail" || ok "unknown case fails"
bash "$S" c1 nope --dry-run >/dev/null 2>&1 && bad "unknown skill should fail" || ok "unknown skill fails"
[ ! -e "$marker" ] && ok "dry run never starts claude" || bad "dry run started claude"

printf '\nJudge: opus\n' >> "$fx/evals/c1/README.md"
out3="$(bash "$S" c1 sk --dry-run 2>&1)"
case "$out3" in *"--judge-model opus"*) ok "Judge: opus in the README gives --judge-model opus" ;; *) bad "Judge: opus not honoured: $out3" ;; esac

bash "$S" c1 sk --runs 1 >/dev/null 2>&1
[ -e "$marker" ] && ok "a real run calls claude (stub)" || bad "stub claude not called on a real run"

# Result folders anywhere under evals/ (the .gitignore rule is evals/**/results/) stay out of the copy.
printf 'evals/**/results/\n' > "$fx/.gitignore"
mkdir -p "$fx/evals/results" "$fx/evals/c1/results"
printf '{}\n' > "$fx/evals/results/top.json"; printf '{}\n' > "$fx/evals/c1/results/old.json"
seen="$tmp/copy-seen"
printf '#!/bin/sh\n: > "%s"\n[ -e "$3/evals/results/top.json" ] && echo top >> "%s"\n[ -e "$3/evals/c1/results/old.json" ] && echo case >> "%s"\nexit 1\n' \
  "$seen" "$seen" "$seen" > "$stub/claude"
bash "$S" c1 sk --runs 1 >/dev/null 2>&1
if [ -f "$seen" ] && [ ! -s "$seen" ]; then ok "no results/ folder is copied"; else bad "results copied: $(cat "$seen" 2>/dev/null | tr '\n' ' ')"; fi
exit "$rc"

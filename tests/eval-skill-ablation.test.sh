#!/usr/bin/env bash
# Tests for scripts/eval-skill-ablation.sh (dry run only: no agent run, no cost).
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
S=scripts/eval-skill-ablation.sh
rc=0
ok() { echo "  ok: $1"; }
bad() { echo "  FAIL: $1"; rc=1; }

stub="$(mktemp -d)"; marker="$stub/claude-ran"
printf '#!/bin/sh
echo ran > "%s"
exit 1
' "$marker" > "$stub/claude"; chmod +x "$stub/claude"
readme=evals/security-review-findings/README.md; cp "$readme" "$stub/readme.bak"
trap 'cp "$stub/readme.bak" "$readme"; rm -rf "$stub"' EXIT
PATH="$stub:$PATH"
[ -f "$S" ] || { bad "script missing: $S"; exit 1; }
out="$(bash "$S" security-review-findings security-review --dry-run 2>&1)"; code=$?
[ "$code" = 0 ] && ok "dry run exits 0" || bad "dry run exit $code: $out"
case "$out" in *"absent: skills/security-review"*) ok "skill absent in the copy" ;; *) bad "no 'absent: skills/security-review' line: $out" ;; esac
case "$out" in *"present: skills/"*) ok "other skills stay in the copy" ;; *) bad "other skills not confirmed present" ;; esac
case "$out" in *"--ablation none"*) ok "--ablation none" ;; *) bad "--ablation none missing" ;; esac
case "$out" in *"--judge-model sonnet"*) ok "--judge-model sonnet" ;; *) bad "--judge-model sonnet missing" ;; esac
case "$out" in *"--runs 3"*) ok "default runs 3" ;; *) bad "default --runs 3 missing" ;; esac
case "$out" in *"evals/results/security-review-findings-sminus.json"*) ok "json path" ;; *) bad "json path missing" ;; esac
printf '%s\n' "$out" | grep -E '^copy: ' | grep -q 'results' && bad "copy path should not be in evals/results"
out2="$(bash "$S" security-review-findings security-review --runs 1 --dry-run 2>&1)"
case "$out2" in *"--runs 1"*) ok "--runs 1" ;; *) bad "--runs 1 not honored" ;; esac
bash "$S" no-such-case security-review --dry-run >/dev/null 2>&1 && bad "unknown case should fail" || ok "unknown case fails"
bash "$S" security-review-findings no-such-skill --dry-run >/dev/null 2>&1 && bad "unknown skill should fail" || ok "unknown skill fails"
[ ! -e "$marker" ] && ok "dry run never starts claude" || bad "dry run started claude"
printf '
Judge: opus
' >> "$readme"
out3="$(bash "$S" security-review-findings security-review --dry-run 2>&1)"
case "$out3" in *"--judge-model opus"*) ok "Judge: opus in the README gives --judge-model opus" ;; *) bad "Judge: opus not honoured: $out3" ;; esac
cp "$stub/readme.bak" "$readme"
bash "$S" security-review-findings security-review --runs 1 >/dev/null 2>&1
[ -e "$marker" ] && ok "a real run calls claude (stub)" || bad "stub claude not called on a real run"
exit "$rc"

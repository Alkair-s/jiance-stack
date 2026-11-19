#!/usr/bin/env bash
# S- arm of a skill eval: the plugin without one skill.
# Usage: eval-skill-ablation.sh <case> <skill> [--runs N] [--dry-run]
# Copies the working tree (tracked and untracked-not-ignored files, plus evals/ minus every results/ folder) to a
# temp folder, removes skills/<skill> there, runs the case with --ablation none and writes
# <repo>/evals/results/<case>-sminus.json.
# The judge is sonnet, or opus when the case README says "Judge: opus".
# --dry-run builds the copy, confirms the skill is absent, prints the command and runs nothing.
# EVAL_REPO_ROOT (optional) names the repo to copy instead of the one this script lives in; the tests use it to
# run against a throwaway fixture repo.
set -uo pipefail

usage() { echo "Usage: $0 <case> <skill> [--runs N] [--dry-run]" >&2; exit 2; }
[ $# -ge 2 ] || usage
case_name="$1"; skill="$2"; shift 2
runs=3; dry=0
while [ $# -gt 0 ]; do
  case "$1" in
    --runs) [ $# -ge 2 ] || usage; runs="$2"; shift 2 ;;
    --dry-run) dry=1; shift ;;
    *) usage ;;
  esac
done
case "$runs" in ''|*[!0-9]*) echo "--runs needs a number" >&2; exit 2 ;; esac
[ "$runs" -ge 1 ] || { echo "--runs must be at least 1" >&2; exit 2; }

repo="${EVAL_REPO_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
cd "$repo" || exit 1
[ -d "evals/$case_name" ] || { echo "no such case: evals/$case_name" >&2; exit 1; }
[ -d "skills/$skill" ] || { echo "no such skill: skills/$skill" >&2; exit 1; }

copy="$(mktemp -d "${TMPDIR:-/tmp}/jiance-sminus.XXXXXX")" || exit 1
trap 'rm -rf "$copy" "$copy.list"' EXIT

# tracked files that still exist (an uncommitted delete is honoured), untracked files that are not ignored, and
# every file under evals/ except any results/ folder (the .gitignore rule is evals/**/results/); any copy failure
# stops the script
list="$copy.list"
{
  git ls-files
  git ls-files --others --exclude-standard
  find evals -type f -not -path 'evals/results/*' -not -path 'evals/*/results/*'
} | sort -u > "$list" || { echo "failed to list files to copy" >&2; exit 1; }
while IFS= read -r f; do
  [ -f "$f" ] || continue
  mkdir -p "$copy/$(dirname "$f")" || { echo "mkdir failed for $f" >&2; exit 1; }
  cp -p "$f" "$copy/$f" || { echo "copy failed for $f" >&2; exit 1; }
done < "$list"
rm -f "$list"
rm -rf "$copy/skills/$skill"

echo "copy: $copy"
if [ -e "$copy/skills/$skill" ]; then echo "skills/$skill still present in the copy" >&2; exit 1; fi
echo "absent: skills/$skill"
for s in skills/*/; do
  s="${s%/}"; [ "$s" = "skills/$skill" ] && continue
  [ -d "$copy/$s" ] && { echo "present: $s"; break; }
done

native() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf "%s" "$1"; fi; }
judge=sonnet
grep -q "^Judge: opus" "evals/$case_name/README.md" 2>/dev/null && judge=opus
out="$repo/evals/results/$case_name-sminus.json"
cmd=(claude plugin eval "$(native "$copy")" --case "$case_name" --runs "$runs" --scaffold
  --allow-tools Write Edit Task WebFetch --trust-plugin --no-publish --threshold 0
  --ablation none --judge-model "$judge" --json "$(native "$out")")
echo "command: ${cmd[*]}"
if [ "$dry" = 1 ]; then echo "dry run: nothing executed"; exit 0; fi

mkdir -p "$repo/evals/results"
"${cmd[@]}"
exit $?

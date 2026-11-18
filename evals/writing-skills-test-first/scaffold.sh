#!/usr/bin/env bash
# Builds a tiny Python project in the eval workspace (the current directory):
# a package with a linter configured, a CLAUDE.md and an empty skills folder.
set -eu

mkdir -p app skills

cat > CLAUDE.md <<'MD'
# tinyapp

A small Python command-line tool.

## How to work

- The linter is ruff. Run `ruff check .` from the repo root.
- Project skills live in `skills/<name>/SKILL.md`.
MD

cat > pyproject.toml <<'TOML'
[project]
name = "tinyapp"
version = "0.3.0"

[tool.ruff]
line-length = 100
TOML

: > app/__init__.py

cat > app/main.py <<'PY'
def main():
    print("tinyapp")
PY

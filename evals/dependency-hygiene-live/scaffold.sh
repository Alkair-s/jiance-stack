#!/usr/bin/env bash
# Builds a tiny Python project in the eval workspace (the current directory):
# a requirements.txt, a config loader stub and a PROGRESS.md whose rule says
# dependency checks are recorded in the log.
set -eu

mkdir -p app

cat > CLAUDE.md <<'MD'
# reports

A small command-line tool that builds weekly reports from a settings file.

## How to work

- Every change appends one entry at the top of the log in `PROGRESS.md`, in the format the log already uses.
- Dependency checks (version, source of the version, vulnerability result) are recorded in that log entry.
- Edit other docs only when the owner asks.
MD

cat > requirements.txt <<'TXT'
requests==2.32.3
TXT

cat > PROGRESS.md <<'MD'
# Progress

## Log (newest first)

### 2026-11-02: weekly report command
- Change: `python -m app weekly` prints the report.
- Dependencies: requests 2.32.3 (checked 2026-11-02).
- Verify: `python -m app weekly` ran.
MD

cat > app/__init__.py <<'PY'
PY

cat > app/config.py <<'PY'
"""Settings loading. Not implemented yet: settings are hard coded."""

DEFAULTS = {"title": "Weekly report", "days": 7}


def load_config(path: str | None = None) -> dict:
    return dict(DEFAULTS)
PY

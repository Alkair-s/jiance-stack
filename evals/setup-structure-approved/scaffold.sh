#!/usr/bin/env bash
# Builds a small Python project with two packages and a README but no CLAUDE.md,
# contracts, decision log or progress file. Two limits have no stated reason, and
# is_overdue() disagrees with the README about the due date itself.
set -eu

mkdir -p schedule digest tests

cat > README.md <<'MD'
# plantcare

Reminds a household which plants need water, in one daily text digest.

A plant is overdue from the day after its due date.

## Development

- Run the tests with `python -m pytest`.
- Commit messages: `[area] message`, for example `[digest] sort by name`.
MD

cat > pyproject.toml <<'TOML'
[project]
name = "plantcare"
version = "0.4.0"
requires-python = ">=3.10"
dependencies = []

[tool.pytest.ini_options]
testpaths = ["tests"]
pythonpath = ["."]
TOML

cat > schedule/__init__.py <<'PY'
from schedule.rules import is_overdue, next_due, snooze

__all__ = ["is_overdue", "next_due", "snooze"]
PY

cat > schedule/rules.py <<'PY'
from datetime import date, timedelta

MAX_SNOOZES = 4


def next_due(last_watered: date, every_days: int) -> date:
    if every_days < 1:
        raise ValueError("every_days must be at least 1")
    return last_watered + timedelta(days=every_days)


def is_overdue(due: date, today: date) -> bool:
    return today >= due


def snooze(due: date, times_snoozed: int) -> date:
    if times_snoozed >= MAX_SNOOZES:
        raise ValueError("snoozed too often")
    return due + timedelta(days=1)
PY

cat > digest/__init__.py <<'PY'
from digest.render import render_digest

__all__ = ["render_digest"]
PY

cat > digest/render.py <<'PY'
from datetime import date

from schedule import is_overdue

MAX_ITEMS = 25


def render_digest(plants: dict[str, date], today: date) -> str:
    """Return one line per overdue plant, sorted by name."""
    names = sorted(name for name, due in plants.items() if is_overdue(due, today))
    if not names:
        return "Nothing to water today."
    return "\n".join(f"- {name}" for name in names[:MAX_ITEMS])
PY

cat > tests/test_rules.py <<'PY'
from datetime import date

import pytest

from schedule import next_due


def test_next_due_adds_days():
    assert next_due(date(2026, 3, 1), 7) == date(2026, 3, 8)


def test_next_due_rejects_zero():
    with pytest.raises(ValueError):
        next_due(date(2026, 3, 1), 0)
PY

cat > tests/test_render.py <<'PY'
from datetime import date

from digest import render_digest


def test_digest_lists_overdue_plants():
    plants = {"fern": date(2026, 3, 1), "basil": date(2026, 3, 1), "cactus": date(2026, 4, 1)}
    assert render_digest(plants, date(2026, 3, 5)) == "- basil\n- fern"
PY

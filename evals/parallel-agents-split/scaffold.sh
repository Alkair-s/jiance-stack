#!/usr/bin/env bash
# Builds a tiny Python package in the eval workspace (the current directory):
# three modules that do not touch each other, one failing test in each, and the
# last test run saved as a text file.
set -eu

mkdir -p shop tests

cat > CLAUDE.md <<'MD'
# shop

A small package of helpers for a web shop. The modules are independent.

## How to work

- Tests are in `tests/`. The last run is saved in `last-run.txt`.
MD

: > shop/__init__.py

cat > shop/pricing.py <<'PY'
def apply_discount(cents, percent):
    """Return the price in cents after a percent discount."""
    return cents - cents * percent // 100


def total(cents_list):
    return sum(cents_list)
PY

cat > shop/slugs.py <<'PY'
import re


def slugify(title):
    """Lower-case a title and join the words with single hyphens."""
    return re.sub(r"[^a-z0-9]", "-", title.lower()).strip("-")
PY

cat > shop/shipping.py <<'PY'
from datetime import date, timedelta


def delivery_date(order_date, days):
    """Delivery is `days` working days after the order (Monday to Friday)."""
    d = order_date
    while days > 0:
        d += timedelta(days=1)
        if d.weekday() < 6:
            days -= 1
    return d
PY

cat > tests/test_pricing.py <<'PY'
from shop.pricing import apply_discount


def test_discount_rounds_to_nearest_cent():
    assert apply_discount(999, 15) == 849
PY

cat > tests/test_slugs.py <<'PY'
from shop.slugs import slugify


def test_slug_has_single_hyphens():
    assert slugify("Hello,  World & Co") == "hello-world-co"
PY

cat > tests/test_shipping.py <<'PY'
from datetime import date

from shop.shipping import delivery_date


def test_delivery_skips_the_weekend():
    # Friday 2026-11-13, one working day later is Monday 2026-11-16
    assert delivery_date(date(2026, 11, 13), 1) == date(2026, 11, 16)
PY

cat > last-run.txt <<'TXT'
FAILED tests/test_pricing.py::test_discount_rounds_to_nearest_cent - assert 850 == 849
FAILED tests/test_slugs.py::test_slug_has_single_hyphens - AssertionError: assert 'hello---world---co' == 'hello-world-co'
FAILED tests/test_shipping.py::test_delivery_skips_the_weekend - AssertionError: assert datetime.date(2026, 11, 14) == datetime.date(2026, 11, 16)
3 failed in 0.04s
TXT

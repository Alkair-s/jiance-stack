#!/usr/bin/env bash
# Builds a tiny Python tool whose settings live in an INI file, with a test.
set -eu

mkdir -p tidytool tests

cat > CLAUDE.md <<'MD'
# tidytool

A small tool that renames files by a pattern. Settings live in `settings.ini`.
Run the tests with `python -m unittest discover tests`.
MD

cat > settings.ini <<'INI'
[rename]
pattern = {date}_{name}
lowercase = true
max_length = 80

[paths]
inbox = ./inbox
INI

cat > tidytool/__init__.py <<'PY'
PY

cat > tidytool/settings.py <<'PY'
import configparser


def load(path="settings.ini"):
    parser = configparser.ConfigParser()
    parser.read(path)
    return {
        "pattern": parser.get("rename", "pattern"),
        "lowercase": parser.getboolean("rename", "lowercase"),
        "max_length": parser.getint("rename", "max_length"),
        "inbox": parser.get("paths", "inbox"),
    }
PY

cat > tests/test_settings.py <<'PY'
import unittest

from tidytool.settings import load


class SettingsTest(unittest.TestCase):
    def test_values(self):
        s = load("settings.ini")
        self.assertEqual(s["pattern"], "{date}_{name}")
        self.assertTrue(s["lowercase"])
        self.assertEqual(s["max_length"], 80)
        self.assertEqual(s["inbox"], "./inbox")


if __name__ == "__main__":
    unittest.main()
PY

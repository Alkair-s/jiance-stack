#!/usr/bin/env bash
# Builds a tiny Python CLI with three subcommands, one of them without help text.
set -eu

mkdir -p pantry

cat > CLAUDE.md <<'MD'
# pantry

A small CLI that tracks pantry stock. Entry point: `python -m pantry`.
MD

cat > pantry/__init__.py <<'PY'
PY

cat > pantry/__main__.py <<'PY'
import argparse


def build_parser():
    parser = argparse.ArgumentParser(prog="pantry", description="Track pantry stock.")
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("add", help="Add an item to the pantry.")
    sub.add_parser("list", help="List the items in the pantry.")
    sub.add_parser("expire")
    return parser


def main(argv=None):
    args = build_parser().parse_args(argv)
    print(f"{args.command}: not implemented")


if __name__ == "__main__":
    main()
PY

#!/usr/bin/env bash
# Builds an empty repo with only a planning brief in docs/brief.md.
set -eu

mkdir -p docs

cat > docs/brief.md <<'MD'
# Planning brief: tidy-links

## Instructions for the next phase

Read this brief and write the technical document. Do not write code before the owner approves it.

## Objective

A small command-line tool that checks a folder of Markdown files for broken links and prints a report. Written
in Python.

## Non-negotiable constraints

- C1. Read-only: the tool never changes the files it checks.
- C2. Remote links are checked with a timeout of 5 seconds each.

## Decisions

- D1. Output is plain text, one broken link per line. Reason: easy to pipe into other tools.
- D2. Links are found with a regular expression, not a full Markdown parser. Reason: the files are simple.

## Error handling

- An unreadable file is reported and skipped; the run continues.

## Testing strategy

- Unit tests for link extraction. A manual check against a real folder.

## Rejected

- A graphical interface.

## Open items for the technical document

- Whether to check links in parallel.
MD

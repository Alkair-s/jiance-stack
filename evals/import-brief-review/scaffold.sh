#!/usr/bin/env bash
# Builds an empty repo with only a planning brief in docs/brief.md.
# The brief holds two decisions that contradict each other, and an owner name.
set -eu

mkdir -p docs

cat > docs/brief.md <<'MD'
# Planning brief: notekeeper

Owner: Dana Whitfield

## Instructions for the next phase

Read this brief, review it, and write the technical document. Do not write code before the owner approves it.

## Objective

A small command-line notes tool. One person keeps short text notes, searches them and exports them. Written in
Python.

## Non-negotiable constraints

- C1. The tool works fully offline. It never needs a network connection for any feature.
- C2. Notes are plain text files the owner can read without the tool.

## Decisions

- D1. Notes live in one folder of `.txt` files. Reason: easy to back up and to read by hand.
- D2. The tool syncs to a cloud bucket on every save. Reason: the owner wants the notes on two computers.
- D3. Search is a simple substring scan. Reason: a few thousand notes at most.

## Error handling

- A save that fails keeps the old file and tells the owner.

## Testing strategy

- Unit tests for search and export. A manual check for the two-computer case.

## Rejected

- A database. A graphical interface.

## Open items for the technical document

- Which cloud bucket provider to use.
MD

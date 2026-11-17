# Planning brief template

Fill every section from the conversation. Each section has one line on its purpose, then a neutral example. The
examples describe an imaginary tool and are only there to show the shape. Replace them completely.

---

# <Project name>: Planning brief

**Phase:** Plan (1 of 3: Plan, Technical document, Implementation)
**Date:** <date>
**Intended reader:** the agent that runs the next phase. This document is its input.

## 1. Instructions for the next phase

Purpose: tell the next agent what this document is and what to do with it. It opens the file so it is read first.

Example:

> This is the output of a planning session. It is not the technical document. It is the validated set of design
> decisions, with the reasoning behind each, that the technical document must build on. In order: (1) review
> every decision and flag anything unworkable, contradictory or better done another way, without changing it
> silently; (2) draw the architecture; (3) write the full technical document; (4) do not write application code
> from this brief alone. The owner reviews the technical document before implementation starts.

## 2. Objective

Purpose: say what the project does and for whom, so every later choice can be checked against it.

Example: A command line tool that copies one folder to another on the same machine and keeps dated snapshots the
user can restore. One user, no server, no network.

## 3. Non-negotiable constraints

Purpose: the limits no decision may break. Each one is short and checkable.

Example:

- Must run without administrator rights.
- Must never modify the source folder.
- Ships as one executable file for Linux and macOS.

## 4. Decisions

Purpose: record each choice with its reason, so the next phase can judge it instead of guessing. Three labelled
parts each time.

Example:

### 4.1 Implementation language: Go

**Decision:** Write the tool in Go.
**Reasoning:** One static binary and simple cross compiling, which the constraints require.
**Known limitation:** The binary is larger than an equivalent C program.

## 5. Reversed decisions

Purpose: stop the next phase from reopening a question the owner already settled the other way. Both positions
and the reason for the change.

Example:

### 5.1 Snapshot format: reversed, do not reopen

**First position:** one compressed archive per snapshot.
**Final position:** a hard-linked folder tree per snapshot.
**Why it changed:** restoring one file from an archive means unpacking the whole archive; a tree restores by
copying a folder.
**Rule:** do not bring the archive format back as the default.

## 6. State model (or core concept table)

Purpose: the one authoritative description of the main entity and its states or the main concepts, where the
project has one. If the project has none, write "Not applicable" and one line why.

Example:

| State | Meaning | Becomes next when |
|---|---|---|
| pending | copy is running | all files are copied |
| complete | every file verified | pruned by the retention rule |
| failed | run stopped early | removed by the next run |

## 7. Modules and boundary rule

Purpose: the pieces of the system and how they may talk to each other, when the owner has a structure in mind.
Say what each piece is for, not how it works inside.

Example:

- `scan`: lists the files to copy.
- `store`: writes and reads snapshots.
- `prune`: decides which snapshots to remove.

Boundary rule: a module calls another only through its documented public interface, never its internals.

## 8. Error-handling requirements

Purpose: what the system must do when something goes wrong, so failures are designed and not discovered.

Example:

- A file that cannot be read is skipped and listed in the report; the run exits non-zero.
- Out of disk space stops the run and marks the snapshot failed.
- Interruption leaves the snapshot pending; the next run cleans it up.

## 9. Testing strategy

Purpose: how each part will be verified, and what honestly cannot be automated.

Example:

- Pruning rules and path handling: unit tests with a temporary folder.
- End to end: back up a small tree, change one file, back up again, check the unchanged files are shared.
- Remote storage: not tested, because it needs accounts. Covered by a manual checklist if it is ever added.

## 10. Explicitly rejected

Purpose: ideas that were considered and refused, so they are not added back "for completeness". One line of
reason each.

Example:

- Remote storage backends: too much scope for a single-user tool.
- A background process that watches the folder: not needed for on-demand backups.

## 11. Open items for the technical document

Purpose: things left open on purpose. The next phase decides them and justifies the choice.

Example:

- How many snapshots to keep by default.
- The snapshot folder naming format.
- The format of the report file.

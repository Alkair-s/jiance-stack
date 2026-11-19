---
name: import-brief
description: "Use when a planning brief for a new project is in the repo: review it, check toolchain and dependency versions live, then write the technical document, contracts, router and module CLAUDE.md files, decisions, progress and principles, and stop for approval before any code."
---

# Import brief

A planning brief holds the owner's decisions and the reasons for them. It was written in a separate chat, away
from the code, so it may hold choices that cannot all be true, cannot be built as written, or have a simpler
alternative. This skill turns the brief into the project's documents without changing what the owner decided,
and stops before any code.

**Core principle:** the owner's brief is a set of decisions, not a draft you may tidy. Anything you would change,
you flag and the owner decides. Nothing is changed silently.

## Before you start

1. Find the brief (usually `docs/brief.md`; ask if there is more than one candidate). Read all of it.
2. Read `../../principles/defaults.md`, and the templates in `../../templates/`: `CLAUDE.root.md`,
   `CLAUDE.module.md`, `contract.md`, `DECISIONS.md`, `PROGRESS.md`, `TECHNICAL.md`, `TEST_CHECKLIST.md`.
3. The repo should be empty of application code. If code exists, this is an existing project: use
   `jiance-stack:onboard-project` instead.

## Step 1: Review the brief

Read it as a skeptical engineer and list every point that is:

- **Unworkable:** cannot be built as written (a missing capability, a limit that cannot be met).
- **Contradictory:** two statements that cannot both hold (for example "keeps every sensor reading for ten
  years" and "runs on a board with 64 MB of storage"), including a decision against a constraint.
- **Better done another way:** works, but a simpler or safer option exists.
- **Thin:** a decision with no reason, or an open item the technical document cannot avoid answering.
- **Personal data:** the owner's name, device models, local paths, accounts or emails that would land in a
  tracked file (see Step 4). List them by kind, never the value.

See `references/review-checklist.md` for what to look for. Then:

1. Show the owner the list in one message: each point quoted from the brief, why it is a problem, and your
   recommendation. Do not edit the brief and do not write either side of a contradiction into a document as if
   it were settled.
2. Resolve the points with the one-question method of `jiance-stack:brainstorming`: one question per message,
   2 to 4 labelled options, your recommendation first, the contradiction or choice stated in plain words.
   Start with contradictions and unworkable points, because their answers change the rest.
3. Record every answer. It becomes a review decision in `DECISIONS.md` (Step 4), next to the brief's own
   decisions, marked as made in review.
4. Do not start Step 3 for a section until the points that affect it are answered. A point the owner defers
   becomes an open item, written as such in the document.

Reversed decisions the brief marks as not to be reopened stay closed. Mention one only if it contradicts a
constraint.

## Step 2: Check versions live

Every toolchain, runtime and dependency the brief names, and every one you would add to write the technical
document, is a claim about the world today. Run `jiance-stack:dependency-hygiene` for them: newest stable,
checked live, not deprecated, OSV result, written down with source and date. Never from memory.

If you cannot check (no shell or no network), write the version as unverified with the exact check to run, and
tell the owner. Do not write a remembered version as current.

## Step 3: Write the technical document

Copy `../../templates/TECHNICAL.md` to `docs/TECHNICAL.md` and fill it from the brief and the review answers:

- Keep the template's section order: how to use this document, summary, constraints, architecture, core flows
  with diagrams, threading and concurrency, schemas, error matrix, security and privacy invariants, targets table
  (target, hard limit, how to measure), testing strategy, known limitations, review focus, glossary.
- Every rule line gets a "because". A rule without a reason is a guess; ask the owner or mark it open.
- Use RFC 2119 words (MUST, SHOULD, MAY) deliberately.
- Every brief decision, constraint and error-handling requirement lands in a section. Open items from the brief
  are answered here, or stay open with a note on who decides.
- Keep it near 300 lines (P14). Put long detail in `docs/modules/` and link it.
- Delete a section only with a one-line note in the section index saying why it does not apply.

## Step 4: Write the rest of the project files

From the technical document, write:

1. **Module contracts** `docs/contracts/<module>.md` from `../../templates/contract.md`, one per module in the
   architecture section. Anything the document does not answer is written as "Open question: ...".
2. **Root router** `CLAUDE.md` from `../../templates/CLAUDE.root.md`, and one `<module>/CLAUDE.md` per module from
   `CLAUDE.module.md`, importing its contract.
3. **`DECISIONS.md`** from `../../templates/DECISIONS.md`: the brief's decisions with reasons, the review
   decisions from Step 1 marked as such, and the rejected list.
4. **`PROGRESS.md`** from `../../templates/PROGRESS.md`: milestones, each item with its Verify command, and
   a "Next session must know" line.
5. **Principles:** copy `../../principles/defaults.md` to `principles/defaults.md` unchanged and add an empty
   "Project overrides" section below it. Changing a default principle needs the owner's approval.
6. **`TEST_CHECKLIST.md`** from `../../templates/TEST_CHECKLIST.md`, only when the project has a real target the
   unit tests cannot cover (a device, hardware, a deployment). Skip it and say so otherwise.
7. **`BUILD_AND_RELEASE.md`** from `../../templates/BUILD_AND_RELEASE.md` (filled from the technical document's toolchain
   section), only when the project is built and released as an artifact. `jiance-stack:manual-release` follows it for
   the release steps. Skip it and say so otherwise.

Personal data in the brief (the owner's name, device models, local paths, accounts, emails) stays out of every
tracked file unless the owner says otherwise. Write "the owner" instead. If the brief needs a name to make
sense, ask first.

## Step 5: Stop for approval

Do not write application code. Finish with:

- the list of files written;
- the review decisions made and the open items left;
- the versions checked (one evidence line each, per `jiance-stack:dependency-hygiene`) and any unverified;
- which optional files were skipped and why;
- personal data found in the brief and left out (by kind, not the value);
- the words: no application code before the owner approves the technical document.

Then wait. Approval is the owner saying so after reading the document. The first milestone starts only after it.

## Red flags: stop

- You picked a side of a contradiction because it seemed obvious.
- You rewrote a brief decision in the document without a review decision recording it.
- A version number in a document that you did not check live.
- The owner's name, a device model or a local path in a tracked file.
- A rule with no reason.
- You started a module or wrote code "to see if it works".

## Related skills

- `jiance-stack:brainstorming` for the review questions.
- `jiance-stack:dependency-hygiene` for every version.
- `jiance-stack:verification-before-completion` before you say the documents are done.

---
name: run-milestone
description: "Use to run the next milestone of a project's PROGRESS file: plan it, get approval, build task by task with the testing rule, run each verify command and paste its real output, tick boxes only when verify passes, and end with a next-session note."
---

# Run a milestone

A project's `PROGRESS.md` lists milestones, each a set of boxes with a `Verify:` command. This skill runs one
milestone from plan to closed boxes, and keeps `PROGRESS.md` true: a box means "the command ran and passed".

**Core principle:** a box is ticked only when its Verify command ran in this session and its real output is in
the log. A tick without output is a claim, not a result (P4).

## Before you start

1. Read `PROGRESS.md` first: the current state, "Next session must know", the milestones and the log.
2. Read the project's `CLAUDE.md`, then the module files, contracts and technical document sections the
   milestone touches.
3. Pick the first milestone with an open box, unless the owner names one. If the technical document is not yet
   approved, stop: the first milestone starts only after the owner approves it (see `jiance-stack:import-brief`).
4. Work on a branch for the milestone. Use `jiance-stack:using-git-worktrees` if isolation is needed.

## Step 1: Plan, then get approval

Run `jiance-stack:writing-plans` for the milestone: one task per behaviour, each with its test, its files and
the Verify command of the box it serves. Show the plan to the owner and wait for the OK before any code.
A plan that adds a new dependency or a helper the contracts do not name needs the approval points
(`jiance-stack:dependency-hygiene`, `jiance-stack:helper-gate`).

## Step 2: Build task by task

Execute the plan with `jiance-stack:subagent-driven-development` when subagents are available, or
`jiance-stack:executing-plans` when they are not or the owner chose inline work. Every task follows
`jiance-stack:testing`: a test that fails first, the smallest change, the test passing. A bad test is replaced
by a recorded substitute with its reason, in the test checklist or the log.

**Invoking this skill is asking for subagents.** When the owner asks to run a milestone, they are asking for
the implementer and reviewer subagents that `jiance-stack:subagent-driven-development` uses. Spawn them with the
Agent tool; do not do their job inline and do not ask first. If the Agent tool is not available, use
`jiance-stack:executing-plans` and say so.

If the code for the milestone already exists (written earlier or by someone else), do not skip to ticking. Skip
only the build in Steps 1 and 2, never the scope check: state which boxes and files the milestone covers, check
them against its plan or `PROGRESS.md`, and ask the owner only when they disagree. Write tests first for any
behaviour that has none, then go to Step 3.

## Step 3: Run every Verify command

For each open box, in order:

1. Run its Verify command, in full and fresh, as `jiance-stack:verification-before-completion` requires.
2. Read the whole output and the exit code.
3. Paste the real output (the summary line and any failure) into the log entry for this session.
4. Tick the box (`- [x]`) only if it passed. A failure leaves the box open: fix the cause with
   `jiance-stack:systematic-debugging`, rerun, paste the new output.

A Verify that is a manual check (a checklist item, a device test) is run by the owner or with them; record the
result they give. Do not tick it on your own reading.

### When a Verify command cannot run

No shell, no device, a missing service: the box stays open. Do not tick it, and do not replace the command
with a code read unless you write it as a recorded substitute with its reason and what it does not prove.
Then:

- open your final reply with `Unverified:`, followed by which boxes are open and why;
- give each command exactly as written in `PROGRESS.md`, so the owner or the next session can run it;
- use none of "done", "passes", "closed" or "milestone complete".

## Step 4: Update PROGRESS.md

In the same commit as the work (P13):

1. Ticked boxes, and only those whose output is in the log.
2. A log entry at the top (newest first): the date, what was done, the Verify output or where it is, and what
   stays open.
3. "Current state" brought up to date.
4. "Next session must know", replaced not appended: one to three lines of state a new session cannot guess. The
   log entry ends with the same line, written as `Next session must know: ...` (for example the commands still
   to run, or the task that is half done).

Merge the milestone branch only after the owner's OK
(`jiance-stack:finishing-a-development-branch`).

## Red flags: stop

- You ticked a box and no Verify output from this session is in the log.
- You ticked a box from an earlier session's output, or from reading the code.
- You wrote "done" for a milestone with an open box.
- The code was already written and you went to Step 3 without checking the milestone scope against the plan.
- The log entry has no "Next session must know" line.
- You wrote code before the owner approved the plan.

## Related skills

- `jiance-stack:writing-plans`, `jiance-stack:subagent-driven-development`, `jiance-stack:executing-plans`
- `jiance-stack:testing` for every task.
- `jiance-stack:verification-before-completion` for every Verify command and the "Unverified:" rule.
- `jiance-stack:systematic-debugging` when a Verify fails.

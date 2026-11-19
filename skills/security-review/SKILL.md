---
name: security-review
description: "Use before a project's first release, or when asked for a jiance-stack security review: check the code against the project's security invariants and review focus, report findings to the owner before any fix, fix test-first, and write accepted risks into known limitations."
---

# Security review

A project writes down what must always hold (security and privacy invariants) and which inputs are most likely to
break (review focus). This skill checks the code against those lists before the first release, and the owner
decides what happens to every finding.

**Name clash.** Claude Code has a built-in `/security-review` that reviews the pending diff only. It is not this
skill: this one reviews the whole code against the project's own documents. Call it by its full name,
`jiance-stack:security-review`.

**Invoking this skill is asking for subagents.** Spawn the reviewers in Step 2; do not review inline instead and
do not ask first. Claude Code's own default of spawning subagents only on request is met by this skill being
invoked. Only if the session has no Agent tool at all, say so and review each angle yourself in turn.

## Step 1, Collect what to check

Read the project's technical document (`docs/TECHNICAL.md`, or the file the router `CLAUDE.md` names):

- section 8, Security and privacy invariants: each MUST or MUST NOT line is one check;
- section 12, Review focus: each numbered input is one check, with its named test;
- section 11, Known limitations: what the owner already accepted (do not re-raise these as new findings, but
  say if the code no longer matches one);
- the module contracts in `docs/contracts/` for the same topics.

If there is no technical document, or section 8 is empty, stop and tell the owner. Do not invent invariants.

## Step 2, Review

Spawn reviewers as `jiance-stack:interrogate` does (Step 3 and `../interrogate/references/`): one per angle,
launched together in a single message with the Agent tool, `subagent_type: general-purpose`, read-only, each with
an explicit `model` from `../../config/models.md` (alternate `reviewer-a` and `reviewer-b`; only `opus` and
`sonnet`, never `haiku` or a pinned old ID). Reuse its reviewer prompt template and security rubric; do not copy
them here. Angles:

1. **Security**, over the whole code (not a diff): every invariant and review-focus line, plus secrets in
   tracked files, input validation at each boundary, logging of sensitive data, dependency and permission use.
2. **Correctness of the review-focus inputs**: does each one behave as the document says, and is it pinned by a
   test that exists and passes?

Each reviewer returns findings as `file:line`, the invariant or focus item it breaks, and the execution path that
shows it. A finding without a path is a suspicion; mark it so. A reviewer that finds nothing says which checks it
ran.

## Step 3, Report to the owner (approval point)

**A security finding goes to the owner before any fix.** Merge duplicates, then report:

- each finding: `file:line`, the invariant it violates (quote the line), the path that shows it, and a severity
  from `jiance-stack:interrogate`'s labels: `critical` (a broken invariant: a leak, a bypass, data loss),
  `warning` (a weakness that is not exploitable yet) or `nit`; a suspicion with no path is marked so;
- the invariants and review-focus items checked with no finding, one line each;
- for each finding, a proposed choice: fix now, or accept as a known limitation.

Then stop and wait. Do not edit code, tests or documents in this step. The review itself changes no file.

## Step 4, Fix, test first

For each finding the owner chose to fix, follow `jiance-stack:testing`: write the narrowest test that shows the
problem, watch it fail for the right reason, make the smallest fix, rerun and show it pass. A fix that would add a
new helper goes through `jiance-stack:helper-gate` first. Quote real test output.

## Step 5, Record accepted risks

For each finding the owner accepts, add a numbered entry to the technical document's Known limitations
(section 11): what is affected and why it was accepted, in the document's own format. Add nothing the owner did
not accept. If the code or a test pinned to a review-focus item changed, say so in the project's progress log.

End with a short summary: findings fixed (with test), accepted (with limitation number), still open.

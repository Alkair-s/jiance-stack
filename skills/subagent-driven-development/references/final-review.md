# Final Review and Finish

> Adapted from obra/superpowers `skills/subagent-driven-development/references/final-review.md` at `2ce8aa1` by Jesse Vincent, MIT License. See NOTICE and UPSTREAM.md.

Part of jiance-stack:subagent-driven-development. Every task in the plan is
complete.

Paths: markdown links and `../` paths in this file are relative to this file; `bash scripts/...` commands run from
the skill base directory (`skills/subagent-driven-development`).

The final whole-branch review gets a package too: run
`bash scripts/review-package PLAN_FILE MERGE_BASE HEAD` (MERGE_BASE = the commit the
branch started from, e.g. `git merge-base main HEAD`) and include the
printed path in the final review dispatch, so the final reviewer reads
one file instead of re-deriving the branch diff with git commands. Dispatch
with the Agent tool on the `final-reviewer` role of `../../../config/models.md` (see SKILL.md's Model Selection), using
jiance-stack:requesting-code-review's
[code-reviewer.md](../../requesting-code-review/code-reviewer.md) (if that skill is not available, use
[task-reviewer-prompt.md](../task-reviewer-prompt.md) aimed at the whole branch). Ask it to flag any new helper
that is neither in the plan's "New helpers" lists nor ledgered with a helper-gate verdict (Important), and any
planned approval point with no `Approval:` ledger line (Critical); it applies gates.md. Point it at
the ledger's deferred-minor, parked, `Helper-gate:` and `Approval:` lines so it can triage which must be
fixed before merge.

If the final whole-branch review returns findings, dispatch ONE fix subagent
with the complete findings list - not one fixer per finding.
Per-finding fixers each rebuild context and re-run suites; a real
session's final-review fix wave cost more than all its tasks combined.
Then run exactly one scoped re-review of the fix wave
(`bash scripts/review-package PLAN_FILE FIX_BASE HEAD` over the fix range,
[re-review-prompt.md](../re-review-prompt.md)).
Adjudicate any residual findings as in the fix loop's breaker
(references/fix-loop.md): park with rulings, or rule on the load-bearing
ones and ledger what you decided. Only the five things that stop a running
plan (top of SKILL.md: destructive or irreversible actions, security-sensitive actions, side effects outside the
worktree, a plan so broken every path is a guess, and the owner's approval points) stop you here. There is no second fix wave -
residual load-bearing findings surface to your human partner when
finishing-a-development-branch presents the options.

**Approval points stay out of the fix wave.** The approval points are the ones in
[gates.md](../../requesting-code-review/references/gates.md) section 1: the router's list plus the plan's plus the
project's. A finding that a task passed one without the owner's OK, and every security finding, goes to the owner before any fix. The
fix subagent does not fix it and you do not rule on it; ledger `Approval: <point> - asked` and wait for the answer
(see "Not for the breaker" in fix-loop.md). An unlisted, ungated helper goes back through
`jiance-stack:helper-gate` first.

**Open evidence fails the review.** Ask the final reviewer to list every ledger line ending `evidence: open -
closes in Task <M>`. An item with no closing task, or whose closing task is complete but not `proven` or
`guard`, is a failed item (Important at least); it goes to the owner, not into the fix wave.

### Finish

Before you delete anything, collect every ledger line containing `Ruling:` -
preflight rulings, parked findings, breaker adjudications, all of them - into
your final message under "Rulings I made", in the order you made them, each
with what it costs if wrong. The list is exhaustive: if the ledger holds a
ruling, the list holds it. That list is the only place the decisions you
took on your human partner's behalf reach them - they read it and rework
whatever you got wrong. A ruling that dies with the workspace was a decision
made in secret.

When the final whole-branch review is clean and its fixes are merged,
delete this plan's workspace (`rm -rf <workspace>`) - the git history is
the record now. Sibling directories belong to other plans; leave them
alone.

Use jiance-stack:finishing-a-development-branch.

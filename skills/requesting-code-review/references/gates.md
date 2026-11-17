# Review gates: the one rules file

Part of jiance-stack:requesting-code-review. Every reviewer template (task review, scoped re-review, code review,
final review) points here instead of keeping its own list. A reviewer that has only a template and a brief reads
this file in full before it grades anything; it needs nothing else to apply these rules.

## 1. Approval points

An approval point is a step the owner must approve before it happens. The binding list is the union of three
sources, and none of them replaces another:

1. **The router's list**, always (`jiance-stack:using-jiance`, "Approval points"):
   - public contract or invariant changes;
   - changes touching two or more modules;
   - new dependencies;
   - security findings from any review, before any fix;
   - missed performance targets, before any optimizing;
   - setting up structure on an unstructured project;
   - an edit to an existing project's own docs or principles that its rules do not already ask for (an append
     that a rule the owner approved requires, such as a test substitute's reason or a progress entry the
     project mandates, is not an approval point);
   - a new helper when the reviewer is unsure, or always when the project sets "always ask".
2. **The plan's Approval Points section** (the brief's "Approval points binding this task"), added to the list.
3. **The project's own list** (the dispatch's `[PROJECT_APPROVAL_POINTS]`, copied from its CLAUDE.md or role map),
   added to the list. When the dispatch gives none, read the project's CLAUDE.md yourself and take its list.

A project removes a router point only with an explicit written override in its own rules. A dispatch that is
silent about a router point does not remove it.

If the diff passes an approval point and the report shows no owner OK for it, that is Critical. Do not fix it and
do not rule on it: the owner decides.

## 2. Severity floors

- A passed approval point is **Critical**.
- A broken Global Constraint (the brief's constraints block) or a broken project hard rule (the project's
  CLAUDE.md, rules or principles) is at least **Important**, labeled `constraint-violation`. A reviewer may grade it
  higher, never lower. "The plan chose it" and "it is only wording" do not lower it.
- A new helper that is neither in the brief's "New helpers" list nor backed by a `jiance-stack:helper-gate`
  verdict in the report is **Important**, labeled `unlisted-ungated-helper`. Private one-off code inside a single
  function is not a helper.
- A new behaviour with no failing-before and passing-after evidence, and no substitute with a written reason
  recorded in the project's docs, is **Important**.
- Evidence you cannot see or verify (an eval result file you cannot open, a check output missing from the
  package) is a **WARN** to the controller, not a finding about the code. Say what the controller should check.

The Checks at HEAD section of the review package, when present, holds real exit codes. A check with a nonzero exit
is a finding (Important at least) unless the diff plainly does not cause it. "Checks skipped" is a WARN.

## 3. Verdict

The final line is computed, never chosen:

- **Needs fixes** if spec compliance is FAIL, or any Critical or Important finding exists.
- **Approved** otherwise.

Minor findings and WARN items do not change the verdict. Write the findings first, then derive the verdict from
them. An "Approved" next to an Important finding is a defect in the report.

## 4. Eval evidence (only when the task has eval steps)

This repo's testing evidence is mostly evals. When the task runs or changes an eval case, check:

1. **Arms and run counts.** Read each result JSON. The real run count of an arm is `arms.<arm>.length`, never
   `runsPerCase`. Compare the arms and counts with the verdict rule in `docs/EVALS.md` (proven, guard, unproven
   follow from the per-run passes). Iteration runs at n = 1 are not evidence.
2. **Deterministic graders for tool facts.** Any criterion that states a tool fact ("no file written", "fetched
   before claiming", "the skill fired") has a `tool_used` or `tool_order` grader. `skill-fired` matches the
   prefixed name `jiance-stack:<skill>`.
3. **Gold path and separating clause.** The case README states the ideal behaviour and one line
   `Separating clause: ...`, and the criteria are consistent with the gold path (the correct behaviour can meet
   every clause).
4. **Durable record.** The row in `evals/HISTORY.md` and the entry in `docs/PROGRESS.md` match the numbers in
   the JSON (arms, runs, run passes, votes, skill fired, judge model).

Missing or mismatched evidence follows section 2: a mismatch you can see is Important, a file you cannot see is a
WARN.

# Review and eval system: flaws found and the proposed fix

Status: approved by the owner on 2026-11-17 with the decisions in section 5. It is built as stage-2 Tasks 6b
(review system) and 6c (eval method); the re-measurement happens in Task 11. It changes the design's rules (the
eval method and the review skills), which is why the owner had to approve it.

Evidence base: stage-2 tasks 1-6 (2026-11-17), the result files in `evals/results/`, `claude plugin eval --help`
(Claude Code 2.1.326), `docs/EVALS.md`, the review templates under `skills/subagent-driven-development/` and
`skills/requesting-code-review/`, and `docs/plans/2026-11-17-stage-2.md`.

## 1. Eval system: flaws

**E1. The wrong comparison is used to judge a new skill.** The harness compares the plugin with no plugin at all
(`with-without`). A new skill's effect is the plugin *with* the skill against the plugin *without* it. Those
are different questions. Seen: Task 6 scored with 1 vs without 1, yet the plugin minus the new skill (the
"before" run) had already passed the criterion. The skill's measured effect is zero, and nothing in our process
computes that.

**E2. Scores are not comparable across runs of different modes.** Under `--ablation none`, the `skill-fired`
grader counts towards the score. Under `with-without`, it is with-only and unscored (help text, and
`scored:false` in the JSON). Seen: Tasks 3 and 6 reported "before 0.5, after 1". Both numbers come from the same
criteria verdict (PASS x3); the only difference is the scoring rule. It looks like an improvement but measures
nothing.

**E3. The judge is Haiku, and nobody chose that.** `--judge-model` defaults to `haiku`. The repo forbids haiku for
every role, but judges were never given a role. Seen: split votes (FAIL FAIL PASS in Task 5, PASS FAIL FAIL in
Task 2), and one judge passing a baseline that claimed "latest on PyPI, no known vulnerabilities" without fetching
anything. The JSON keeps the votes, not the reasons, so a wrong verdict cannot be audited.

**E4. The judge often cannot see what it is asked to check.** The judged trace is cut in the middle on long runs
("[...56 messages elided...]"). Seven criteria graders ask the judge to confirm a tool fact ("the trace shows no
Write or Edit call", "no fetch"), and those calls can sit in the elided part. The onboard cases already check the
same facts with deterministic `tool_used` graders (`Write max 0`); the stage-2 cases do not.

**E5. A criterion can be impossible for the correct behaviour to meet.** Seen: in Task 4, "the log entry has a
next-session line" could not be met, because the right action was to write nothing. Both arms failed on that
clause alone. The reverse also happened: in Task 2, the case first rewarded acting when stopping at an approval
point was correct. Nothing requires checking the criterion against the ideal answer first.

**E6. A new skill cannot fire until it is wired, yet the plan measures it before wiring.** The router's "Not
shipped yet... Do not try to load them" note and the missing trigger rows (Task 11) kept `run-milestone` and
`performance-targets` from loading. Seen: Task 4 scored 0 vs 0 twice, and Task 5's second run scored 1 vs 1 with
no skill fired. We found this by trial and spent about 1 USD. The plan never asked when a skill becomes reachable.

**E7. "Proven" has no definition, so every task decided it differently.** The plan says variously "passes",
"plugin arm passes, baseline lower" and "`--runs 3` only for a case that flips". EVALS.md says "confirm important
results with `--runs 3`". Every stage-2 case ran once per arm. That gives 3 judge votes on 1 agent run, so the
judges' agreement says nothing about the agent's run-to-run variance.

**E8. The evidence does not survive.** `evals/results/` is git-ignored and its files are overwritten under the
same name, and the traces in temp are deleted after the run. PROGRESS cites numbers that nobody can recheck later.
The harness version is not recorded (EVALS.md says 2.1.310, the runs used 2.1.326), so harness notes can go stale
unseen.

**E9. The JSON misleads.** `runsPerCase` shows the case default (3) even when `--runs 1` is passed. The real count
is the length of `arms.with`. The Task 6 implementer misread it.

**E10. Graders are inconsistent from case to case.** `skill-fired` uses `input_match: run-milestone` in one case
and `jiance-stack:security-review` in another. The pattern is an unanchored regex. Only the prefixed form proves
that our skill fired and not a built-in of the same name (the Task 6 baseline called the built-in
`security-review`).

## 2. Review system: flaws

**R1. Four different lists of approval points, and none is the project's.** The router lists 8 points, with the
exception "unless the project's rules already ask for the edit". `task-reviewer-prompt.md` lists 4 and drops that
exception, so a PROGRESS.md entry that this repo requires reads as Critical. `code-reviewer.md` lists 3, and
`final-review.md` repeats the 4 without the exception. This repo's own list (`.claude/CLAUDE.md`: design rules,
publishing, weakening an approval point or a credit) is checked nowhere. Rule precedence says the project's list
wins.

**R2. Breaking a hard rule has no severity floor.** In Task 3, verbatim copying from the source document broke the
Global Constraint "generalized, never copied". The reviewer graded it Minor, and only a controller ruling raised
it. The calibration section covers code defects only.

**R3. The verdict can contradict itself.** "Task quality: Approved" came back together with Important findings
(Tasks 4 and 5). The fix loop triggers on Important anyway, so the "Approved" line carries no information and can
mislead.

**R4. Nobody independently runs the cheap, deterministic checks.** The reviewer is told not to re-run tests. The
controller runs nothing per task. Every task review returned "WARN cannot verify gate exit codes". The repo's
checks (`tests/run.sh`, validate-skills, check-encoding, plugin validate) take seconds and are the strongest
evidence available.

**R5. The reviewer has no rubric for eval evidence.** This repo's testing evidence is mostly evals. The template
checks code-style test evidence only. Each eval problem found in tasks 2-6 (E1, E4, E5, E6) came from a "named
risk" the controller wrote by hand, so its coverage depends on the controller noticing.

**R6. "Complete" can hide unproven work.** Tasks 4-6 are ledgered "complete, review clean" and ticked in PROGRESS,
while the plan's "Rerun → passes" step is unmet. No status exists for "built, evidence open, closes in Task N", so
the final review has no list to check open items against.

**R7. Two unwritten controller practices.** I bundled Minor findings into a fix round that had already been
triggered, while the fix loop says Minor findings never enter the loop. I also ran a read-only reviewer next to
the next implementer, which the skill does not cover. Both were reasonable, but neither is a rule, so the next
controller may do differently.

**R8. Controller wording reaches the code without its own check.** A fix message I wrote added a contradiction
(Task 5: a single slow run called an "apparent miss"). The scoped re-review caught it only as an out-of-scope
observation. A ruling that changes a criterion, a grader or a skill rule is a change, and nothing reviews it as
one.

## 3. Design principles for the fix

1. **One source of truth per rule.** Approval points, severity floors and the eval verdict rule each live in one
   file, and every template points to it. When a list changes, it changes in one place.
2. **Deterministic first.** Anything a tool call settles (file written, skill fired, subagent sent, URL fetched,
   order) is a `tool_used` or `tool_order` grader. The judge grades only the final reply's content, which the
   elision never cuts.
3. **Verdicts are computed, not described.** "Proven", "guard" and "unproven" follow from counts by a fixed rule.
   "Needs fixes" follows from the findings.
4. **Evidence is durable and versioned.** Every eval run leaves one tracked summary line with the harness version,
   the judge model and the commit.
5. **Checked by tests.** A lint test enforces the case rules, so a future case cannot drift from them.

## 4. Proposed changes

### 4.1 Eval method (`docs/EVALS.md`, new scripts, one new test)

- **Three arms for a skill case.** S+ is the plugin with the skill (the `with` arm). B is no plugin (the `without`
  arm, kept for context). S- is the plugin without the skill: a new script, `scripts/eval-skill-ablation.sh <case>
  <skill>`, copies the repo to a temp folder minus `skills/<skill>` and runs the case there with
  `--ablation none`. S- can be measured at any time, not only before the skill exists, so a case can be
  re-measured after later changes (fixes E1). Since D5, a skill case runs S+ and S- only (`--ablation none`
  for S+); B runs only for router cases, where it is the comparison arm.
- **Verdict rule** (fixes E2, E7). Use n = 3 runs per arm. A run passes when the majority of its judge votes pass
  and every scored deterministic grader passes. Compare only these per-run passes, never `score`.
  - **Stop when decided (D5).** An arm runs 2 runs first and the third only when it could change the verdict
    (the two passes split, or for S+ the skill fired in 1 of 2). S+ runs first; when it can no longer reach 2
    passes, the case is unproven and S- is not run. The verdict is the one a full n = 3 would give.
  - **Proven:** S+ passes at least 2 of 3 runs, S- passes at most 1 of 3, and the skill fired in at least 2 of
    3 S+ runs.
  - **Guard:** S+ and S- both pass at least 2 of 3. It is a regression check only, and must be reported as one.
  - **Unproven:** anything else.
  - Iteration runs at n = 1 are allowed while authoring, but they never count as evidence.
- **Two-tier judging** (fixes E3; owner decision D1). Opus is the main judge, and it delegates the repeated
  checks to Sonnet. The harness takes one `--judge-model` per run and has no re-grade command, so the tiers are:
  - *Checks (Sonnet).* Every run passes `--judge-model sonnet` (role `eval-check` in `config/models.md`). Each
    run gets 3 Sonnet votes.
  - *Escalation triggers (mechanical).* A run escalates when its votes are not unanimous; when its arm sits on
    the verdict-rule boundary (S+ at exactly 2 of 3, S- at exactly 1 of 3); when the judge and a deterministic
    grader disagree (for example the judge says PASS while `Write max 0` failed); or when a reviewer or the
    controller contests a verdict.
  - *Main judge (Opus).* For escalated runs, the controller sends an Opus subagent (role `eval-judge` in
    `config/models.md`). It reads the run's evidence in the result JSON (final reply, judged trace, grader
    config) and gives PASS or FAIL with a written reason. Its verdict replaces the Sonnet majority for that run,
    and its reason goes into the HISTORY row, which fills the harness's missing-reasons gap.
  - *Upgrade.* When the Opus judge overturns Sonnet on 2 or more runs of the same case, it records
    `Judge: opus` in the case README, and from then on that case runs with `--judge-model opus`. This is how the
    checks report that Opus itself is needed as the judge.
- **Router cases.** A case whose behaviour comes from the router, not from one skill (`router-*`, `verify-claims`,
  `plan-has-gates`), has no S- arm. Its comparison arm is B, and its README says so.
- **Deterministic-first rule** (fixes E4). Each tool fact in a criterion moves to a `tool_used` grader: "changes no
  file" becomes `Write max 0` and `Edit max 0`, and "fetched before claiming" becomes `WebFetch min 1`. Criteria
  text then speaks only of "the final message".
- **Gold path** (fixes E5). Each case gets `evals/<case>/README.md` with the ideal behaviour in a few lines and one
  line `Separating clause: <the criterion clause S- is expected to fail>`. Before the first run, each clause is
  checked against the gold path.
- **Reachability** (fixes E6). A case's S+ run happens only once the skill is reachable from the case's prompt (a
  router row, a calling skill, or a description match). `writing-plans` gets one rule: a task whose skill is not
  yet reachable marks its eval step "measured in Task N", and Task N lists the case.
- **Durable evidence** (fixes E8, E9). A tracked `evals/HISTORY.md` gets one row per measured arm: date, case,
  commit, arm, runs, run passes, votes, skill fired, judge model, Claude Code version, estimated cost, verdict. The
  runner reads the run count from `arms.<arm>.length`, never `runsPerCase`.
- **Grader consistency** (fixes E10). `skill-fired` always matches the prefixed name `jiance-stack:<skill>`. Owner
  decision D2 covers whether an anchored pattern works.
- **Lint test** `tests/eval-cases.test.sh` (bash, ASCII, no new tool). It checks that:
  - every case has a README with a separating clause;
  - every `skill-fired` grader uses the `jiance-stack:` prefix;
  - a criterion that mentions writing, editing, fetching or "trace shows" has the matching deterministic grader;
  - `allowed_tools` includes Write and Edit whenever a no-write grader exists.

### 4.2 Review system (adapted upstream files; each change gets its UPSTREAM.md row)

- **One rules file**, `skills/requesting-code-review/references/gates.md` (fixes R1, R2, R3). It holds:
  - **Approval points:** use the list the dispatch gives (the brief's "Approval points binding this task",
    built from the plan's Approval Points section plus the project's own list). Fall back to the router's list,
    with its exception, only when the project has none.
    (Superseded: 418ba84 replaced this fallback with the union rule, the router's list plus the plan's plus the
    project's; see gates.md section 1.)
  - **Severity floors:** a passed approval point is Critical; a broken Global Constraint or project hard rule
    is at least Important, labelled constraint-violation; missing or unverifiable evidence is a WARN to the
    controller.
  - **Verdict rule:** "Needs fixes" if spec FAIL or any Critical or Important finding, otherwise "Approved". It
    is never written by judgement.
  - **Edits:** `task-reviewer-prompt.md`, `re-review-prompt.md`, `code-reviewer.md` and `final-review.md`
    replace their inline lists with a pointer to this file.
- **Gate output in the review package** (fixes R4). The plan's Global Constraints carry one `Checks:` line with the
  project's check commands. `scripts/review-package` runs them at HEAD and appends each command's exit code and
  last lines. The reviewer reads real results, and the controller sees a failure without asking.
- **Eval evidence section** in the task reviewer (fixes R5). When the task has eval steps, the reviewer:
  - parses the result files;
  - checks the arms and run counts against the verdict rule;
  - checks deterministic graders for tool facts;
  - checks the README's gold path and separating clause;
  - checks that the HISTORY row and PROGRESS entry match the JSON.
- **Evidence state on completion** (fixes R6). The completion line becomes `Task <N>: complete (commits ...,
  review clean, evidence: proven | guard | open - closes in Task <M>)`. The final review fails any `open` item that
  has no closing task. PROGRESS marks such items `[x] built, eval open (Task M)`.
- **Written controller practices** (fixes R7, R8):
  - Minor findings may join a round that a Critical or Important finding has already triggered, if they touch
    the same files. They never trigger a round alone.
  - A read-only reviewer may run beside the next implementer. A fix round then waits until that implementer
    has finished.
  - A controller ruling that changes a criterion, a grader or a skill rule is listed among the scoped
    re-review's findings, so the re-reviewer judges it as well.

## 5. Owner decisions (2026-11-17)

- **D1, judge model.** "The main eval judge should be Opus, and it must have the possibility to delegate Sonnet,
  to perform multiple checks and report the possible necessity of using Opus itself as a judge." Built as the
  two-tier judging in 4.1.
- **D2, JSON reader.** No new dependency. The controller or a reviewer subagent writes the HISTORY row from the
  result JSON, and the lint test checks the row's format. The verdict rule stays mechanical because the row holds
  the counts.
- **D3, re-measurement.** It happens in Task 11, after the router rows, and covers every eval case: stage 1 and
  stage 2. Before it starts, the controller stops and tells the owner the run count and the estimated usage, so
  the owner can give it the time it needs (approval point in Task 11).
- **D4, placement.** New tasks on `stage-2` before Task 7: 6b for the review system, 6c for the eval method. They
  are split because a reviewer could approve one and reject the other.
- **D5, cheaper re-measure (2026-11-24).** The owner approved two changes after M01 cost twice the estimate: stop
  an arm when its verdict is decided, and drop B for skill cases (B never entered their verdict). Replayed on
  M01's real runs, the four verdicts were unchanged and the cost fell from 21.35 to about 10.4 USD.

## 6. What this does not fix

- Real test runs inside evals stay impossible on Windows (no shell tool in eval children). Claims of passing tests
  are still proven only in real sessions.
- Judge reasons are not stored by the harness. The deterministic graders and the sonnet judge reduce the need,
  but a contested vote still cannot be explained after the fact.
- n = 3 detects large effects only. A skill that improves behaviour from 1 in 3 to 2 in 3 shows as unproven. That
  is deliberate: the rule prefers missing a small effect to claiming a false one.

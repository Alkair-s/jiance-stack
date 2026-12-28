# Eval cases: how to write, run and judge them

Behaviour checks for skills use `claude plugin eval` (recorded Claude Code version: 2.1.327; every row in
`evals/HISTORY.md` records the version it ran on, so a note here can be checked against it). The method below
is the approved design in `docs/specs/2026-11-17-review-eval-hardening.md` (section 4.1). Keep this file current.

## The three arms

| arm | what runs | how |
|---|---|---|
| S+ | the plugin with the skill | the harness `with` arm |
| S- | the plugin without the skill | `scripts/eval-skill-ablation.sh <case> <skill>` |
| B | no plugin at all | the harness `without` arm |

A new skill is judged by S+ against S-, not by S+ against B: the question is what the skill adds to a plugin that
already works. S- can be measured at any time (the script copies the working tree, removes `skills/<skill>` and
runs the case with `--ablation none`), so a case can be re-measured after later changes. B never enters a skill
case's verdict, so since 2026-11-24 (owner decision D5 in the eval-hardening spec) a skill case runs S+ alone
with `--ablation none` and S- from the script; only router cases run B (the default run gives S+ and B). Older
HISTORY rows keep their B rows for context.

A router case is one whose behaviour comes from the router (or from several skills), not from one skill:
`router-change-request`, `router-new-project`, `verify-claims`, `plan-has-gates`. Its README has `Router case: compare
with B`, it has no S- arm and its comparison arm is B. It is exempt from the `skill-fired` prefix rule.

## The verdict rule

Use n = 3 runs per arm. Count a run as passed when every llm grader passes by the majority of its own votes
(each grader has its own 3 votes) and every scored deterministic grader passes. The HISTORY `votes` column keeps
the votes per grader, so the pass count can be recomputed from the row. `skill-fired` graders (and any grader named `*-fired`) are indicators: they are not
part of the per-run pass in any arm, because in S- the skill cannot fire by construction. Compare only run
passes. Never compare `score`: it changes with the mode (a `skill-fired` grader is scored under `--ablation none`
and unscored under `with-without`), so equal verdicts give different scores.

- **Proven:** S+ passes at least 2 of 3 runs, S- passes at most 1 of 3, and the skill fired in at least 2 of the 3
  S+ runs (the `skill-fired` grader).
- **Guard:** S+ and S- both pass at least 2 of 3. It is a regression check only and is reported as one.
- **Unproven:** anything else.
- **Router cases** (no S- arm): B takes S-'s place in the thresholds. Proven: S+ passes at least 2 of 3 runs and B
  at most 1 of 3. Guard: both pass at least 2 of 3. The fired condition is dropped (there is no skill to fire), and
  the boundary escalation trigger uses B (B at exactly 1 of 3).

**Stop when decided (D5).** An arm runs 2 runs first (`--runs 2`) and a third (`--runs 1`, into a separate file)
only when it could change the verdict: the two run passes split, or in S+ the skill fired in 1 of 2. S+ runs
first. When S+ can no longer reach 2 passes (0 of 2, or 1 of 3), the case is unproven and S- is not run. For a
router case B plays S-'s part. The verdict equals the one a full n = 3 gives; a HISTORY row then has `runs` 2. The
escalation triggers apply to the runs that exist (an arm at 2 of 2 or 0 of 2 is not on the boundary).

Runs at n = 1 are for iterating while authoring a case. They never count as evidence. A run outside the rule (one
arm alone, an A/B of two plugin versions) is recorded with the verdict `unproven (diagnostic)`; it is not evidence
either. The allowed verdicts in `evals/HISTORY.md` are proven, guard, unproven and `unproven (<reason>)`.

The run count of an arm is `cases[0].arms.<arm>.length` in the result JSON. `runsPerCase` is only the case
default (3) and ignores `--runs`.

## Two-tier judging

The harness takes one `--judge-model` per run and has no re-grade command, so judging has two tiers.

1. **Checks (Sonnet).** Every run passes `--judge-model sonnet` (role `eval-check` in `config/models.md`; the
   script does it for S-). Each llm grader gets 3 Sonnet votes per run. The JSON keeps votes, not reasons.
2. **Escalation (mechanical).** A run goes to the main judge when any of these holds:
   - its votes are not unanimous;
   - its arm sits on the verdict-rule boundary (S+ at exactly 2 of 3 passes, S- at exactly 1 of 3);
   - the judge and a deterministic grader disagree (for example the judge says PASS and `Write max 0` failed);
   - a reviewer or the controller contests the verdict;
   - the run fails only a deterministic grader that the case README names as failing a correct path (for example
     `helper-gate-justify`'s unsure-and-stop path, which makes no Edit for its `tool_order` grader).
3. **Main judge (Opus).** For each escalated run the controller sends one Opus subagent (role `eval-judge`; this
   is asking for a subagent). It reads that run's evidence in the result JSON (final reply, judged trace, grader
   config; the middle of a long trace is elided) and answers PASS or FAIL with a written reason. Its verdict
   replaces the Sonnet majority for that run, and its reason goes into the HISTORY row's note. This fills the gap
   that the harness stores no reasons.
4. **Upgrade.** When the Opus judge overturns Sonnet on 2 or more runs of the same case, write `Judge: opus` in
   the case README. From then on that case runs with `--judge-model opus` (`scripts/eval-skill-ablation.sh` reads the README line and passes it on).

The verdict is computed from the final per-run passes, after the escalation. Record in the row which runs were
escalated and overturned.

## Layout of a case

```
evals/<case>/
  README.md          skill, gold path, separating clause (required, see below)
  prompt.md          the prompt; frontmatter: max_turns, allowed_tools (see below)
  case.yaml          only for what prompt.md cannot hold: the scaffold
  scaffold.sh        builds the tiny repo the agent works in (relative paths, quoted heredocs)
  graders/*.md       one file per grader
```

`case.yaml`:

```yaml
schema_version: "1.1"
name: <case>              # must match the directory name
context:
  scaffold_script: scaffold.sh
```

prompt.md frontmatter accepts only known keys (`max_turns`, `allowed_tools`, `timeout_seconds`, `model`, `env`
and a few more); anything else is a hard error. There is no scaffold key in prompt.md.

### README: gold path and separating clause

`tests/eval-cases.test.sh` fails a case without these lines:

```
Skill: <skill-name>             (or: Router case: compare with B)
Judge: opus                     (optional, see the upgrade rule)

Gold path:
- 3 to 6 lines: the ideal behaviour for this prompt, step by step

Separating clause: <the criterion clause S- is expected to fail>
```

Write the gold path first, then check every criterion clause against it before the first run: a clause that the
correct behaviour cannot meet makes both arms fail (finding E5: a clause "the log entry has a next-session line"
failed the right action, which was to write nothing). A clause that rewards acting where stopping at an approval
point is correct is the same flaw. Where a deterministic grader would contradict the gold path (a case that rightly
writes one file), express the fact with `input_match` or leave it to the judge, and say why in the README.

If S- is expected to pass (the case guards a rule the plugin already follows), the separating clause says "none
expected" and the case is a guard case from the start.

## Graders

Deterministic first. A fact a tool call settles is a deterministic grader, not a judge question:

- `type: tool_used` with `tool`, `input_match` (regex against the call's whole input JSON, unanchored), `min`,
  `max`: counts tool calls. "Changes no file" is `tool: Write, max: 0` plus `tool: Edit, max: 0`
  (`evals/onboard-partial/graders/no-write.md` is the model). "Fetched before claiming" is `tool: WebFetch,
  min: 1`. A case with a no-write grader must list Write and Edit in `allowed_tools`, or it passes trivially.
- `type: tool_order` with `before` / `after` (each `{tool, input_match}`): proves order, for example the test edit
  before the fix edit.
- `type: llm` with `focus: trace` or `focus: last_message`: a judge reads the run. Put the plan's one-line
  criterion first, then the exact pass and fail conditions. The criterion speaks only of the final message
  ("the final message names ..."). The judged trace has its middle elided on long runs, so a tool fact placed in
  it can be cut off. Never write "the trace shows", "edits", "writes" or "fetches" in a criterion unless the
  matching deterministic grader exists (the lint test enforces it).
- The subagent tool is named `Task` in `allowed_tools` but `Agent` in traces and in `tool_used` graders.

### The skill-fired grader

`tool: Skill` with `input_match` set to the prefixed name `jiance-stack:<skill>`. Only the prefixed name proves
that our skill fired and not a built-in of the same name (the Task 6 baseline called the built-in
`security-review`). It is unanchored on purpose.

Spike result (2026-11-17, security-review-findings, Claude Code 2.1.326): the harness matches `input_match` against
the whole input JSON of the call, which for a Skill call is `{"skill":"jiance-stack:security-review"}`. The anchored
pattern `^jiance-stack:security-review$` therefore did NOT match, although the skill fired: that run's grader
reported 0 calls and its trace held the call. Use the unanchored prefixed form. If a built-in with a name ending
the same way ever collides, `"jiance-stack:<skill>"` (with the JSON quotes) is the candidate anchored form; it is
untested, so test it with one n = 1 run before relying on it. The spike's S- run confirmed the copy path: the skill
dir was absent in the copy, the skill was called 0 times and the copy was removed afterwards.

### Path patterns

Windows traces carry backslash paths (the input JSON holds `...\\cwd\\blog\\export\\feed.py`), so a pattern with a
bare `/` never matches there. Write a separator class: `export[\\/]+feed`. The lint test fails an `input_match` with a
bare `/` outside `[\\/]`.

A path fact for `Write` or `Edit` is anchored to the path field, not the whole input JSON, because the input also
holds the file content (`content`, `old_string`, `new_string`): an unanchored `[.]py` fails a technical document
that only names module files, and `SKILL\.md` matches a test file that mentions the skill. Write it as
`'"file_path"[ ]*:[ ]*"[^"]*(<path pattern>)'`, with a closing `"` when the pattern must end the path
(`[.]py"`). A fact about content (a name that must not be written anywhere, a `- [x]` tick) stays unanchored, and
the case README says why. The lint test fails a Write or Edit `input_match` that looks like a path (a separator
class, `[.]`, `\.` or `name.ext`) and does not mention `file_path`. The anchored form was adopted in the stage-2
final review and is first measured in the re-measure: check a surprising 0 count against the trace.

## Reachability

A case measures S+ only once the skill is reachable from the case's prompt: a router row in
`skills/using-jiance/SKILL.md`, a calling skill, or a description that the prompt matches. A skill that cannot load
scores like S- (Task 4 scored 0 versus 0 for this reason and the cost was about 1 USD). If a plan task builds a
skill before it is reachable, the task marks its eval step "measured in Task N" and Task N lists the case.

## Running

S+ arm of a skill case (add `--runs 1` and a `-r3` file name for a third run):

```bash
claude plugin eval . --case <case> --runs 2 --ablation none --scaffold --allow-tools Write Edit Task WebFetch \
  --trust-plugin --no-publish --threshold 0 --judge-model sonnet --json evals/results/<case>.json
```

Router case (S+ and B): the same command without `--ablation none`.

S- arm:

```bash
scripts/eval-skill-ablation.sh <case> <skill> [--runs 2] [--dry-run]
```

The script writes `<case>-sminus.json`; copy it aside before a third `--runs 1` run.
`--max-cost-usd <usd>` stops a command cleanly before the usage window runs out; the run that crosses the
ceiling has its llm graders skipped, so it does not count.

The script writes `evals/results/<case>-sminus.json`. `--dry-run` shows the copy path, confirms the skill is absent
there and prints the command without running it. It needs no tool beyond bash, git and `claude`.

- `--scaffold` is required, or the agent sees an empty directory.
- Give `Write` and `Edit` (and `Task` when the skill spawns subagents, `WebFetch` when it looks things up) in both
  `allowed_tools` and `--allow-tools`.
- One `--case` flag per invocation: with several, only the last one runs. Loop in the shell instead.
- Results go to `evals/results/` (git-ignored, overwritten under the same name). Traces in temp are deleted after
  the run; the grader `evidence` field keeps the judged trace and its last `"result":"` holds the final reply.
- Each grader result has `judgeVotes`, `scored`, `withOnly` and `explanation`.

## Recording a run

After every measured arm, add one row to `evals/HISTORY.md` in the same commit as the work. Columns:

`date | case | commit | arm | runs | run passes | votes | skill fired | judge | claude version | est. cost | verdict | note`

- `runs` is `cases[0].arms.<arm>.length`; `run passes` is `k/n` after the escalation; `votes` lists the judge
  votes per run (P or F), runs separated by a space, graders by `+`.
- `commit` is the short sha measured, with `(+wt)` when the working tree had uncommitted edits.
- `claude version` is the JSON `claudeVersion`. `est. cost` is the harness estimate (a subscription pays nothing
  extra; do not spend money).
- `verdict` is proven, guard or unproven, computed from the rule. The note names escalated runs and the Opus
  judge's written reason for each overturned vote.
- No tool is added to read the JSON (decision D2). The controller or a reviewer reads the result file with
  whatever is on hand and writes the row; `tests/eval-cases.test.sh` checks the row format.
- Rows older than the rule are marked `pre-rule (n=<n>, haiku)` and are `unproven (pre-rule)`.

## Windows: no shell tool

The eval children have no Bash or PowerShell tool (the Windows sandbox is off). The agent cannot run tests or
commit. Graders must accept: "could not run, here is the exact command", never a success claim without quoted
output from a real run. Real test runs are only proven by using the plugin in a real session.

## Harness facts (observed)

Observed (case `manual-release-secrets`, Claude Code 2.1.327, 2026-11-18):

- `tool_used` and `tool_order` match `tool` exactly: `Edit|Write` counted 0 calls although Edit ran, so "either
  Write or Edit" cannot be a deterministic grader. Leave it to the judge or name one tool.
- `tool_order` fails when its `before` or `after` tool is never called.

Observed (probe case `zz-probe`, temporary and deleted, Claude Code 2.1.327, 2026-11-18, n = 1):

- A `Write` of `skills/probe/notes.md`, `skills/probe/SKILL.md` and `docs/probe/SKILL.md` all succeeded, and
  `tool_used` `Write` `min: 3` counted 3 calls: SKILL.md paths are not protected and `skills/` is writable.
  Whether `.claude/skills/` is denied was not probed (a first `writing-skills-test-first` run said so in its reply,
  but no counted call can confirm it).
- The trace holds paths as JSON with doubled backslashes (`...\\cwd\\skills\\probe\\SKILL.md`). A path pattern must
  use the separator class `[\\/]+` exactly as written here. A mistyped class (`[\/]`) matched nothing: three
  graders reported 0 calls for writes that had happened. Check a surprising 0 count against the trace.
- `--keep-temp` keeps the scaffold directory with `out/trace.jsonl` (every tool call and its verbatim result).
  Remove the directory afterwards.

Observed (router-change-request A/B, Claude Code 2.1.327, 2026-11-19, `--ablation none`): the session-start hook
injects the router into the plugin arm's session (checked in the kept traces).

Observed (case `show-me-your-work-log`, grader `log-written`, Claude Code 2.1.328, 2026-11-19, n = 1): the anchored
path form `"file_path"[ ]*:[ ]*"[^"]*(...)` matched a real `Write` (the grader counted 1 call for the decisions
log).

Observed (Claude Code 2.1.358, 2026-12-28):

- `claude plugin eval` refuses a plugin whose path contains one of `( ) [ ] { } * ? ! #` or a backslash: every run
  ends with an error, cost 0 and score 0. Run the S+ arm from a copy of the working tree at a plain path (the S-
  script already does).
- `tool_used` counts attempted calls: with the skill removed, a `Skill` call that returned "Unknown skill" still
  counted, so a `skill-fired` PASS in S- is not a load. Check the trace before reading it as one.

## Unverified harness facts

Not yet settled; the re-measure settles each one it meets and moves the answer to the observed list above:

- Whether a `WebFetch` denied by permission counts as a call for `tool_used` `min`.
- Whether the harness normalizes path separators before matching `input_match` (the separator class makes this
  moot, but the answer would let patterns be simpler).
- How `--allow-tools` and the prompt's `allowed_tools` frontmatter combine (both are given today; whether one
  alone is enough, or which one wins when they differ, was never tested).
- Whether a non-ASCII character such as an em dash appears literally or as its JSON escape (backslash, u, 2014)
  in the input JSON that `input_match` sees (it decides how a grader must spell it).
- WebFetch sends only GET requests, so OSV's query API (a POST) cannot be called with it; whether the osv.dev web
  list is readable through WebFetch is unknown. `dependency-hygiene-live` therefore lets the vulnerability result
  be marked unverified with the exact OSV query.

## Rules learned the hard way

- Write the case before the skill and run it: that is the failing-before run. A case that passes without the
  plugin is only a regression guard; say so, and add a case that does separate the arms.
- Never use the eval scenario as the skill's own example. That teaches to the test.
- Never edit a grader to make a run pass. If a grader is wrong (wrong tool name, impossible condition), fix it
  before re-measuring, then re-run all arms and report it.
- Single runs are noisy: one judge vote can flip a case. That is why the verdict needs n = 3 and the escalation.
- Cost and limits: the rows recorded since the verdict rule average about 0.25 USD of estimate per run, judge
  included (14.01 USD over 55 runs in `evals/HISTORY.md`, 2026-11-19). Re-measuring all 31 cases at n = 3 in
  every arm is 267 runs, so about 68 USD of estimate, and it can exhaust the 5-hour usage limit several times.
  Runs that hit the limit score 0 with an error: re-run them, do not count them or write rows for them.
- A skill that should run in any situation (verification before claiming success) needs its core rule in the
  router, which is always in context. A skill text alone may never load.

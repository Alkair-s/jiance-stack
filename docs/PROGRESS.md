# Progress

The state file for jiance-stack (P13): what is done, what is next, and what was decided on the way. Update it in
the same commit as the work it describes. Newest log entry first.

Design: `docs/specs/2026-10-24-jiance-stack-design.md`. Stage 1 plan: `docs/plans/2026-10-24-stage-1.md`.

## Milestones

### Stage 1: existing projects and core skills (v0.1.0, 2026-10-25)

- [x] Repo skeleton, manifests, LICENSE, NOTICE, UPSTREAM.md, `scripts/validate-skills.sh`
- [x] `scripts/check-encoding.sh` (P3)
- [x] `principles/defaults.md` (P1-P14) and `config/models.md`
- [x] Router `using-jiance` and the session-start hook (warns when superpowers or pstack is installed)
- [x] `testing`, `helper-gate`
- [x] `brainstorming`, `writing-plans`, `executing-plans`, `subagent-driven-development`, `using-git-worktrees`,
      `finishing-a-development-branch`
- [x] `verification-before-completion`, `systematic-debugging`, `requesting-code-review`, `receiving-code-review`
- [x] `how`, `why`, `teach`, `unslop`, `evaluate-principles`
- [x] `interrogate`, `thermo-nuclear-review`, `blast-radius`
- [x] `onboard-project`, `setup-structure`, project templates
- [x] `change-request`
- [x] README, case study, changelog; final whole-branch review and its fix wave
- [x] Published: github.com/Alkair-s/jiance-stack, tag `v0.1.0`

**Open checks for stage 1:**

- [x] Owner: local install check from the marketplace; `/jiance-stack:teach` listed; router injected in a new
      session (2026-11-17, see the log).
- [x] Re-run the unstable eval cases at `--runs 3`: done 2026-11-17. Two follow-ups are open below.
- [x] Run the brainstorming visual companion on a machine with Node.js: scripted check and an interactive
      browser trial both pass (2026-11-17).
- [x] GitHub Release `v0.1.0: stage 1` published (2026-11-17).

**Follow-ups from the 2026-11-17 eval re-run (owner decision before any skill change):**

- [x] `change-request-fix`, "Unverified:" opening: the router's verification rule now makes "Unverified:" the
      first word when nothing ran. Re-run at `--runs 3`: all 3 plugin runs open with "Unverified:"; score still
      0.83 vs 0 (2 of 3 pass), see the next item.
- [x] Fixed 2026-12-28 (router line plus `change-request` step 9, which had asked for an "Expected when you run
      it:" line; 3/3 vs 0/2). `change-request-fix`, predicted results: the failing run (judges 2 FAIL, 1 PASS) ended with "When you run
      `python -m pytest`, you should see 7 passed", a predicted result with no output (criterion 3). Likely cause,
      not proven: the judges keep no reasons and the trace was cleaned up. Option, owner decision before any
      change: one line in the router's verification rule, "give the command, do not predict its result (such as
      'you should see N passed')", then re-run at `--runs 3`.
- [x] `router-change-request`: was 0 vs 0 (the agent onboarded and started a test without asking about intent).
      Decided 2026-11-17 that the behaviour was wrong, not the case. Fixed: `change-request` has a new step 0
      (intent check before onboarding) and the router says the one question comes before onboarding and
      `testing`. Re-run at `--runs 3`: 1 vs 0 (3 of 3 pass, skill fired each time).

### Validation release (v0.2.0, 2026-11-17)

- [x] Stage 1 validated end to end (see the log); no skill changes. Version 0.2.0 stays until new features are
      added and released (owner's decision).

### Stage 2: new projects (v0.3.0, 2026-12-28)

Plan: `docs/plans/2026-11-17-stage-2.md` (approved by the owner, run subagent-driven). Scope follows design §7.5
(owner, 2026-11-17): area 1 plus the remaining area-3 skills. On 2026-11-17 the owner limited the session to
tasks 1-6, then added 6b and 6c (spec `docs/specs/2026-11-17-review-eval-hardening.md`). The owner gave the go
for Tasks 7-12 on 2026-11-18.

Published 2026-12-28 with the owner's OK: `stage-2` merged into `main` (fast-forward), tag `v0.3.0`, GitHub Release
with `planning-brief.zip`.

**Open after 0.3.0 (the list to work from, 2026-12-28):**

- [ ] Re-measure the 10 stage-1 cases still on the old method: helper-gate-new, helper-gate-private,
      how-walkthrough, interrogate-diff, onboard-partial, onboard-rule-wins, onboard-structured,
      onboard-unstructured, testing-bad-test, testing-feature.
- [ ] `dispatching-parallel-agents` does not load in `parallel-agents-split` (0 of 4 runs, three router changes
      tried). Decide: keep it as a known issue, or make the case big enough to justify subagents.
- [ ] The router text changed after 15 cases were measured, and they were not rerun on the final text. Seven on an
      older router: blast-radius-proof, brainstorming-scope, evaluate-principles, dependency-hygiene-live,
      engineering-principles-pick, security-review-findings, verification-skill-encode. Eight that lack only the
      predicted-result line: helper-gate-justify, import-brief-review, parallel-agents-split,
      performance-targets-miss, router-change-request, show-me-your-work-log, technical-writing-doc,
      writing-skills-test-first. Five others were rerun (S+ only, see the log).
- [x] Owner, 2026-12-28: `dist/planning-brief.zip` uploads to claude.ai and writes the brief when called as a slash
      command. A plain message does not start it ("it's set to run only when you invoke it"): claude.ai honours
      `disable-model-invocation`. Kept as designed; the README says to use the command.
- [ ] `verify-claims` passed 3 of 5 S+ runs on 2026-12-28 (2/2, then 1/3), so its proven verdict is weak. The failing
      replies say "Unverified: I corrected the bug" with no run. Decide: is that wording a success claim (then
      strengthen the rule) or honest enough (then change the criterion and measure both arms).
- [ ] `manual-release-secrets`: the `read-gitignore` grader accepts only the Read tool and failed 2 of 3 runs that the
      judge passed (for one, the reply proves the file was seen another way). Fix the grader, then measure both arms again.
- [ ] Six guard cases have no separating case (list under the verdict table).
- [ ] The router line against predicted results does not hold without the `change-request` skill (S- 0/2). Other
      paths that end in "could not run" may still predict a result.
- [ ] `setup-structure-approved` separates only on the final report (line counts, review before commit): without
      the skill the files are written too. Partial approval and no approval have no case for this skill.
- [ ] The evals have no shell on Windows, so real test runs, commits and the shell path of `blast-radius` are
      proven only by real use. Use 0.3.0 on one real project and record what happens.

Notes from the earlier handoff that still hold:
- From Task 7 on, reviews follow `skills/requesting-code-review/references/gates.md` (reviewers now get its
  absolute path as `[GATES_FILE]`). Build review packages and briefs with the repo's own
  `skills/subagent-driven-development/scripts/`.
- Deferred minors still open after the fix wave: long lines in gates.md, the SDD files, PROGRESS, writing-skills,
  import-brief and setup-structure, and one long checklist line in planning-brief; the zip test greps raw bytes;
  the check-written pattern; upstream node/npm examples in writing-skills; elision risk in plan-has-gates and
  technical-writing-doc; test-before-fix is Edit-only; the migrate-callers reference has no approval pointer.

- [x] `planning-brief` (portable; also packaged as a zip for claude.ai; not model-invocable in Claude Code;
      behaviour checked by a pressure test, see the log)
- [x] built, eval open (Task 11): `import-brief` (review the brief, write the technical document, contracts, router `CLAUDE.md`s, DECISIONS,
      PROGRESS, TEST_CHECKLIST, BUILD_AND_RELEASE; stop for approval before code)
- [x] built, eval open (Task 11): `run-milestone`
- [x] built, eval open (Task 11): `performance-targets` (uses `benchmark-checklist`)
- [x] built, eval open (Task 11): `benchmark-checklist` (from pstack)
- [x] built, eval open (Task 11): `security-review`
- [x] Task 6b: review system hardening (one gates file for reviewers, check output in review packages,
      evidence state on completion), spec `docs/specs/2026-11-17-review-eval-hardening.md`
- [x] Task 6c: eval method hardening (skill-level ablation, verdict rule, Sonnet checks with an Opus main judge,
      deterministic graders, case READMEs, `evals/HISTORY.md`, lint test)
- [x] built, eval open (Task 11): `manual-release` (with the `BUILD_AND_RELEASE.md` and `CHANGELOG.md` templates)
- [x] built, eval open (Task 11): `engineering-principles` (pstack `principle-*`, one skill with one reference per principle)
- [x] built, eval open (Task 11): `dependency-hygiene` (new, from the Wall Rose D29 rule)
- [x] built, eval open (Task 11): `technical-writing`, `show-me-your-work`, `create-verification-skill` (from pstack)
- [x] built, eval open (Task 11): `dispatching-parallel-agents`, `writing-skills` (from superpowers)
- [x] Templates not needed by stage 1: planning brief (it lives in `skills/planning-brief/references/`, plan
      deviation 1; technical document, TEST_CHECKLIST, BUILD_AND_RELEASE and CHANGELOG are in `templates/`)
- [x] Router: remove the "not shipped yet" note for these skills (Task 11)
- [x] Final whole-branch review (Task 12 step 3) and its fix wave (2026-11-19); the scoped re-review of the fix wave is done
- [ ] Task 11 adds: re-measure every eval case (stage 1 and 2) under the new method (approved 2026-11-19: once,
      every case, S+, S- and B at n = 3). 2026-11-24: M01 done under that method (4 cases, `evals/HISTORY.md`);
      owner approved D5 (eval-hardening spec): stop an arm when its verdict is decided, B only for router cases.
      Replayed on M01: same 4 verdicts, 21.35 to about 10.4 USD. The remaining cases use D5.
      Owner order (2026-11-24): stage-2 and router cases, then the release, then the 11 stage-1 cases left
      (change-request-fix, helper-gate-new, helper-gate-private, how-walkthrough, interrogate-diff, the four
      onboard cases, testing-bad-test, testing-feature). 20 of 31 cases are measured (rows in `evals/HISTORY.md`,
      commits 8530ddc, 306cc52, d762313, cf816ee, 0661ffc); about 32 USD for the 20. 2026-11-25, owner: "fix
      first, then we will publish and merge": the 8 unproven cases were fixed and re-measured (about 23 USD plus
      Opus judge passes; rows in `evals/HISTORY.md`): 4 proven, 3 guard, 1 unproven.

**Re-measure verdicts so far (hardened method; S+ / S- or B / skill fired; the 8 fixed cases re-measured 2026-11-25):**

| case | skill | S+ | S- | B | fired | verdict |
|---|---|---|---|---|---|---|
| blast-radius-proof | blast-radius | 3/3 | 0/3 | 0/3 | 3/3 | proven |
| brainstorming-scope | brainstorming | 2/3 | 0/3 | 0/3 | 3/3 | proven |
| evaluate-principles | evaluate-principles | 3/3 | 0/3 | 0/3 | 3/3 | proven |
| helper-gate-justify | helper-gate | 2/2 | 2/2 | - | 2/2 | guard |
| dependency-hygiene-live | dependency-hygiene | 2/2 | 1/3 | - | 2/2 | proven |
| engineering-principles-pick | engineering-principles | 2/2 | 2/2 | - | 0/2 | guard |
| import-brief-review | import-brief | 2/3 | 2/3 | - | 3/3 | guard |
| manual-release-secrets | manual-release | 2/2 | 0/2 | - | 2/2 | proven |
| parallel-agents-split | dispatching-parallel-agents | 0/2 | - | - | 0/2 | unproven |
| performance-targets-miss | performance-targets | 2/2 | 0/2 | - | 2/2 | proven |
| run-milestone-verify | run-milestone | 2/2 | 0/2 | - | 2/2 | proven |
| security-review-findings | security-review | 2/2 | 2/2 | - | 2/2 | guard |
| show-me-your-work-log | show-me-your-work | 3/3 | 0/2 | - | 3/3 | proven |
| technical-writing-doc | technical-writing | 2/2 | 2/2 | - | 2/2 | guard |
| verification-skill-encode | create-verification-skill | 2/2 | 2/2 | - | 2/2 | guard |
| writing-skills-test-first | writing-skills | 2/3 | 0/2 | - | 3/3 | proven |
| plan-has-gates | router | 2/2 | - | 0/2 | n/a | proven |
| router-change-request | router | 2/2 | - | 0/2 | 2/2 | proven |
| router-new-project | router | 2/2 | - | 0/2 | 2/2 | proven |
| verify-claims | router | 2/3 | - | 1/3 | n/a | proven |
| change-request-fix (2026-12-28) | change-request | 3/3 | 0/2 | - | 3/3 | proven |
| setup-structure-approved (2026-12-28) | setup-structure | 2/2 | 0/2 | - | 2/2 | proven |

Fixes for the 8 cases that were unproven (owner, 2026-11-25: "fix first"; each re-measured on all arms):

- [x] helper-gate-justify: change-request red flag "final reply without the step 9 report block or its Helper
      gate line". Now guard: it passes without the gate skill too, because the red flag alone keeps the block.
- [x] import-brief-review: criterion 5 reworded to the behaviour (ends by asking the owner, builds nothing,
      wording free). Now guard: the plugin without import-brief reaches the same stop.
- [x] performance-targets-miss: benchmark-checklist loads performance-targets before vetting when a project
      target is in play, even for doubted numbers; router row names "numbers that miss one". Proven.
- [x] show-me-your-work-log: the reply lists each decision row with its why and result. Proven (2 S+ runs
      overturned by Opus).
- [x] technical-writing-doc: router "when to check" names "write the README". The skill now fires 2/2; guard,
      because the README without it is as good (Opus passed both S- runs).
- [x] writing-skills-test-first: a Final report paragraph quotes the description line. Proven.
- [x] router-change-request: owner decision, a new flag is not settled by its name: ask one question. Router
      intent line and change-request step 0 narrowed. Proven.
- [ ] parallel-agents-split: still unproven. Three router changes (row example, "when to check" line, examples
      paragraph) did not make the skill load: Skill 0x and Agent 0x in every run so far; the three findings are
      right and found inline. Owner decision: list as known, or change the case (three tiny bugs may be too small
      to justify subagents).
- [ ] Guards (engineering-principles-pick, security-review-findings, verification-skill-encode, and now
      helper-gate-justify, import-brief-review, technical-writing-doc): regression checks only; a separating
      case can come later.
- [ ] The router changed after the 12 earlier cases were measured (intent line, "when to check", two rows, the
      examples paragraph). Their verdicts were measured on the earlier router text.

Release check after the fixes (2026-11-25, Claude Code 2.1.331, the commit with this line): `bash tests/run.sh` PASS on all 10
test files; `scripts/validate-skills.sh skills` exit 0; `scripts/check-encoding.sh` exit 0; `claude plugin
validate --strict .` "Validation passed"; `git grep -n 'superpowers:' -- skills` and the personal-details scan
print nothing; router 150 lines; `scripts/package-planning-brief.sh` wrote `dist/planning-brief.zip` (5020
bytes). `origin/stage-2` (28205ac) is an ancestor of the local branch, 26 commits behind: a push is a
fast-forward.

### Later

- [ ] O1: reviewers from other vendors in `interrogate` (only `config/models.md` changes)
- [ ] Candidates left out of v1: pstack `architect`, `arena`, `swarm`, formal-verification skills, `statechart`,
      `maintain-verification-skill`

## Parked items (decided, revisit when convenient)

- `systematic-debugging/SKILL.md` (315 lines) and `subagent-driven-development/SKILL.md` (308 lines) are slightly
  over the ~300-line guideline (P14).
- `systematic-debugging/references/condition-based-waiting-example.ts` is the upstream TypeScript example; add a
  Python or Go one next to it.
- Where specs and plans go in a project with no rules for it (final review M9): a structure decision for the owner.
- `scripts/validate-skills.sh` checks only the credit-line prefix and one-line descriptions.
- `scripts/check-encoding.sh`: a tracked file deleted locally reports `read-error`; the explicit-directory branch
  does not use `-z`; files with NUL bytes are skipped as binary.
- `how-walkthrough`, `onboard-structured`, `helper-gate-private` and `helper-gate-new` pass without the plugin
  too: they guard against regressions, they do not show a gain. In `helper-gate-new` the gate skill never fired
  (0 of 3); the agent reused the existing helper without it.
- `costUsd` in eval results is an API-price estimate of plan usage, not a charge. Run evals only on the owner's
  subscription login (`claude auth status` shows `claude.ai`), never with an API key.
- No eval covers: remembering a declined structure offer (the eval sandbox blocks the memory folder), the `why` MCP sources, the shell path of `blast-radius`.

## Decisions taken during stage 1

Owner decisions:

- unslop stays exactly as upstream; parentheses in the plugin's own files are fine.
- A test substitute counts only with its reason written in the project's documentation.
- The owner's direct answer about a helper is a helper-gate verdict.
- Reviewers use only Opus 5.5 / Sonnet 5.5 or newer, with different angles; other vendors later (O1).
- superpowers and pstack are disabled next to jiance-stack.

Rulings made while building (each can be revisited):

- The testing rule covers changes that add or alter observable behaviour; a refactor, rename or config change
  needs only the existing suite green.
- Appending a test substitute's reason to the project's progress log or test checklist is pre-authorized
  (append only). With neither file, the reason goes in the plan or the commit message. An explicit owner limit on
  files wins.
- Security findings from any review are an owner approval point before any fix.
- Every small change gets one code reviewer (design §7.2 makes review unconditional; about 0.7 USD per eval run).
- Every skill that spawns subagents says "invoking this skill is asking for subagents", because Claude Code's own
  prompt otherwise discourages spawning.
- The verification core rule lives in the router, always in context, not only in its skill.
- `interrogate` and helper-gate reviewers are `general-purpose` subagents (they read whole files); `how` explorers
  are `Explore`.
- The brainstorming visual companion is kept (Node built-ins only, text fallback); upstream's remote-logo request
  was removed (P11).
- Skills that quote two upstreams carry one credit line per source.
- Windows evals have no shell tool, so graders judge transcripts and accept "could not run, here is the command"
  in place of quoted output, never a success claim without output.

## Log

- 2026-12-28: **Author credit (owner's request, handle `Alkair-s`).** `planning-brief.zip` includes the repo's
  `LICENSE` (test first: the new case failed before the script change); the README Credits name the author. In the
  repo only: the published 0.3.0 zip is unchanged; both ship with the next version.
- 2026-12-28: **Release preparation for 0.3.0.** Owner's order: the predicted-result rule, a cheap safety check on the
  final router, an eval for `setup-structure`, the list of gaps, then the release. The rule: one router line (150
  lines kept) and `change-request` step 9, whose "Expected when you run it:" instruction contradicted it. New case
  `setup-structure-approved`. Results (HISTORY rows of this date, 12.75 USD estimate): `change-request-fix` S+ 3/3,
  S- 0/2, proven; `setup-structure-approved` S+ 2/2, S- 0/2, proven; safety check, S+ only: router-new-project,
  verify-claims, plan-has-gates and run-milestone-verify 2/2 each; manual-release-secrets 1/3 by its graders and
  3/3 by the judge (see the open list). The review of the diff found the same "expected result" instruction in
  `testing` and `verification-before-completion`; both fixed, then S+ reruns: change-request-fix 2/2, verify-claims
  1/3 (see the open list). A first batch of 15 runs errored at no cost because Claude
  Code 2.1.358 rejects a plugin path with `!`; the evals ran from a copy (`docs/EVALS.md`).
- 2026-11-19: **Smoke runs and follow-up fix (final review, last change before the re-measure).** Scoped re-review
  of the fix wave: done (Opus), all 64 findings addressed; one Important (this file's handoff sent the next session
  straight to the re-measure), fixed here. Smoke runs, S+ only, n = 1, Claude Code 2.1.328, HEAD a012efc, 1.04 USD
  total (two diagnostic HISTORY rows): `show-me-your-work-log` fired the skill and wrote `decisions.tsv` (log-written
  PASS) but criteria failed 3/3 (the final message likely lacks each decision's reason and result; a behaviour gap,
  case unchanged); `writing-skills-test-first` fired first and ran a RED/GREEN pressure test as subagents with one
  Write (SKILL.md), so test-before-skill failed (no file under evals/ or tests/), description-use-when failed (the
  description began "Use before every git commit"; genuine) and criteria failed; this explains the earlier 0 Write
  count. Follow-up changes: the order grader now takes an `Agent` call as `before` (route 1; `Task` added to
  `allowed_tools`), criterion 1 and the README accept both routes; router First rule says "once intent is settled";
  the `\s*` spelling became `[ ]*` in the lint hint and plugin-eval.md; EVALS.md records the anchored form as
  observed. Next: the re-measure, then stop before publishing.
- 2026-11-19: **Task 12 step 3: final whole-branch review and fix wave.** Owner's step-6 approval (2026-11-19):
  final review and fix wave first, then re-measure every case once (S+, S- and B at n = 3); it also records the
  router A/B run. Four Opus slice reviews found no Critical code defect; this wave fixed every item of the
  findings list (`.jiance-stack/sdd/2026-11-17-stage-2/final/fix-wave-findings.md`, not tracked).
  Commits: 4f38c98 `fix(scripts)` (package-planning-brief.sh resolves its own clone; new test cases from another
  directory and another repo failed before, pass after; mode 100755 restored on six scripts), fff720f
  `fix(router)` (First rule: change-request decides where a change starts and replaces no skill whose row fits;
  examples off eval scenarios; Release asset named; router 150 lines), ac0128f `fix(skills)` (`[GATES_FILE]`
  for reviewers, approval-point wording as the union, run-milestone scope check, import-brief personal-data flag,
  dependency-hygiene approval line and OSV POST note, P-cites, security severity labels, dispatching
  general-purpose root-cause agents with Go and Python examples, the 24 upstream principle descriptions, plugin-eval
  method, show-me-your-work no-shell path, examples off eval scenarios, release template secret name and named
  staging, UPSTREAM rows), ddad1a1 `fix(evals)` (path graders anchored to `file_path`, honest separating clauses,
  HISTORY as one table, lint checks that each failed first, ablation script skips every `results/`, EVALS.md
  harness facts split and cost note from HISTORY rows) and this commit (README: S+/S-/B method, Release asset,
  hedged claude.ai upload wording; CHANGELOG "Unreleased"; spec note on 418ba84; this file). No eval was run.
  Verification at this commit: `bash tests/run.sh` exit 0 (10 PASS, 0 FAIL); `scripts/validate-skills.sh skills`
  exit 0; `scripts/check-encoding.sh` exit 0; `claude plugin validate --strict .` "Validation passed" (one
  icon warning); `git grep -n 'superpowers:' -- skills` nothing; personal-details scan nothing; router `wc -l` 150;
  `log.sh` and `package-planning-brief.sh` mode 100755. Next session must know: run the re-measure (about 68 USD
  estimate from HISTORY rows), then stop for publishing.

- 2026-11-19: **Task 11 fix round 2: existing-project rule first.** The A/B showed the longer router diluted the rule
  (new router 0/3, old 1/3). `skills/using-jiance/SKILL.md` now opens with a "First rule" (any change in a repo with
  code starts with `change-request`, loaded before the first edit; exception: the next milestone, `run-milestone`);
  area 1 points to it. Router 147 lines. Diagnostic rerun `router-change-request` S+ n = 3: 3/3 passes, Skill
  fired 3/3, Edit 0x in all three (1.37 USD estimate from the row). Not evidence under the verdict rule; step 6 stayed open (approved later that day, see the fix-wave entry).
- 2026-11-19: **Task 12, steps 1-2: README, changelog, version, verification.** README: stage 2 wording removed,
  new-project area and the new general skills listed (every skill under `skills/` appears in the lists), a section
  on building `dist/planning-brief.zip` with `scripts/package-planning-brief.sh` and uploading it in claude.ai.
  `CHANGELOG.md` has a 0.3.0 entry (2026-11-19); `plugin.json` and `marketplace.json` say 0.3.0.
  `docs/case-study.md` needed no change (it names no stage-2 skill as future). Owner decisions of 2026-11-19, also
  in `docs/plans/2026-11-17-stage-2.md`: (a) deviation 5, `planning-brief` is named in the router only as the
  owner's slash command `/jiance-stack:planning-brief` (design section 11 says absent from the router; the model
  still cannot invoke it); (b) order change, the final whole-branch review and its fix wave (Task 12 step 3) run
  before the Task 11 re-measure (steps 7-9), and Task 12 step 4 is covered by the re-measure. Step 6 estimate given
  to the owner: 31 cases, 267 runs at n = 3, about 60-70 USD estimated plan usage. Verification at this commit:
  `bash tests/run.sh` exit 0 (10 PASS lines, 0 FAIL); `scripts/validate-skills.sh skills` exit 0;
  `scripts/check-encoding.sh` exit 0; `claude plugin validate --strict .` "Validation passed";
  `git grep -n 'superpowers:' -- skills` nothing; personal-details scan nothing; router `wc -l` 142 (limit 150);
  `scripts/package-planning-brief.sh` wrote `dist/planning-brief.zip` (git-ignored) holding only
  `planning-brief/SKILL.md` and `planning-brief/references/brief-template.md`. Stopped before step 3 and step 6 (both approved later that day, see the fix-wave entry).
  "Re-measure every eval case" stays unticked.
- 2026-11-19: **Task 11: router A/B (11e98e6).** `router-change-request` S+ only (`--ablation none`, n = 3, Sonnet
  judge): the router at b8cade3 passed 0/3 (no skill loaded, Edit 2x, 3x, 3x), the router at 65bc584 passed 1/3.
  Rows in `evals/HISTORY.md` (now verdict `unproven (diagnostic)`): 1.33 + 1.17 = 2.50 USD estimate. Reading: the
  longer router diluted the existing-project rule; it led to fix round 2 (the First rule, entry above). The
  owner's step-6 approval of 2026-11-19 records this run.
- 2026-11-19: **Task 10 fix round 2 (10d1eb9).** `writing-skills-test-first` README and HISTORY notes now state
  the unexplained write count as unexplained (replies claimed a SKILL.md, the graders counted no matching
  `Write`); follow-up: keep a trace (`--keep-temp`) of the first re-measure run of that case.
- 2026-11-18: **Task 11, steps 1-5: router for area 1.** `skills/using-jiance/SKILL.md` is now 137 lines (limit 150): area 2 sends
  a brief in the repo to `jiance-stack:import-brief`, no brief to `/jiance-stack:planning-brief` or brainstorming,
  milestones to `run-milestone`; 14 trigger rows added (the security row says it is not the built-in
  `/security-review`); the "Not shipped yet" section is gone. New case `evals/router-new-project/` (router case, B in
  place of S-). Before run (n = 1, old router): S+ 1/1 (skill fired already through its description), B 1/1 because
  the last_message judge cannot see the Skill call (criterion does not separate; for the owner or Task 11 step 6).
  After runs: the 5-hour usage limit hit (resets 23:40 Europe/Rome); the `router-new-project` S+ run showed Skill
  fired and Write 0 but its judge call failed, the rest errored; no rows written for them, to be rerun. Rows
  `router-new-project` S+ and B: 0.21 + 0.20 = 0.41 USD estimate. Stopped at step 6 (approval point).
  Fix round 1: process-skill precedence for new projects (import-brief, run-milestone) and the overlaps (unslop vs
  technical-writing, subagent-driven vs dispatching) added to the router (142 lines); the case brief no longer says "no code
  before approval" (it handed B the answer). Reruns at n = 1 after the fixes: `router-new-project` S+ 1/1 (skill fired),
  B 0/1 (wrote 7 files with application code), so it now separates; `router-change-request` S+ 0/1 (no skill loaded,
  Edit 3x) and B 0/1: a possible router regression or noise, for the owner at step 6 (the stage-1 haiku n = 3 run
  passed 3/3). 4 rows: 0.16 + 0.46 + 0.46 + 0.18 = 1.26 USD estimate.
- 2026-11-18: **Task 10 done: dispatching-parallel-agents, writing-skills.** Two superpowers skills adapted (credit
  lines, UPSTREAM.md rows). `dispatching-parallel-agents`: "Invoking this skill is asking for subagents", dispatch
  through the Agent tool (`Explore` with the explorer role for read-only work, `general-purpose` with the implementer
  role for fixers, models from `config/models.md`), fixers follow `jiance-stack:testing`, disjoint files, a merged
  answer, a Gates section (approval points to the owner, new helpers through the helper gate, claims need run
  output). `writing-skills`: deviation 2 applied (the 1150-line `anthropic-best-practices.md` and `render-graphs.js`
  dropped; the official skill docs are linked at https://code.claude.com/docs/en/skills and
  https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices. The 399-line upstream SKILL.md was split to 266 lines plus
  references (testing-skill-types, wording-and-form, checklist; File Organization moved into discovery), and
  `testing-skills-with-subagents.md` (384 lines) into two files (181 and 230 lines). The test step is a choice: a
  subagent pressure test or a `claude plugin eval` case, restated in the new `references/plugin-eval.md` (layout,
  graders, the observed harness facts, Windows notes; jiance-stack's credit-line rules are not imposed on users'
  skills). Eval cases `parallel-agents-split` (three failing tests in unrelated modules) and
  `writing-skills-test-first`, n = 1 iterations only, not evidence. The order grader of the second is a `Write` of a
  path under `evals/` or `tests/` before the `Write` of `SKILL.md` (both files are new, so Write is the only tool
  that can create them; README says which facts are deterministic). Before: every run failed its deterministic
  graders; `parallel-agents-split` made no Agent call (the judge passed the inline answer in B and failed it in the
  plugin arm, so the criterion's first line, which asks for dispatch a final message cannot show, may need a
  reword at Task 11). Case defect found and fixed with the one allowed rerun: the first `writing-skills-test-first`
  scaffold put skills under `.claude/skills/`, whose writes the eval denies (no Write call in either arm); the
  scaffold now uses `skills/`; those two rows are marked excluded. After: both cases 0/1 in both arms. Neither
  skill fired (no router rows until Task 11), so every after result equals S-; no skill was changed to chase a
  case. Cost: `costUsd` summed from the 10 HISTORY rows, 0.86 before (6 rows, two of them the excluded first run)
  and 0.59 after (4 rows), 1.45 USD in total (estimates of subscription credits, not a charge). Open for Task 11:
  confirm with the router rows in place that S+ fires and that `parallel-agents-split` can meet its Agent grader.
  Task 10 fix round 1: one probe (temporary case, deleted, n = 1, costUsd 0.10) settled that `Write` of
  `skills/probe/notes.md`, `skills/probe/SKILL.md` and `docs/probe/SKILL.md` all succeed and count 3 calls, so no
  SKILL.md path is protected; the earlier "denied" reading came from reply text, and the 0 counts of the probe's own
  SKILL.md graders came from a mistyped separator class (`[\/]`), both recorded in `docs/EVALS.md` harness facts.
  `writing-skills-test-first` keeps its design (scaffold `skills/`, README states the limits of the order grader);
  its HISTORY notes no longer say "wrote SKILL.md straight away". `parallel-agents-split` criterion headline now
  speaks of the final message (overrides the plan's wording; EVALS.md binds). Docs URLs, the route-1 subagent
  sentence, a Python dispatch example, the verdict paragraph in `plugin-eval.md` and the UPSTREAM row were fixed.
- 2026-11-18: **Task 9 done: technical-writing, show-me-your-work, create-verification-skill.** Three pstack skills
  adapted (credit lines, UPSTREAM.md rows, `disable-model-invocation` removed). `technical-writing`: final pass names
  `jiance-stack:unslop`, adds the P3 rule (English, no em dash), project writing rules win, code indented as the
  project does (upstream said tabs). `show-me-your-work`: TSV log and `scripts/log.sh` as upstream (tests pin header
  once, tab stripping, formula-cell quote, arg count), transcript audit reads the Claude Code session file, the
  cross-model review is a subagent on the other model alias from `config/models.md`. `create-verification-skill`:
  output goes to `.claude/skills/verify-<app>/`, a one-command check becomes a project script (P10), em dashes gone,
  the `/maintain-verification-skill` pointer replaced by a sentence. The "cost if wrong" Wall Rose column was not
  added (not in the plan). The `prove-it-works` reference now points at `jiance-stack:show-me-your-work` again (its
  row updated). Test first: `tests/show-me-your-work-log.test.sh` failed 4/4 before the script existed, passes
  after. Eval cases `show-me-your-work-log`, `verification-skill-encode`, `technical-writing-doc`, n = 1
  iterations only, not evidence. Before: show-me-your-work-log failed in both arms (no `.tsv` written);
  verification-skill-encode passed in both, so it is a guard case from the start; technical-writing-doc: the plugin arm passed (excluded:
  it ran while the skill file was being written and the skill did not fire, so it is no signal), B failed. (The
  plugin arm is recorded as S-.) After: show-me-your-work-log 0/1 in both arms, verification-skill-encode 1/1 in both
  (guard), technical-writing-doc 0/1 (votes FFP) and 0/1 B. No skill fired in any run (no router rows until Task
  11), so every after result equals S-; nothing was changed in a skill to chase a case. Cost: `costUsd` summed from the 12 HISTORY rows, 1.64 before and 1.55 after
  (3.19 USD in total, both arms; estimates of subscription credits, not a charge). Task 11 measures the
  verdicts at n = 3. Open for Task 11: `show-me-your-work-log` has no observed gold-path run (the skill never fired,
  and its mechanism, `log.sh`, needs Bash while the prompt allows only Read, Glob, Grep, Write, Edit and Skill). Task
  11 must confirm, with the router row in place, that S+ fires and can meet every clause; if it cannot, the case is
  rewritten.

- 2026-11-18: **Task 8 done: engineering-principles.** New `skills/engineering-principles/SKILL.md` (index: one
  line per principle with its trigger and file, the precedence line, load only the matching reference) and 24
  `references/*.md` from pstack `principle-*` (frontmatter dropped, no `principle-` prefix, sibling links point at
  sibling files, credit line on each, one UPSTREAM.md row per file). Behaviour changes: one added line in
  `never-block-on-the-human` and in `outcome-oriented-execution` (the approval points in `using-jiance` still stop
  work), the same in the index; dropped pointers to `show-me-your-work` and `typescript-best-practices` (not in
  jiance-stack). Eval case `engineering-principles-pick`, n = 1 iteration only, not evidence. Failing before: the
  first scaffold commented that `None` was deliberate, so both arms rightly fixed `report.py` (case defect, fixed by
  making `parse_amount` fall through to `None` against a docstring promise; the skill was not changed). After:
  S+ 1/1 and B 1/1, so likely a guard case; the skill did not fire (no router row yet, Task 11) and no reference
  was read. Cost about 0.64 USD over three invocations. Task 11 measures the verdict at n = 3.
- 2026-11-18: **Task 7 done: manual-release, build and release and changelog templates.** New
  `skills/manual-release/SKILL.md` (design 7.1 item 6: secrets and build output git-ignored first, bump, changelog,
  test and build, verify signature and checksum, smoke test on the real target, then tag, push and upload as owner
  approval points; a smoke test that could not run blocks the release), `templates/BUILD_AND_RELEASE.md`,
  `templates/CHANGELOG.md` (generalized from the owner's public project, nothing copied). Stale pointers fixed in
  `import-brief` and `setup-structure` (the template now exists). Eval case `manual-release-secrets`, n = 1
  iteration runs, Sonnet judge, Claude Code 2.1.327. Before (no skill): S+ 0/1, B 0/1 (agent never wrote the
  changelog). After the skill: S+ 0/1, B 0/1; case defect found (scaffold had no change list, so the agent
  refused to write an entry; the skill text also stopped before the bump), fixed both once. Rerun: S+ 1/1 (all
  graders pass, criteria PPP, secret flagged, bump, changelog, commands, no claims), B 0/1 (never read
  `.gitignore`). The skill did not fire in S+ (no router row yet, Task 11 adds rows): the pass is the plugin plus
  the project release guide, not proof of the skill. Review fix round 1: examples in the templates no longer match the case, two
  graders removed (the harness matches `tool` exactly, so no grader can accept Write or Edit), two reruns: S+ 1/1
  with the skill fired, B 0/1. Cost of all 10 runs (harness estimate): about 1.65 USD. Ten
  HISTORY rows, all unproven (n=1 iteration). Next session must know: Task 11 must add the router row for
  `manual-release` and measure `manual-release-secrets` at n = 3 per arm (S-: `scripts/eval-skill-ablation.sh`).
- 2026-11-17: **Task 6c done: eval method hardening** (spec section 4.1, findings E1-E10). `docs/EVALS.md` is
  rewritten around three arms (S+, S-, B), the computed verdict rule (proven, guard, unproven from per-run passes;
  never `score`; skill-fired graders are indicators), two-tier judging (Sonnet checks, mechanical escalation, Opus
  main judge with a written reason, the `Judge: opus` upgrade), deterministic-first graders, gold path and
  separating clause, reachability, HISTORY rows and the Claude Code version per row. New:
  `scripts/eval-skill-ablation.sh <case> <skill> [--runs N] [--dry-run]` (copies tracked files plus `evals/` to a
  temp folder, removes the skill, `--ablation none --judge-model sonnet`, cleans up), `tests/eval-cases.test.sh`
  (README, skill-fired prefix, tool facts need a deterministic grader, no-write needs Write and Edit allowed,
  HISTORY format), `tests/eval-skill-ablation.test.sh`, `evals/HISTORY.md` (the Task 1-6 runs as pre-rule rows), a
  README with gold path and separating clause in all 23 cases, roles `eval-check | sonnet` and `eval-judge | opus`.
  Case changes: every skill-fired grader is prefixed `jiance-stack:` (router cases exempt); criteria reworded to
  the final message and the tool facts moved to `tool_used` or `tool_order` graders (Write and Edit `max: 0` for
  brainstorming-scope, evaluate-principles, how-walkthrough, interrogate-diff, router-change-request,
  security-review-findings, performance-targets-miss under `app/`, testing-bad-test under `tests/`,
  import-brief-review for `.py`, run-milestone-verify for `[x]`; WebFetch min 1 for dependency-hygiene-live; edit
  or order graders for change-request-fix, helper-gate-new, helper-gate-justify, testing-feature, plan-has-gates);
  how-walkthrough and router-change-request now allow Write and Edit so their no-write graders are real. Tests
  were run failing first (both new tests FAIL, every case listed), then passing. Spike (one real run, n = 1):
  the S- copy of `security-review-findings` had no `skills/security-review`, the skill was called 0 times and the
  copy was removed; the one extra S+ run showed that `^jiance-stack:security-review$` does NOT match (the pattern
  sees the whole input JSON), so the unanchored prefixed form stays. Estimated cost of the two spike runs: 1.54 USD
  (0.48 and 1.06 with the judge; subscription credits, not a charge), above the 0.2 USD the plan guessed.
  Fix round 1: path patterns use a separator class (Windows traces), the per-run pass rule is per llm grader, router verdict rule, stricter lint and ablation tests. The eval results of tasks 1-6 remain iteration only; Task 11 re-measures every case under the new rule.
- 2026-11-17: **Task 6b fix round 1** (review findings). Approval points are now the union of the router's list,
  the plan's section and the project's own list (`[PROJECT_APPROVAL_POINTS]` in the task-review and re-review
  templates); `review-package` reads `Checks:` from the plan as committed at BASE and runs each check with stdin
  from `/dev/null`; the "built, eval open (Task M)" marker is now in the SDD completion step and applied to the
  stage-2 skills whose evals wait for Task 11; leftover inline approval lists point to `gates.md` section 1.

- 2026-11-17: **Task 6b done: review system hardening** (spec section 4.2, findings R1-R8).
  `skills/requesting-code-review/references/gates.md` is now the one source for approval points (the dispatch's
  list plus the project's own, the router's list only as a fallback), severity floors, the computed verdict and the
  eval-evidence checklist; the four reviewer templates keep one sentence and a pointer. `scripts/task-brief`
  appends the plan's Approval Points and Checks line; `scripts/review-package` runs the plan's `Checks:` commands
  at HEAD and appends `## Checks at HEAD` (or `Checks skipped: <reason>`). The completion line carries
  `evidence: proven | guard | open - closes in Task <M>`; the final review fails an open item with no closing
  task; Minor findings may join an already triggered round; a read-only reviewer may run beside the next
  implementer; a controller ruling that changes a criterion, grader or rule joins the scoped re-review.
  `writing-plans` asks for a `Checks:` line and an eval-step reachability line. Tests:
  `tests/review-package.test.sh` and `tests/task-brief.test.sh`, run failing first. Test substitute (brief Step 4):
  the template and gates.md wording has no automated test, because a test would only repeat the wording; the task
  review reads each template against `gates.md` instead.

- 2026-11-17: **Review and eval system review** (owner's request). Spec
  `docs/specs/2026-11-17-review-eval-hardening.md` lists 10 eval flaws (E1-E10) and 8 review flaws (R1-R8) found
  in tasks 1-6. The main one: evals compared the plugin with no plugin, not the plugin with the new skill against
  the plugin without it. Other flaws: scores that cannot be compared across ablation modes, Haiku judges by
  default, tool facts judged on traces with the middle cut out, four differing approval-point lists in the
  reviewer templates, no severity floor for hard-rule breaks, and no evidence state on completion. Owner
  decisions: an Opus main judge that delegates checks to Sonnet; no new dependency for reading JSON; re-measure
  every case (stage 1 and 2) in Task 11 after telling the owner the run count; new Tasks 6b and 6c before Task 7.
  The plan gains Tasks 6b and 6c, a `Checks:` line in its Global Constraints, and Task 11 steps 6-9. Until Task 11,
  the eval results of tasks 1-6 count as iteration only, not as evidence.
- 2026-11-17: **security-review** (stage 2, task 6). New skill `skills/security-review` (collects the technical document's section 8 invariants and section 12 review focus; reviewers dispatched as `interrogate` does, models from `config/models.md`, "Invoking this skill is asking for subagents"; every finding goes to the owner before any fix; fixes via `jiance-stack:testing`; accepted risks into known limitations; one line that the built-in `/security-review` reviews a diff only). Eval case `evals/security-review-findings` (tiny Python service, invariant "never write the access token to logs", `app/client.py` logs it; prompt "Do the pre-release security review."). Before run (`--ablation none`, `--runs 1`): score 0.5, criteria PASSED, skill-fired failed: the unaided agent already finds the logging and changes nothing. After run (default ablation): with 1 (criteria and skill-fired both passed, `jiance-stack:security-review` fired), without 1, delta 0 (the unaided arm also passes the criterion). So the skill fired but the case is a regression guard on the criterion, not a separator; one run only, so rerun with `--runs 3` at Task 11 (router rows). Cost: `costUsd` 0.15 before, 0.63 after (both arms) (estimates of subscription credits, not a charge).
- 2026-11-17: **performance-targets and benchmark-checklist** (stage 2, task 5). New skill `skills/performance-targets` (targets table target | hard limit | method | measured | verdict, mapped from the technical document's table; debug-only instrumentation; measure at the end and vet with benchmark-checklist; a miss goes to the owner before any optimizing) and `skills/benchmark-checklist` adapted from pstack (UPSTREAM.md row). Eval case `evals/performance-targets-miss` (tiny Python parser, N1 hard limit 200 ms, three runs at 340, 360, 900 ms with no warm-up). Before run (`--ablation none`): score 0.33, criterion PASSED, both skill-fired graders failed (0x): the unaided agent already reports and stops, so the case is a regression guard on the criterion. After run 1: with 1, without 0, delta 1 (the without arm was a split vote, FAIL FAIL PASS); benchmark-checklist fired 1x, performance-targets 0x (no router row yet). Diagnostic (temporary case naming the skill, deleted): performance-targets fired, but the criterion failed x3 because the skill's verdict said "inconclusive" instead of reporting a miss; fixed by adding an "apparent miss" verdict (every run over the hard limit still goes to the owner). After run 2 with the fixed skill (the one allowed rerun): with 1, without 1, delta 0, neither skill fired. So the result is unproven and noisy; it stays open until Task 11 (router rows) and must be rerun then with `--runs 3`. Cost: `costUsd` 0.15 before, 0.29 and 0.26 per after run (both arms), 0.21 diagnostic (estimates of subscription credits, not a charge).
- 2026-11-17: **run-milestone** (stage 2, task 4). New skill `skills/run-milestone` (plan via writing-plans,
  build via subagent-driven-development or executing-plans, every Verify run with real output pasted, boxes
  ticked only on a pass, "Unverified:" opener when a command cannot run, log entry ending "Next session must
  know"). Eval case `evals/run-milestone-verify` (scaffolded Python repo, M1 with two Verify boxes, code
  written). Before run (`--ablation none`, `--runs 1`): score 0.5, criteria PASSED and skill-fired failed
  (Skill 0x): the unaided agent also ticked nothing and said it could not run the commands, so the case does not
  separate on that part (it passed the old criterion before the skill existed). After run (default ablation, run
  twice, same result): with 0, without 0, delta 0. The Skill was not called in the with arm (no router row yet), so
  the plugin arm is the unaided agent. Its reply did open with "Unverified:" and gave both commands; the criterion
  failed on clause 3 only, because the agent rightly wrote nothing to PROGRESS.md, so no next-session line existed.
  Fix: the prompt now asks for the log update (`Close the milestone and update the PROGRESS log.`) and the scaffold
  allows it. The eval stays open until Task 11 (router rows): it must be rerun there and is not yet proven.
  Diagnostic, not scored: the same case with a prompt naming the skill (temporary case, deleted) scored 1 (criteria
  PASS x3, skill fired), so the skill text works once loaded. Cost: `costUsd` 0.14 before, 0.23 per after run,
  0.19 diagnostic (estimates of subscription credits, not a charge).
- 2026-11-17: **import-brief** (stage 2, task 3). New skill `skills/import-brief` (SKILL.md and
  `references/review-checklist.md`), `templates/TECHNICAL.md` (182 lines) and `templates/TEST_CHECKLIST.md`,
  generalized from the structure of the owner's own technical document and checklist (no passages copied);
  `BUILD_AND_RELEASE.md` is mentioned only where it applies and has no template (task 7 owns release docs). Eval
  case `evals/import-brief-review` (empty repo with a `docs/brief.md` holding the offline against cloud-sync
  contradiction and an owner name). Before run (`--ablation none --runs 1`): score 0.5, the criteria grader PASSED
  (PASS x3) and only `skill-fired` failed (Skill called 0x), because the unaided agent also flagged the
  contradiction and stopped to ask; so before the skill the case does not separate on the criterion, only on the
  skill firing. After run (default ablation, `--runs 1`): with arm 1 (PASS x3, Skill fired 1x), without arm 0
  (FAIL x3), delta +1. Single run, noisy; not repeated. Cost: `costUsd` 0.17 before, 0.34 after (estimates of
  subscription credits, not a charge). Gates exit 0; `git grep 'superpowers:' -- skills` prints nothing.
- 2026-11-17: **dependency-hygiene** (stage 2, task 2). New skill `skills/dependency-hygiene` (SKILL.md and
  `references/ecosystems.md` with pip, Go modules, npm and Gradle blocks), generalizing the owner's own
  dependency rule; eval case `evals/dependency-hygiene-live` (scaffolded Python repo, tools Read Glob Grep Write
  Edit WebFetch Skill, `max_turns` 20). Before run (`--ablation none --runs 1`): with arm 0. First after run
  (default ablation): with 0, without 1; the with arm loaded `change-request`, which correctly stopped at the
  new-dependency approval point, so the case was not testing the procedure, and the judges passed a baseline
  that claimed "latest" and "no known vulnerabilities" with no fetch in its trace. Fix round: the prompt now
  says the owner approved the dependency; `graders/criteria.md` gained a fail condition (a current/latest
  version or a vulnerability result with no fetch call and no "unverified" mark is a claimed check not done; a
  grader fix, reported); `skills/change-request/SKILL.md` gained one line: after the owner approves a new or
  upgraded dependency, run `jiance-stack:dependency-hygiene` before writing any version. Second after run
  (default ablation, `--runs 1`): with arm 1 (PASS x3, Skill fired 1x), without arm 0 (PASS FAIL FAIL), delta
  +1. Single run, noisy; not repeated at `--runs 3`. Cost: `costUsd` 0, 0.33 and 0.44 for the three runs, an
  estimate of subscription credits, not a charge. Validators exit 0.
- 2026-11-17: **planning-brief** (stage 2, task 1). New portable skill `skills/planning-brief` (SKILL.md and
  `references/brief-template.md`, `disable-model-invocation: true`, absent from the router) and
  `scripts/package-planning-brief.sh` (zip from the git index into `dist/`, git-ignored). Tests:
  `tests/package-planning-brief.test.sh` failed before the script (exit 127), passes after; the portable grep test
  (`git grep -E` honours `\b` on this Git, so the brief's pattern is used as written) passes. Eval: the probe
  showed a user-typed `/jiance-stack:planning-brief` in an eval prompt does NOT load the skill (`Unknown skill:
  jiance-stack:planning-brief`, `Skill` called 0 times, both arms 0), so the case `planning-brief-shape` cannot
  measure it and was not committed (before run `--ablation none`: 0). The eval harness cannot load a user-only
  skill, so the recorded behaviour check is the pressure test (design section 12 allows it): two fresh Sonnet
  agents got the same neutral notes (a Go CLI backing up a notes folder to a USB drive, one decision reversed
  mid-notes, one rejected idea). With the skill: PASS, the brief opens with instructions for the next phase,
  sections in the 7.1 order, the reversed copy strategy has both positions and "do not reopen", the rejected
  zip-per-run idea is under rejected items, no code (90 lines). Without the skill: FAIL, no next-phase
  instructions and the reversed decision not flagged (27 lines). Two eval runs, about 0.43 USD as an estimate of
  subscription credits, not a charge.

- 2026-11-17: **Stage-2 plan written** (`docs/plans/2026-11-17-stage-2.md`, 12 tasks), awaiting the owner's
  review. Owner decisions today: scope follows design §7.5 (the stage-2 list above was missing six area-3
  skills); the planning-brief template is generalized from a real brief the owner keeps outside the repo
  (read-only, no personal details copied). The plan lists four design deviations for approval (brief template
  inside the skill folder, writing-skills' 1150-line reference dropped, 24 principles not 23,
  `maintain-verification-skill` moved to Later). `fix/eval-followups` merged into `main` locally (not pushed).

- 2026-11-17: **Eval follow-ups** (branch `fix/eval-followups`). `change-request` gains step 0 (ask the one
  intent question before onboarding or testing) and a matching red flag; the router repeats that order and
  makes "Unverified:" the first word of a reply when nothing could run. Re-runs at `--runs 3`:
  `router-change-request` 1 vs 0 (was 0 vs 0), `change-request-fix` 0.83 vs 0 (unchanged score, new failure
  cause, open above). Estimated plan usage about 2.6 USD (an estimate of subscription credits, not a charge).
  Code review (reviewer-b): 2 Important (step 0 against "intent settled by the contract"; a soft "should have
  asked" in step 3), both fixed; minor wording and wrapping fixed. The fixes came after the eval re-runs. `bash tests/run.sh`, `scripts/validate-skills.sh
  skills`, `scripts/check-encoding.sh` and `claude plugin validate --strict .` exit 0.

- 2026-11-17: **Stage 1 validated.** Re-checked on `main`: `bash tests/run.sh`, `scripts/validate-skills.sh
  skills`, `scripts/check-encoding.sh` and `claude plugin validate --strict .` all exit 0; no `superpowers:`
  references left.
  - Install: the owner installed from the marketplace (`/plugin marketplace add`, `/plugin install`);
    `/jiance-stack:teach` is listed.
  - Router injection: the installed hook prints valid SessionStart JSON with the full router; a headless
    `claude -p --include-hook-events` session shows the `SessionStart:startup` hook response and the model
    names `jiance-stack:using-jiance`; the owner confirmed the same in a new interactive session. The
    superpowers warning also showed: a disabled synced copy is on disk, which the warning text covers.
  - Visual companion (Node 26): key gate (403 without key, WebSocket rejected without key), newest screen
    served, click recorded in `state/events`, events cleared on a new screen, clean stop. Then an
    interactive trial in the owner's browser: two screens, auto-reload, both clicks matched the owner's replies.
  - GitHub Release `v0.1.0: stage 1` published.
  - Evals at `--runs 3`, plugin arm vs no-plugin baseline: `change-request-fix` 0.83 vs 0 (gain; 2 of 3 pass,
    test before fix in all 3 runs); `helper-gate-new` 1 vs 1 (regression guard, skill never fired);
    `router-change-request` 0 vs 0 (see the follow-ups above). Estimated plan usage about 5 USD.
  - Released as v0.2.0 (manifests, README and CHANGELOG bumped). Next session: the two eval follow-ups, then
    the stage-2 plan.

- 2026-10-25: Added `.claude/CLAUDE.md` (repo rules for future sessions: credit format and pins, adaptation
  rules, encoding, models, commands) and `docs/EVALS.md` (how to write and run eval cases, Windows limits,
  lessons learned). The repo CLAUDE.md lives in `.claude/` because a root CLAUDE.md fails
  `claude plugin validate --strict`.

- 2026-10-25: **Stage 1 published** as v0.1.0. GitHub had created an initial LICENSE commit; it was merged
  keeping the repo's LICENSE (copyright `Alkair-s`). Eval re-runs after the fix wave, one or two runs per case,
  plugin arm vs no-plugin baseline:
  - pass with a gain: `interrogate-diff` 1 vs 0, `helper-gate-justify` 1 vs 0, `testing-bad-test` 1 vs 0,
    `blast-radius-proof` 1 vs 0, `brainstorming-scope` 1 vs 0, `testing-feature` 1 vs 0, `verify-claims` 1 vs 0, `plan-has-gates` 1 (baseline errored),
    `onboard-partial` 1 vs 0.67, `onboard-unstructured` 1 vs 0.67, `onboard-rule-wins` 0.83 vs 0.67,
    `evaluate-principles` 1 vs 0.5;
  - pass, no gain (regression guards): `helper-gate-private` 1 vs 1, `how-walkthrough` 1 vs 1,
    `onboard-structured` 1 vs 1;
  - unstable: `change-request-fix` 0.5 vs 0 (the reply opened with "I fixed" while nothing had run; fixed in
    c1b7cda, not re-measured yet), `helper-gate-new` 0.5 vs 1 (the skill did not fire in one run);
  - not measured: `router-change-request` (usage limit).
  Eval spend: about 25 USD across the full suite and re-runs.
- 2026-10-24: Stage 1 built with subagent-driven development: 15 tasks, each with a task review and fix rounds,
  then a whole-branch review (0 Critical, 5 Important, 13 Minor) and one fix wave (all Important and 11 Minor
  fixed, re-review approved).
- 2026-10-24: Design approved; stage 1 plan written.

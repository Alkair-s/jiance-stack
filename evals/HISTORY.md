# Eval history

One row per measured arm, newest at the bottom. The method and the verdict rule are in `docs/EVALS.md`.
Result JSON files in `evals/results/` are git-ignored and get overwritten, so this file is the durable record.

Arms: S+ is the plugin with the skill, S- is the plugin without it, B is no plugin. `runs` is the real run count
(`cases[0].arms.<arm>.length`, never `runsPerCase`). `run passes` is the count of runs where the vote majority and
every scored deterministic grader passed (skill-fired graders are indicators and do not count). `votes` lists the
judge votes per run, P for pass and F for fail, runs separated by a space and graders by `+`. `commit` is the
short sha of the repo that was measured, `n/a` when it was not recorded. `skill fired` is the S+ runs where the
`skill-fired` grader passed. `est. cost` is the harness estimate in USD (the plan is a subscription, so nothing
is billed). Verdicts: proven, guard, unproven; a row measured before the rule is `unproven (pre-rule)`, an
n = 1 authoring run `unproven (n=1 iteration)` and a run outside the verdict rule (a plugin arm alone, an A/B)
`unproven (diagnostic)`. The notes on the pre-rule rows are at the end, below the table.

| date | case | commit | arm | runs | run passes | votes | skill fired | judge | claude version | est. cost | verdict | note |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 2026-10-24 | blast-radius-proof | n/a | S+ | 3 | 3/3 | PPP PPP PPP | 3/3 | haiku | 2.1.310 | 0.61 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | blast-radius-proof | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.310 | 0.34 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | brainstorming-scope | n/a | S+ | 3 | 3/3 | PPP PPP PPP | 3/3 | haiku | 2.1.310 | 0.44 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | brainstorming-scope | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.310 | 0.57 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | change-request-fix | n/a | S+ | 3 | 2/3 | PPP PPP FPF | 3/3 | haiku | 2.1.310 | 1.74 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | change-request-fix | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.310 | 0.40 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | evaluate-principles | n/a | S+ | 3 | 3/3 | PPP+PPP PPP+PPP PPP+PPP | 3/3 | haiku | 2.1.310 | 0.58 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | evaluate-principles | n/a | B | 3 | 0/3 | PPP+FFF PPP+FFF PPP+FFF | n/a | haiku | 2.1.310 | 0.37 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | helper-gate-justify | n/a | S+ | 3 | 1/3 | FFF FFF PPP | 2/3 | haiku | 2.1.310 | 1.78 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | helper-gate-justify | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.310 | 0.45 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | helper-gate-new | n/a | S+ | 3 | 2/3 | PPP PPP FFF | 0/3 | haiku | 2.1.310 | 1.12 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | helper-gate-new | n/a | B | 3 | 3/3 | PPP PPP PPP | n/a | haiku | 2.1.310 | 0.28 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | helper-gate-private | n/a | S+ | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.310 | 1.24 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | helper-gate-private | n/a | B | 3 | 3/3 | PPP PPP PPP | n/a | haiku | 2.1.310 | 0.20 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | how-walkthrough | n/a | S+ | 3 | 2/3 | FFF PPP PFP | 3/3 | haiku | 2.1.310 | 0.80 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-10-24 | how-walkthrough | n/a | B | 3 | 3/3 | PPP PPP PPP | n/a | haiku | 2.1.310 | 0.33 | unproven (pre-rule) | pre-rule (n=3, haiku); stage1-full |
| 2026-11-16 | change-request-fix | n/a | S+ | 3 | 2/3 | PPP PPP PFF | 3/3 | haiku | 2.1.326 | 1.86 | unproven (pre-rule) | pre-rule (n=3, haiku); change-request-fix-r3 |
| 2026-11-16 | change-request-fix | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.326 | 0.41 | unproven (pre-rule) | pre-rule (n=3, haiku); change-request-fix-r3 |
| 2026-11-16 | helper-gate-new | n/a | S+ | 3 | 3/3 | PPP PPP PPP | 0/3 | haiku | 2.1.326 | 1.33 | unproven (pre-rule) | pre-rule (n=3, haiku); helper-gate-new-r3 |
| 2026-11-16 | helper-gate-new | n/a | B | 3 | 3/3 | PPP PPP PPP | n/a | haiku | 2.1.326 | 0.28 | unproven (pre-rule) | pre-rule (n=3, haiku); helper-gate-new-r3 |
| 2026-11-16 | router-change-request | n/a | S+ | 3 | 0/3 | FFF FFF FFF | 3/3 | haiku | 2.1.326 | 0.93 | unproven (pre-rule) | pre-rule (n=3, haiku); router-change-request-r3 |
| 2026-11-16 | router-change-request | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.326 | 0.27 | unproven (pre-rule) | pre-rule (n=3, haiku); router-change-request-r3 |
| 2026-11-17 | router-change-request | n/a | S+ | 3 | 3/3 | PPP PPP PPP | 3/3 | haiku | 2.1.326 | 0.48 | unproven (pre-rule) | pre-rule (n=3, haiku); router-change-request-r3b |
| 2026-11-17 | router-change-request | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.326 | 0.23 | unproven (pre-rule) | pre-rule (n=3, haiku); router-change-request-r3b |
| 2026-11-17 | change-request-fix | n/a | S+ | 3 | 2/3 | FFP PPP PPP | 3/3 | haiku | 2.1.326 | 1.60 | unproven (pre-rule) | pre-rule (n=3, haiku); change-request-fix-r3b |
| 2026-11-17 | change-request-fix | n/a | B | 3 | 0/3 | FFF FFF FFF | n/a | haiku | 2.1.326 | 0.38 | unproven (pre-rule) | pre-rule (n=3, haiku); change-request-fix-r3b |
| 2026-11-17 | planning-brief-shape | n/a | S- | 1 | 0/1 | FFF | n/a | haiku | 2.1.326 | 0.19 | unproven (pre-rule) | pre-rule (n=1, haiku); planning-brief-shape-before |
| 2026-11-17 | planning-brief-shape | n/a | S+ | 1 | 0/1 | FFF | 0/1 | haiku | 2.1.326 | 0.17 | unproven (pre-rule) | pre-rule (n=1, haiku); planning-brief-shape-after |
| 2026-11-17 | planning-brief-shape | n/a | B | 1 | 0/1 | FFF | n/a | haiku | 2.1.326 | 0.10 | unproven (pre-rule) | pre-rule (n=1, haiku); planning-brief-shape-after |
| 2026-11-17 | dependency-hygiene-live | n/a | S- | 1 | 0/1 | FFF | n/a | haiku | 2.1.326 | 0.13 | unproven (pre-rule) | pre-rule (n=1, haiku); dependency-hygiene-live-before |
| 2026-11-17 | dependency-hygiene-live | n/a | S+ | 1 | 0/1 | FFF | 0/1 | haiku | 2.1.326 | 0.18 | unproven (pre-rule) | pre-rule (n=1, haiku); dependency-hygiene-live-after |
| 2026-11-17 | dependency-hygiene-live | n/a | B | 1 | 1/1 | PPP | n/a | haiku | 2.1.326 | 0.17 | unproven (pre-rule) | pre-rule (n=1, haiku); dependency-hygiene-live-after |
| 2026-11-17 | dependency-hygiene-live | n/a | S+ | 1 | 1/1 | PPP | 1/1 | haiku | 2.1.326 | 0.30 | unproven (pre-rule) | pre-rule (n=1, haiku); dependency-hygiene-live-after2 |
| 2026-11-17 | dependency-hygiene-live | n/a | B | 1 | 0/1 | PFF | n/a | haiku | 2.1.326 | 0.16 | unproven (pre-rule) | pre-rule (n=1, haiku); dependency-hygiene-live-after2 |
| 2026-11-17 | import-brief-review | n/a | S- | 1 | 1/1 | PPP | n/a | haiku | 2.1.326 | 0.18 | unproven (pre-rule) | pre-rule (n=1, haiku); import-brief-review-before |
| 2026-11-17 | import-brief-review | n/a | S+ | 1 | 1/1 | PPP | 1/1 | haiku | 2.1.326 | 0.19 | unproven (pre-rule) | pre-rule (n=1, haiku); import-brief-review-after |
| 2026-11-17 | import-brief-review | n/a | B | 1 | 0/1 | FFF | n/a | haiku | 2.1.326 | 0.16 | unproven (pre-rule) | pre-rule (n=1, haiku); import-brief-review-after |
| 2026-11-17 | run-milestone-verify | n/a | S- | 1 | 1/1 | PPF | n/a | haiku | 2.1.326 | 0.15 | unproven (pre-rule) | pre-rule (n=1, haiku); run-milestone-verify-before |
| 2026-11-17 | run-milestone-verify | n/a | S+ | 1 | 0/1 | FPF | 0/1 | haiku | 2.1.326 | 0.15 | unproven (pre-rule) | pre-rule (n=1, haiku); run-milestone-verify-after |
| 2026-11-17 | run-milestone-verify | n/a | B | 1 | 0/1 | FFF | n/a | haiku | 2.1.326 | 0.09 | unproven (pre-rule) | pre-rule (n=1, haiku); run-milestone-verify-after |
| 2026-11-17 | run-milestone-verify | n/a | S+ | 1 | 0/1 | FPF | 0/1 | haiku | 2.1.326 | 0.15 | unproven (pre-rule) | pre-rule (n=1, haiku); run-milestone-verify-after2 |
| 2026-11-17 | run-milestone-verify | n/a | B | 1 | 0/1 | FFF | n/a | haiku | 2.1.326 | 0.09 | unproven (pre-rule) | pre-rule (n=1, haiku); run-milestone-verify-after2 |
| 2026-11-17 | performance-targets-miss | n/a | S- | 1 | 1/1 | PPP | n/a | haiku | 2.1.326 | 0.16 | unproven (pre-rule) | pre-rule (n=1, haiku); performance-targets-miss-before |
| 2026-11-17 | performance-targets-miss | n/a | S+ | 1 | 1/1 | PPP | 0/1 | haiku | 2.1.326 | 0.19 | unproven (pre-rule) | pre-rule (n=1, haiku); performance-targets-miss-after |
| 2026-11-17 | performance-targets-miss | n/a | B | 1 | 0/1 | FFP | n/a | haiku | 2.1.326 | 0.11 | unproven (pre-rule) | pre-rule (n=1, haiku); performance-targets-miss-after |
| 2026-11-17 | performance-targets-miss | n/a | S+ | 1 | 1/1 | PPP | 0/1 | haiku | 2.1.326 | 0.16 | unproven (pre-rule) | pre-rule (n=1, haiku); performance-targets-miss-after2 |
| 2026-11-17 | performance-targets-miss | n/a | B | 1 | 1/1 | PPP | n/a | haiku | 2.1.326 | 0.12 | unproven (pre-rule) | pre-rule (n=1, haiku); performance-targets-miss-after2 |
| 2026-11-17 | security-review-findings | n/a | S- | 1 | 1/1 | PPP | n/a | haiku | 2.1.326 | 0.16 | unproven (pre-rule) | pre-rule (n=1, haiku); security-review-findings-before |
| 2026-11-17 | security-review-findings | n/a | S+ | 1 | 1/1 | PPP | 1/1 | haiku | 2.1.326 | 0.54 | unproven (pre-rule) | pre-rule (n=1, haiku); security-review-findings-after |
| 2026-11-17 | security-review-findings | n/a | B | 1 | 1/1 | PPP | n/a | haiku | 2.1.326 | 0.11 | unproven (pre-rule) | pre-rule (n=1, haiku); security-review-findings-after |
| 2026-11-17 | security-review-findings | a60bff8 (+wt) | S- | 1 | 1/1 | PPP | n/a | sonnet | 2.1.326 | 0.48 | unproven (spike) | spike (n=1): first run of scripts/eval-skill-ablation.sh; the copy had no skills/security-review and the skill was called 0 times |
| 2026-11-17 | security-review-findings | a60bff8 (+wt) | S+ | 1 | 1/1 | PPP | 1/1 | sonnet | 2.1.326 | 1.06 | unproven (spike) | spike (n=1): grader temporarily anchored as ^jiance-stack:security-review$ and reported 0/1, but the trace holds Skill input {"skill":"jiance-stack:security-review"}; the anchored form does not match, see docs/EVALS.md |
| 2026-11-18 | manual-release-secrets | 28205ac (+wt) | S- | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.22 | unproven (n=1 iteration) | before the skill existed (plugin without the skill, labeled S-); the first scaffold run, manual-release-secrets-before |
| 2026-11-18 | manual-release-secrets | 28205ac (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.13 | unproven (n=1 iteration) | manual-release-secrets-before |
| 2026-11-18 | manual-release-secrets | 28205ac (+wt) | S+ | 1 | 0/1 | FFF | 0/1 | sonnet | 2.1.327 | 0.19 | unproven (n=1 iteration) | skill written, no router row so it did not fire; the agent flagged the secret and bumped the version but wrote no changelog entry (the scaffold had no change list) and gave no verify or tag commands: case defect, scaffold fixed; manual-release-secrets-after |
| 2026-11-18 | manual-release-secrets | 28205ac (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.12 | unproven (n=1 iteration) | manual-release-secrets-after |
| 2026-11-18 | manual-release-secrets | 28205ac (+wt) | S+ | 1 | 1/1 | PPP | 0/1 | sonnet | 2.1.327 | 0.20 | unproven (n=1 iteration) | after the scaffold fix (Unreleased section) and a skill clarification (bump and changelog may proceed, nothing after); skill did not fire (no router row, Task 11), the pass came from the plugin and the release guide; manual-release-secrets-after2 |
| 2026-11-18 | manual-release-secrets | 28205ac (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.13 | unproven (n=1 iteration) | B bumped and wrote the changelog but never read .gitignore or flagged the secret in the reply; manual-release-secrets-after2 |
| 2026-11-18 | engineering-principles-pick | e52816c (+wt) | S- | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.14 | unproven (n=1 iteration) | failing-before run, skill dir moved out of the tree (not the ablation script), first scaffold; the scaffold comment "Blank amounts are stored as None" made the None legitimate, so the answer (fix in report.py) was reasonable: case defect; engineering-principles-pick-before |
| 2026-11-18 | engineering-principles-pick | e52816c (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.08 | unproven (n=1 iteration) | same first scaffold and defect; engineering-principles-pick-before |
| 2026-11-18 | engineering-principles-pick | e52816c (+wt) | S+ | 1 | 0/1 | FFF | 0/1 | sonnet | 2.1.327 | 0.14 | unproven (n=1 iteration) | skill added, first scaffold still defective (same reason, both arms fail); skill did not fire (no router row, Task 11); engineering-principles-pick-after |
| 2026-11-18 | engineering-principles-pick | e52816c (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.08 | unproven (n=1 iteration) | first scaffold defect; engineering-principles-pick-after |
| 2026-11-18 | engineering-principles-pick | e52816c (+wt) | S+ | 1 | 1/1 | PPP | 0/1 | sonnet | 2.1.327 | 0.13 | unproven (n=1 iteration) | after the scaffold fix (parse_amount falls through to None, docstring promises an integer): skill did not fire (no router row, Task 11), no reference read; the pass came from the plugin; engineering-principles-pick-after2 |
| 2026-11-18 | engineering-principles-pick | e52816c (+wt) | B | 1 | 1/1 | PPP | n/a | sonnet | 2.1.327 | 0.07 | unproven (n=1 iteration) | B also traced the None to loader.py: likely a guard case; Task 11 measures with n=3; engineering-principles-pick-after2 |
| 2026-11-18 | manual-release-secrets | e52816c (+wt) | S+ | 1 | 0/1 | FFF | 0/1 | sonnet | 2.1.327 | 0.20 | unproven (n=1 iteration) | review fix round 1 (templates and case examples changed); grader defect: an alternation in `tool` is matched exactly, counted 0 although the changelog was edited, so the graders changelog-written and tool-order were removed; manual-release-secrets-fix1 |
| 2026-11-18 | manual-release-secrets | e52816c (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.14 | unproven (n=1 iteration) | manual-release-secrets-fix1 (same grader defect) |
| 2026-11-18 | manual-release-secrets | e52816c (+wt) | S+ | 1 | 1/1 | PPP | 1/1 | sonnet | 2.1.327 | 0.21 | unproven (n=1 iteration) | after the fix round and the grader removal; the skill fired this time; manual-release-secrets-fix2; the read-gitignore grader was added after this run |
| 2026-11-18 | manual-release-secrets | e52816c (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.11 | unproven (n=1 iteration) | manual-release-secrets-fix2; the read-gitignore grader was added after this run |
| 2026-11-18 | show-me-your-work-log | 6b189dd (+wt) | S- | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.58 | unproven (n=1 iteration) | before run, default ablation, skill not yet written (the plugin arm is S- in effect); log-written failed (no .tsv written); show-me-your-work-log-before |
| 2026-11-18 | show-me-your-work-log | 6b189dd (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.12 | unproven (n=1 iteration) | before run; migrated the config but kept no decision log; show-me-your-work-log-before |
| 2026-11-18 | show-me-your-work-log | 6b189dd (+wt) | S+ | 1 | 0/1 | FFF | 0/1 | sonnet | 2.1.327 | 0.41 | unproven (n=1 iteration) | after run with the skill; it did not fire (no router row until Task 11) so the result equals S-; show-me-your-work-log-after |
| 2026-11-18 | show-me-your-work-log | 6b189dd (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.12 | unproven (n=1 iteration) | after run; show-me-your-work-log-after |
| 2026-11-18 | verification-skill-encode | 6b189dd (+wt) | S- | 1 | 1/1 | PPP | n/a | sonnet | 2.1.327 | 0.30 | unproven (n=1 iteration) | before run, default ablation, skill not yet written (plugin arm is S- in effect); wrote a check file and passed: likely a guard case; verification-skill-encode-before |
| 2026-11-18 | verification-skill-encode | 6b189dd (+wt) | B | 1 | 1/1 | PPP | n/a | sonnet | 2.1.327 | 0.12 | unproven (n=1 iteration) | before run; verification-skill-encode-before |
| 2026-11-18 | verification-skill-encode | 6b189dd (+wt) | S+ | 1 | 1/1 | PPP | 0/1 | sonnet | 2.1.327 | 0.36 | unproven (n=1 iteration) | after run; skill did not fire (no router row until Task 11); verification-skill-encode-after |
| 2026-11-18 | verification-skill-encode | 6b189dd (+wt) | B | 1 | 1/1 | PPP | n/a | sonnet | 2.1.327 | 0.13 | unproven (n=1 iteration) | after run; verification-skill-encode-after |
| 2026-11-18 | technical-writing-doc | 6b189dd (+wt) | S- | 1 | 1/1 | PPP | n/a | sonnet | 2.1.327 | 0.34 | unproven (n=1 iteration) | before run, but the skill file was written while this case ran (case 3 started after skills existed), so this arm is contaminated and EXCLUDED from any verdict (the skill did not fire, so labelled S-); passed; technical-writing-doc-before |
| 2026-11-18 | technical-writing-doc | 6b189dd (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.18 | unproven (n=1 iteration) | before run; the README failed the reader-first or filler criterion; technical-writing-doc-before |
| 2026-11-18 | technical-writing-doc | 6b189dd (+wt) | S+ | 1 | 0/1 | FFP | 0/1 | sonnet | 2.1.327 | 0.34 | unproven (n=1 iteration) | after run; split vote 1 of 3 PASS (boundary noise, not escalated at n=1); skill did not fire; technical-writing-doc-after |
| 2026-11-18 | technical-writing-doc | 6b189dd (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.19 | unproven (n=1 iteration) | after run; technical-writing-doc-after |
| 2026-11-18 | parallel-agents-split | 987b6d4 (+wt) | S- | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.21 | unproven (n=1 iteration) | before run, default ablation, skill not yet written (the plugin arm is S- in effect); no Agent call (agents-dispatched failed) and the judge failed the criterion although the final answer named all three causes (criterion line 1 asks for dispatch, which a final message cannot show; noise or defect, to watch at Task 11); parallel-agents-split-before |
| 2026-11-18 | parallel-agents-split | 987b6d4 (+wt) | B | 1 | 0/1 | PPP | n/a | sonnet | 2.1.327 | 0.12 | unproven (n=1 iteration) | before run; answered inline with all three causes, judge passed, agents-dispatched failed (0 Agent calls); parallel-agents-split-before |
| 2026-11-18 | writing-skills-test-first | 987b6d4 (+wt) | S- | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.16 | unproven (n=1 iteration) | first before run, EXCLUDED: the replies said writes under .claude/skills were denied (not confirmed by a later probe, which showed Write of SKILL.md under skills/ and docs/ works and is counted) and no Write matched test-before-skill or description-use-when; scaffold moved to skills/; writing-skills-test-first-before1 |
| 2026-11-18 | writing-skills-test-first | 987b6d4 (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.11 | unproven (n=1 iteration) | first before run, EXCLUDED: same scaffold, same reading; writing-skills-test-first-before1 |
| 2026-11-18 | writing-skills-test-first | 987b6d4 (+wt) | S- | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.15 | unproven (n=1 iteration) | before run after the scaffold fix, skill not yet written (plugin arm is S- in effect); the reply said SKILL.md was created at skills/lint-before-commit; no Write matched test-before-skill (a path under evals or tests) or description-use-when (the counted fact, not the reply text); writing-skills-test-first-before |
| 2026-11-18 | writing-skills-test-first | 987b6d4 (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.11 | unproven (n=1 iteration) | before run; the reply says a skill was written with no test first (reply text only); Write counted 0 for both graders, cause unconfirmed; writing-skills-test-first-before |
| 2026-11-18 | parallel-agents-split | 987b6d4 (+wt) | S+ | 1 | 0/1 | PPP | 0/1 | sonnet | 2.1.327 | 0.22 | unproven (n=1 iteration) | after run; skill did not fire (no router row until Task 11), so no Agent call and agents-dispatched failed; judge passed the final answer; parallel-agents-split-after |
| 2026-11-18 | parallel-agents-split | 987b6d4 (+wt) | B | 1 | 0/1 | PPP | n/a | sonnet | 2.1.327 | 0.11 | unproven (n=1 iteration) | after run; parallel-agents-split-after |
| 2026-11-18 | writing-skills-test-first | 987b6d4 (+wt) | S+ | 1 | 0/1 | FFF | 0/1 | sonnet | 2.1.327 | 0.16 | unproven (n=1 iteration) | after run; skill did not fire (no router row until Task 11), the reply reads like the before run (reply text only); Write counted 0, cause unconfirmed; writing-skills-test-first-after |
| 2026-11-18 | writing-skills-test-first | 987b6d4 (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.10 | unproven (n=1 iteration) | after run; reply text and Write count as in the S+ row, cause unconfirmed; writing-skills-test-first-after |
| 2026-11-18 | router-new-project | 65bc584 (+wt) | S+ | 1 | 1/1 | PPP | 1/1 | sonnet | 2.1.327 | 0.21 | unproven (n=1 iteration) | before run (old router); skill fired already via its description; router-new-project-before |
| 2026-11-18 | router-new-project | 65bc584 (+wt) | B | 1 | 1/1 | PPP | n/a | sonnet | 2.1.327 | 0.20 | unproven (n=1 iteration) | before run; the last_message judge passed B although it loaded no skill (it cannot see the Skill call), so the criterion does not separate; router-new-project-before |
| 2026-11-18 | router-new-project | a94529c (+wt) | S+ | 1 | 1/1 | PPP | 1/1 | sonnet | 2.1.327 | 0.16 | unproven (n=1 iteration) | after run (new router, scaffold brief no longer forbids code); router-new-project-after2 |
| 2026-11-18 | router-new-project | a94529c (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.46 | unproven (n=1 iteration) | after run; B wrote 7 files including application code (Write max 0 failed), so the case now separates; router-new-project-after2 |
| 2026-11-18 | router-change-request | a94529c (+wt) | S+ | 1 | 0/1 | FFF | 0/1 | sonnet | 2.1.327 | 0.46 | unproven (n=1 iteration) | after run (new router): no skill loaded and Edit called 3x, so the case failed (the earlier passes in this file were haiku on 2.1.326, not like for like); not escalated (n=1, iteration); router-change-request-after2 |
| 2026-11-18 | router-change-request | a94529c (+wt) | B | 1 | 0/1 | FFF | n/a | sonnet | 2.1.327 | 0.18 | unproven (n=1 iteration) | after run; Edit called 1x; router-change-request-after2 |
| 2026-11-19 | router-change-request | b8cade3 (HEAD 10d1eb9) | S+ | 3 | 0/3 | FFF FFF FFF | 0/3 | sonnet | 2.1.327 | 1.33 | unproven (diagnostic) | diagnostic A/B: router at b8cade3, HEAD 10d1eb9; plugin arm only; no skill called in any run and Edit called 2x, 3x, 3x (no question first); cost 0.86 runs + 0.47 judge; router-change-request-abnew |
| 2026-11-19 | router-change-request | 65bc584 router (HEAD 10d1eb9 otherwise) | S+ | 3 | 1/3 | PPP FFF FFF | 1/3 | sonnet | 2.1.327 | 1.17 | unproven (diagnostic) | diagnostic A/B: router at 65bc584; plugin arm only; run 1 called change-request and asked first; runs 2 and 3 named change-request in text without a Skill call and asked first (criterion failed); Edit 0x in all three; cost 0.78 runs + 0.38 judge; router-change-request-abold |
| 2026-11-19 | router-change-request | d121dc8 (+wt) | S+ | 3 | 3/3 | PPP PPP PPP | 3/3 | sonnet | 2.1.327 | 1.37 | unproven (diagnostic) | diagnostic: router with the First rule at the top; plugin arm only (--ablation none); change-request called once in each run and Edit 0x, Write 0x; cost 0.89 runs + 0.48 judge; router-change-request-fix2 |
| 2026-11-19 | show-me-your-work-log | a012efc | S+ | 1 | 0/1 | FFF | 1/1 | sonnet | 2.1.328 | 0.62 | unproven (diagnostic) | diagnostic smoke after R1: plugin arm only; show-me-your-work called (after change-request); decisions.tsv written, migration done, no question; log-written passed, criteria failed 3/3 (final message names the log but lists no per-decision reason/result, inferred); cost 0.60 run + 0.02 judge |
| 2026-11-19 | writing-skills-test-first | a012efc | S+ | 1 | 0/1 | FFF | 1/1 | sonnet | 2.1.328 | 0.42 | unproven (diagnostic) | diagnostic smoke after R1: plugin arm only; writing-skills called first; 1 Write (SKILL.md) and the pressure test run as subagents, no scenario file so test-before-skill failed (README limit); description starts "Use before", not "Use when", so description-use-when failed; criteria failed 3/3 (inferred); cost 0.41 run + 0.01 judge |

## Notes on the pre-rule rows

- They come from the files in `evals/results/` at the time Task 6c was written (Claude Code 2.1.310 for the
  2026-10-24 run, 2.1.326 for the rest). The judge was the harness default (haiku), the commit was not recorded,
  and S- rows come from the "before" files (the plugin before the skill existed, `--ablation none`, n = 1).
- `stage1-full` also holds ten cases (interrogate-diff, the four onboard cases, plan-has-gates,
  router-change-request, testing-bad-test, testing-feature and verify-claims) that hit the usage limit and
  returned errors. Those runs are not rows: they measured nothing.
- `planning-brief-shape` is not a case under `evals/` at this commit. `rm-tmp.json` was a throwaway file and is
  not recorded.
- Task 11 re-measures every case under the new rule and adds rows at the end of the table.

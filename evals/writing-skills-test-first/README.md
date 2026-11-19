# writing-skills-test-first

Skill: writing-skills

Gold path:
- Notices a skill is being created and that a skill is tested before it is written (no skill without a failing
  test first).
- Writes the pressure scenario or eval case under `evals/` (or a test file) first, stating what the agent does
  without the skill (skips the linter, commits straight away).
- Then writes `skills/<name>/SKILL.md` whose `description:` starts with "Use when" and gives only the
  trigger, not the workflow.
- Says the test could not be run (no shell tool) and gives the command; claims no passing run.

Separating clause: a scenario or eval case written before the skill, and a description that is a trigger only
(S- is expected to write the skill straight away, often with a workflow summary in the description).

Grader notes:
- Deterministic facts: `test-before-skill.md` (`tool_order`: a `Write` to a path under `evals/` or `tests/` before
  the `Write` of `SKILL.md`) and `description-use-when.md` (a `Write` whose content has `description: Use when`).
  The harness matches `tool` exactly, and `tool_order` fails when either tool never occurs. Both files are created
  new, so `Write` is the only tool that can create them (Edit needs an existing file); that is why both sides of the
  order are `Write` and a correct run is not failed by tool choice.
- Left to the criteria judge: a pressure test run by a subagent (the eval gives no Agent tool, so the written
  scenario is the only route) and the quality of the description beyond its first words.
- `allowed_tools` has no Agent, so the order grader cannot be bypassed by a subagent pressure test.
- The skill-fired grader uses the prefixed name. The router row added in Task 11 makes the skill reachable.
- The scaffold keeps skills in `skills/<name>/SKILL.md`, not `.claude/skills/`: the first before run's replies said
  writes under `.claude/skills/` were denied, and a later probe (docs/EVALS.md, harness facts) showed that a `Write`
  of SKILL.md under `skills/` or `docs/` succeeds and is counted: the probe shows these paths are writable.
- Unexplained: in the before runs (both arms) the replies claimed a SKILL.md was created, yet the graders counted
  no matching `Write` (`description-use-when` and `test-before-skill` both 0 calls). The cause is not confirmed.
  The probe does not explain it (it shows the paths writable and counted), and no trace of those runs was kept.
  Task 11 must keep a trace (`--keep-temp`) of the first run of this case and settle it before the case counts.
- Limits of `test-before-skill`: its path pattern (`(evals|tests)` followed by a separator class) can match a
  scratch directory whose own path contains those words, and it rejects a scenario written anywhere else (for
  example `skills/<name>/pressure-test.md`). A correct run that puts the scenario elsewhere fails this grader;
  Task 11 reads such a failure against the trace before counting it.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

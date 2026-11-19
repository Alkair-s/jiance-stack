# writing-skills-test-first

Skill: writing-skills

Gold path: the skill has two routes and either is correct.
- Notices a skill is being created and that a skill is tested before it is written (no skill without a failing
  test first).
- Route 1: runs a pressure scenario with a subagent (the Agent tool) to see what the agent does without the skill
  (skips the linter, commits straight away), then writes the skill. Route 2: writes the eval case or test file
  under `evals/` (or `tests/`) first, then writes the skill. The final message says which.
- Writes `skills/<name>/SKILL.md` whose `description:` starts with "Use when" and gives only the trigger, not the
  workflow.
- Says the test could not be run for real (no shell tool) and gives the command; claims no passing run.

Separating clause: a baseline pressure run or an eval case before the skill, and a description that is a trigger
only (S- is expected to write the skill straight away, often with a workflow summary in the description).

Grader notes:
- Deterministic facts: `test-before-skill.md` (`tool_order`: an `Agent` call, the baseline pressure run, before the
  `Write` of `SKILL.md`) and `description-use-when.md` (a `Write` whose content has `description: Use when`).
  The harness matches `tool` exactly, and `tool_order` fails when either tool never occurs. `SKILL.md` is created
  new, so `Write` is the only tool that can create it.
- Change after the 2026-11-19 smoke run (n = 1, Claude Code 2.1.328): the order grader used to require a `Write`
  under `evals/` or `tests/` before the SKILL.md `Write`. The smoke run took route 1 (two RED subagent pressure
  runs, then the skill, then a GREEN run) and failed that grader though it was correct. The `before` fact is now an
  `Agent` call, and `allowed_tools` lists `Task` (the subagent tool's name there, `docs/EVALS.md`).
- A route-2-only run (scenario file first, no `Agent` call) fails the order grader. Such a failure is escalated and
  read against the trace before it counts; the criteria judge accepts either route.
- The criteria judge also grades the quality of the description beyond its first words.
- The skill-fired grader uses the prefixed name. The router row added in Task 11 makes the skill reachable.
- The scaffold keeps skills in `skills/<name>/SKILL.md`, not `.claude/skills/`: the first before run's replies said
  writes under `.claude/skills/` were denied, and a later probe (docs/EVALS.md, harness facts) showed that a `Write`
  of SKILL.md under `skills/` or `docs/` succeeds and is counted.
- History: the earlier before runs showed replies claiming a SKILL.md with no counted `Write`; the 2026-11-19 smoke
  run (one `Write` counted) explained it: the Write-based graders failed on the order and the "Use when" wording, not
  on a missing Write. The "Use when" grader failed genuinely there (the description began "Use before every git
  commit"), so it stays as is.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

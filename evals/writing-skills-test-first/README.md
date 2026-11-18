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
- The skill-fired grader uses the prefixed name. The skill has no router row until Task 11, so S+ may not fire.
- Defect found in the first before run: the scaffold put skills under `.claude/skills/` and Claude Code denies
  writes there in the eval's no-prompt mode (no Write call happened in either arm, so every deterministic grader
  failed). Skills now live in `skills/<name>/SKILL.md` in the scaffold.

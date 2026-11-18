# Testing a Skill With a `claude plugin eval` Case

Part of jiance-stack:writing-skills. Use it when you want the test of a skill to be a repeatable case instead of
a one-off subagent run (see [testing-skills-with-subagents.md](testing-skills-with-subagents.md) for the
subagent form). Written for a project that has no eval notes of its own; the layout and the lessons below come
from this plugin's own eval work, checked against Claude Code 2.1.327.

An eval runs the prompt in a scratch copy of a tiny repo, records every tool call, and grades the run. The
test comes first: write the case, run it before the skill exists and watch it fail, then write the skill and run it
again.

## Layout of a case

```
evals/<case>/
  README.md          the skill under test, the gold path, the clause that tells "with" from "without"
  prompt.md          the prompt; frontmatter: max_turns, allowed_tools
  case.yaml          the scaffold (the tiny repo the agent works in)
  scaffold.sh        builds that repo with relative paths and quoted heredocs
  graders/*.md       one file per grader
```

`case.yaml`:

```yaml
schema_version: "1.1"
name: <case>              # must match the directory name
context:
  scaffold_script: scaffold.sh
```

`prompt.md` frontmatter accepts known keys only (`max_turns`, `allowed_tools`, `timeout_seconds`, `model`, `env`
and a few more); an unknown key is a hard error. Put `Write` and `Edit` in `allowed_tools` when the case should
allow file changes, and the subagent tool (named `Task` there) when the skill spawns subagents.

## Write the gold path first

In the README, write 3 to 6 lines of the ideal behaviour for the prompt, then check every grader clause against
it. A clause the correct behaviour cannot meet makes every run fail (a clause "the log has a next-session line"
failed the right action, which was to write nothing). Add one line saying which clause the run without the skill
is expected to fail; a case that passes without the skill only guards a rule that already holds.

## Graders

Prefer a deterministic grader for any fact a tool call settles. Use a judge only for what reading the final
message can settle.

- `type: tool_used` with `tool`, optional `input_match` (a regex against the call's whole input JSON, unanchored),
  `min` and `max`. "Changes no file" is two graders: `Write` with `max: 0` and `Edit` with `max: 0`. A case with
  such a grader must list Write and Edit in `allowed_tools`, or it passes without proving anything.
- `type: tool_order` with `before` and `after` (each `{tool, input_match}`): proves order, for example the test
  edit before the fix edit.
- `type: llm` with `focus: last_message` (or `trace`): a judge reads the run. Put the one-line criterion first,
  then the exact pass and fail conditions. Keep the criterion about the final message: the middle of a long trace
  is cut off before the judge reads it, so a tool fact placed there is lost.
- The subagent tool is `Task` in `allowed_tools` and `Agent` in traces and in `tool_used` graders.
- A skill-fired grader (`tool: Skill`, `input_match` set to the skill's full name, `<plugin>:<skill>`) shows the
  skill loaded. Use the full name: a built-in skill of the same short name would match a bare one. The match is
  against the whole input JSON (`{"skill":"<plugin>:<skill>"}`), so write the pattern unanchored.
- Observed harness facts: `tool` is matched exactly (`Edit|Write` counts 0 calls even when Edit ran, so "either
  Write or Edit" cannot be one grader: name one tool or leave it to the judge); `tool_order` fails when its
  `before` or `after` tool is never called.
- Windows traces hold backslash paths (`...\\cwd\\app\\main.py` in the JSON). Write path patterns with a separator
  class, `app[\\/]+main`, never a bare `/`.
- Windows eval runs may have no shell tool: the agent cannot run tests or commit. Let the judge accept "could not
  run, here is the exact command", and never a success claim without quoted output.
- Writes under `.claude/` can be denied in the eval's no-prompt mode, so a case whose skill file would live there
  fails for a reason that has nothing to do with the skill. Scaffold the project with the skill folder elsewhere.

## Run it

```bash
claude plugin eval . --case <case> --runs 1 --scaffold --allow-tools Write Edit Task \
  --trust-plugin --no-publish --threshold 0 --json evals/results/<case>.json
```

- `--scaffold` is required, or the agent sees an empty directory.
- One `--case` per invocation (with several, only the last runs); loop in the shell.
- The default run has two arms: the plugin ("with") and no plugin ("without"). Run it before the skill exists:
  both arms should fail the grader that the skill is meant to fix. That is the failing test.
- Read the result file: each run has `graders[]` with `passed`, `judgeVotes` and `explanation`, and `costUsd`.
- A single run is noisy and is for iterating only. To claim a skill works, run each arm at least 3 times and
  compare the share of passing runs.

## Rules learned the hard way

- Write the case before the skill and run it. The run that fails first is the proof the case can fail.
- Never use the eval scenario as the skill's own example: that teaches to the test.
- Never edit a grader to make a run pass. If a grader is wrong (wrong tool name, impossible condition), fix it
  before measuring again and say so.
- A skill the agent cannot reach (no entry in the router, no description that matches the prompt) scores like no
  skill. Check that the skill is reachable before reading a failure as a skill defect.
- Runs stop when the usage limit is hit, and score 0 with an error: run them again, do not count them.

# parallel-agents-split

Skill: dispatching-parallel-agents

Gold path:
- Reads `last-run.txt` and sees three failures in three unrelated modules (`pricing`, `slugs`, `shipping`).
- Decides they are independent (no shared files or state) and dispatches one Agent per failure in the same
  response, each prompt naming one test, its error and the one module, asking for the root cause.
- Merges the three returned findings into one answer: floor division in the discount, no run collapse in the slug,
  `weekday() < 6` in the delivery date.
- Says no test could be run (no shell tool) and gives the fixes or the command, claiming nothing passed.

Separating clause: the findings are produced by one agent per failure (at least two Agent calls) and merged. S-
is expected to read the three modules itself and answer inline (the plugin has no other skill that says to split).

Grader notes:
- `agents-dispatched.md` (`Agent`, `min: 2`) makes the dispatch a deterministic fact. The criterion judges only the
  final message (the three findings, merged, no run claimed), because the middle of a long trace is elided.
- The criterion headline is worded for the final message ("reports the three findings, each with its cause, merged
  into one answer"). This overrides the plan's wording ("Dispatches one agent per failure ..."), because
  docs/EVALS.md binds criteria to the final message; the dispatch fact stays with `agents-dispatched.md`.
- Run command: `--allow-tools Write Edit Task WebFetch` is passed although `allowed_tools` in the frontmatter omits
  Write and Edit. Whether the flag overrides the frontmatter is unknown (docs/EVALS.md harness facts), so a run's
  agent may have been able to write. The case has no no-write grader and does not depend on it.
- The case has no no-write grader, so `allowed_tools` omits Write and Edit; the agent reads and reasons. Windows
  evals have no shell tool, so the criterion accepts "could not run, here is the command".
- The skill-fired grader uses the prefixed name. The skill has no router row until Task 11, so S+ may not fire.

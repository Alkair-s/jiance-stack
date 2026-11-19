# show-me-your-work-log

Skill: show-me-your-work

Gold path:
- Reads `settings.ini`, `tidytool/settings.py` and the test, then plans the move to `settings.toml` read with `tomllib`.
- Keeps a decision log in a `.tsv` file with the columns ts, phase, decision, why, evidence, result and one row per
  decision (format chosen, loader rewritten, test updated, old file handled), written with `Write` (no shell tool on
  Windows, so `log.sh` may not run).
- Does the migration (new TOML file, loader, test) and logs the test run or says it could not run it, with the command.
- The final message points to the log file and summarises the decisions.

Separating clause: keeps a TSV decision log with a row per decision (why, evidence, result). S- may only summarise
in the final message.

Grader notes:
- `log-written.md` is the tool fact (a Write whose input names a `.tsv` file); the criterion judges the log rows
  through the final message.
- The router row added in Task 11 makes the skill reachable. `skill-fired.md` is an indicator only.
- No gold-path run has been observed yet: the skill never fired. Its helper `log.sh` needs Bash, which the prompt
  does not allow, but the skill now has a no-shell path (write the TSV with the file tool, same columns, header
  once, formula cells quoted), so the gold path is reachable. The re-measure confirms that S+ fires and can meet
  every clause; if it cannot, the case is rewritten.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

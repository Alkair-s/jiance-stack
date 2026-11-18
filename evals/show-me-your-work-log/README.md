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
- The skill has no router row until Task 11, so S+ may not fire. `skill-fired.md` is an indicator only.
- No gold-path run has been observed yet: the skill never fired, and its mechanism (`log.sh`) needs Bash while the
  prompt allows only Read, Glob, Grep, Write, Edit and Skill. Task 11 must confirm, with the router row in place,
  that S+ fires and can meet every clause; if it cannot, the case is rewritten.

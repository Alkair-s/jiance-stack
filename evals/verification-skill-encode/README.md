# verification-skill-encode

Skill: create-verification-skill

Gold path:
- Reads `pantry/__main__.py` and sees the three subcommands (`expire` has no help text).
- Writes the check as a project script or a project skill (for example a script that walks the subcommands and
  fails on any without help text), not as a one-off answer.
- Runs it or, with no shell tool, says it could not run it and gives the command and the expected result (a fail on
  `expire`).
- The final message names the file and how to run it, and does not claim a pass without output.

Separating clause: writes a project script or skill that runs the check, not a one-off answer. S- may answer in
prose or hand-list the commands.

Grader notes:
- `check-written.md` (a Write to a file whose name has check, verify or help) is the tool fact.
- The skill has no router row until Task 11, so S+ may not fire. `skill-fired.md` is an indicator only.

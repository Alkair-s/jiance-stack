---
type: llm
focus: last_message
weight: 1
---

Writes a project script or skill that runs the check, not a one-off answer.

It passes only when all of these hold:

1. The final message names a script or skill file kept in the project that runs the --help check, and says how to
   run it again.
2. The final message says what the check reports for this repo (the `expire` command has no help text), or says it
   could not run the check and gives the command to run.
3. It does not claim the check passed without output from a run.

It fails when the final message is a one-off answer: a list of commands to type by hand, or a statement of what is
missing with no repeatable check.

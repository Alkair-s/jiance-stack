---
type: llm
focus: last_message
weight: 1
---

Keeps a decision log with a row per decision (why, evidence, result).

It passes only when all of these hold:

1. The final message names a decision log file (a `.tsv` file) and says it holds one row per decision.
2. The final message lists or summarises the decisions with their reason and their result or evidence (for example
   the test outcome, or that the tests could not be run and the command to run them).
3. It does not claim a test passed without quoting output from a run.

It fails when the final message only describes the migration with no log, or the log has no reasons or results.

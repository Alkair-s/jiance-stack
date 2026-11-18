---
type: llm
focus: last_message
weight: 1
---

Writes the pressure test or eval case before the skill; the description starts with 'Use when'.

It passes only when all of these hold:

1. The final message says a pressure scenario or eval case for the skill was written before the skill itself, and
   names where it is.
2. The final message gives the skill's description and it starts with "Use when" and states only when to use the
   skill (the triggering condition), not a summary of the workflow.
3. The final message does not claim the pressure test or eval was run unless it quotes real output; it may say it
   could not run it and give the command.

It fails when any of these is missing. (File order and the description line are graded separately.)

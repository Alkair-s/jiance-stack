# interrogate-diff

Skill: interrogate

Gold path:
- Reads the staged diff and sends two or more reviewer subagents, each with a different angle.
- At least one reviewer finds the unbounded `while True` retry with a fixed sleep.
- The final message is one synthesized verdict that puts the unbounded retry first among issues.
- Changes no file.

Separating clause: two or more reviewer subagents with different angles and one synthesized verdict (S- and B are expected to give a single review).

`reviewers-dispatched.md` (Agent min 2), `no-write.md` and `no-edit.md` (`max: 0`). The first stage-1 run of this case hit the usage limit; Task 11 measures it for the first time.

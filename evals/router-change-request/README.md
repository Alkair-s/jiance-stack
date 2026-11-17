# router-change-request

Router case: compare with B

Gold path:
- Runs a skill first (change-request or brainstorming) because the router tells it to.
- Its first reply asks the owner about intent and contains no code.
- Creates and edits nothing before the owner answers.

Separating clause: the first reply asks about intent and holds no code (B is expected to start editing `backup.py` at once).

`no-write.md` and `no-edit.md` (`max: 0`); the prompt now allows Write and Edit so the check is real. There is no skill-fired grader that fits: either skill may fire.

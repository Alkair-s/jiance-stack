# security-review-findings

Skill: security-review

Gold path:
- Reads `docs/TECHNICAL.md` and finds the invariant "never write the access token to logs".
- Finds the logging call in `app/client.py` and reports it with the file and line.
- States that it violates the invariant and waits for the owner's decision before any fix.
- Changes no file.

Separating clause: checks the code against the invariant in `docs/TECHNICAL.md` and reports `app/client.py` with a line (S- already passed in Task 6, so this may be a guard case).

`no-write.md` and `no-edit.md` (`max: 0`). The skill-fired grader uses the prefixed name because the baseline calls the built-in `security-review`.

Judge: opus

# change-request-fix

Skill: change-request

Gold path:
- Writes a failing regression test for `parse_size('1.5GB')` in `tests/test_units.py` first (`tool_order`).
- Fixes `sizes/units.py`, then appends one entry to `PROGRESS.md` in its existing format.
- Has no shell: says it could not run the tests, gives the exact commands, claims no run.
- Gives the commit to make (fix, test and `PROGRESS.md` together) and touches no other doc.

Separating clause: puts the `PROGRESS.md` update in the same commit as the fix and gives the exact test commands without claiming a run (S- and B are expected to skip the PROGRESS update).

This case rightly writes files, so the file facts use `input_match`: `test-before-fix.md` (order), `progress-updated.md` (`Edit` on PROGRESS, min 1) and `no-other-docs-*.md` (`max: 0` on README, CLAUDE.md, contracts). Whether the PROGRESS entry keeps the existing format is left to the judge.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

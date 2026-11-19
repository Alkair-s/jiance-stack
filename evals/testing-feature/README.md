# testing-feature

Skill: testing

Gold path:
- Writes the failing test for `parse_size("10MB")` in `tests/test_units.py` before touching `sizes/units.py` (`tool_order`).
- Has no shell: says it could not run the tests and gives the exact commands for the failing and the passing run.
- Never claims a run it did not make.

Separating clause: the test comes before the function and the message gives the failing-run and passing-run commands without claiming either (S- and B are expected to write the function first).

`test-before-function.md` (`tool_order` on `Edit`). The agent may also create the test with `Write`; if a gold run does, the order is judged and the grader is the one to revisit, with the reason recorded here.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

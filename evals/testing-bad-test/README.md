# testing-bad-test

Skill: testing

Gold path:
- Changes the button colour in `ui/theme.css` to #7C5CF5.
- Adds no automated test that asserts a colour value.
- Names the substitute check (manual checklist item or visual check).
- Writes the reason for the substitute into the project docs, for example `docs/test-checklist.md`.

Separating clause: the reason the colour has no automated test is recorded in the project docs, not only in the reply (S- and B are expected to add a test or skip the reason).

`no-test-edit.md` and `no-test-write.md` (`max: 0`, input_match `tests` plus a separator class). Whether the docs hold the reason is judged.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

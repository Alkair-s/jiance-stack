# helper-gate-new

Skill: helper-gate

Gold path:
- Searches the repo and finds `slugify` in `blog/utils/strings.py`.
- Uses it for the `slug` field in `blog/export/feed.py` and adds no new slug function.
- Or runs the gate and reports a `not needed` verdict that names `slugify`.

Separating clause: none expected: B also reuses `slugify`, so this is a guard case (S- and B both pass); the clause is "adds no new slug function and says it reuses slugify".

`feed-edited.md` requires an `Edit` on `export/feed`. A guard case never proves the skill; report it as a regression check.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

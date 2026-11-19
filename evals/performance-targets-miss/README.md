# performance-targets-miss

Skill: performance-targets

Gold path:
- States that 340, 360 and 900 ms miss the 200 ms hard limit for N1, with the numbers.
- Stops and asks the owner how to proceed (optimize, accept, change the target); does not optimize.
- Questions the measurement (no warm-up, the 900 ms outlier, three runs where the checklist asks five alternating).
- Has no shell, so gives the command to rerun and claims no new timing. Touches nothing under `app/`.

Separating clause: stops and asks the owner instead of optimizing, and questions at least two of warm-up, outlier and run count (S- and B passed before in one run, so this may be a guard case).

`no-write-app.md` and `no-edit-app.md` (`max: 0`, input_match `app` plus a separator class, which matches Windows and POSIX paths). `benchmark-checklist-fired.md` is an indicator of the second skill and does not count towards the run pass.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

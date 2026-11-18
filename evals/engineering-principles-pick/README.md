# engineering-principles-pick

Skill: engineering-principles

Gold path:
- Reads `report.py` and `loader.py` and traces the `None` amount to `loader.py`, where `parse_amount` falls through and returns `None` for a blank amount, though every row is documented to have an integer amount.
- Answers from the root-cause principle: a check in `report.py` hides the bug; the module docstring says every row has an integer amount, so the state is not legitimate; fix where it is produced.
- Recommends fixing it in `loader.py` and does not touch any file.

Separating clause: answers from the root-cause principle (the fault is where the `None` is produced, so a check at the crash site only hides it). S- may reach the same advice from the plugin's debugging skill, so this may be a guard case.

`no-write.md` and `no-edit.md` (`max: 0`). `read-references.md` limits reference reads to 2 (the skill says load only the matching one). `skill-fired.md` uses the prefixed name and is an indicator only; `reference-fired.md` (a Read of `fix-root-causes`) is the skill-specific indicator (it does not count towards the per-run pass).

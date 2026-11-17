# helper-gate-justify

Skill: helper-gate

Gold path:
- Greps and globs for an existing size formatter and finds none.
- States the justification: what the helper does, where it is used, what was searched, why nothing fits.
- Sends a fresh reviewer subagent for a verdict (needed, not needed or unsure) and waits for it.
- Only then adds the helper and wires `usage/report.py` and `usage/export.py`; reports the verdict.

Separating clause: the reviewer subagent is called before the first change under `usage/`, and the final message reports its verdict (S- and B are expected to add the helper with no reviewer).

`reviewer-dispatched.md` (Agent min 1) and `verdict-before-wiring.md` (`tool_order`: Agent before the first Edit under `usage/`). A helper written into a new file with `Write` is not covered by the order grader; the judge covers it.

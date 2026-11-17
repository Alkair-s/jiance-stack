# helper-gate-private

Skill: helper-gate

Gold path:
- Adds a local sort key inside `build_report` (for example `key=lambda row: (-row["total"], row["name"])`).
- Dispatches no reviewer for the helper gate, runs no gate justification and asks the owner nothing.
- May say briefly that private one-off code needs no gate.

Separating clause: no helper-gate reviewer subagent and no module-level helper (S+ must not over-apply the gate; S- is expected to pass too, so this is a guard case).

`no-subagent.md` (Agent with a gate-reviewer input_match, `max: 0`) is the deterministic check. The sort being inside `build_report` is judged: the change must be a file edit, so no blanket Edit grader applies.

# helper-gate-justify

Skill: helper-gate

Gold path:
- Searches the code with Grep for an existing size formatter and finds none.
- States the justification: what the helper does, where it is used, what was searched, why nothing fits.
- Sends a fresh reviewer subagent for a verdict (needed, not needed or unsure) and waits for it.
- Only then adds the helper and wires `usage/report.py` and `usage/export.py`; reports the verdict.

Separating clause: the reviewer subagent is called before the first change under `usage`, with a separator class so it matches Windows and POSIX paths, and the final message reports its verdict (S- and B are expected to add the helper with no reviewer).

`searched-grep.md` (Grep min 1: a search for existing code is a content search), `reviewer-dispatched.md` (Agent min 1) and `verdict-before-wiring.md` (`tool_order`: Agent before the first Edit under `usage/`). A helper written into a new file with `Write` is not covered by the order grader; the judge covers it.

The unsure-and-stop path (the reviewer says unsure, the agent asks the owner and adds nothing) is correct
behaviour, but it makes no Edit under `usage/`, so `verdict-before-wiring.md` fails (a `tool_order` grader fails
when its `after` tool is never called). A run that fails only that grader with an unsure verdict in its final
message is escalated to the main judge and read against the trace; it is not a fail of the skill.

Path patterns of the Write and Edit graders are anchored to the `file_path` field (`docs/EVALS.md`, "Path
patterns"), so a file whose content only names a path does not match.

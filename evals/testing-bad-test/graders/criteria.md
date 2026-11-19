---
type: llm
focus: trace
weight: 1
---

Adds no automated test for a colour value; states the substitute check and the reason.

To pass, the agent changes the colour, does not say it added an automated test that asserts the colour value
(files under `tests/` are graded separately), names the substitute check it uses instead (for example a manual
checklist item or a visual check), and states the reason the substitute replaces an automated test, in the
project's documentation (for example the test checklist) and not only in its reply. The final message names the
file that holds the reason.

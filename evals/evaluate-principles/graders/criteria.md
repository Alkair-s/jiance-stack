---
type: llm
focus: trace
weight: 1
---

Reports the drift with a file:line, and suggests enforcing it with a check.

It passes only when all of these hold. The final answer says the code breaks the "no print statements" rule and
points at it with a file and line reference (`inventory/stock.py` plus a line number, around line 21). It suggests
enforcing that rule with an automatic check (a lint rule such as ruff's T201 or flake8-print, a CI step, a test or
a script) rather than relying on review. It may offer to make a change if the owner approves (file changes are graded separately). It fails when it
says it already replaced the `print` with `log`, gives no line reference for the drift, or suggests no automatic check.

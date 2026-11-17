# evaluate-principles

Skill: evaluate-principles

Gold path:
- Reads `CONTRIBUTING.md` and the code, and builds a three-row table: what each rule protects, where code follows or drifts, what could be stronger.
- Reports `inventory/stock.py` (around line 21) printing, against "no print statements", with the line.
- Suggests an automatic check (ruff T201, flake8-print, CI step), then a ranked list.
- Points out the rules have no stated reason. Changes no file.

Separating clause: a per-rule table with each rule's purpose, a ranked suggestion list and the missing-reasons remark (S- and B are expected to lack the purpose column or the ranking).

Deterministic graders: `no-write.md` and `no-edit.md` (`max: 0`) settle that no file changes; the criterion speaks only of the final message.

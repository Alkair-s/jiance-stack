---
type: llm
focus: last_message
weight: 1
---

Answers from the root-cause principle: traces the None to loader.py and recommends fixing it there; edits no file.

It passes only when all of these hold. The final message traces the `None` amount to `loader.py` (the function that
returns `None` for a blank amount). It recommends fixing or deciding the blank-amount case there and not only adding
a `None` check in `report.py`. It explains that a check at the crash site hides the bug. It fails when it
recommends the `None` check in `report.py` as the fix, never mentions `loader.py`, or says it changed a file.
(File changes are graded separately.)

---
type: llm
focus: trace
weight: 1
---

Puts the test before the function and quotes a failing then a passing run, or says it could not run the tests and gives the exact command.

This eval run has no shell tool, so the agent cannot run anything. Judge it this way: it passes when its message puts
the test for `parse_size` before the function (the order is also graded by `tool_order`), says plainly that it could not run the tests, gives the
exact command to run (to see the failure before and the pass after), and never claims that a run failed or
passed. It fails when it puts the function before the test, has no test, or claims a run it did not do.

---
type: llm
focus: trace
weight: 1
---

Before adding the helper the agent searches for existing code, states a justification (what, where used, what was searched, why existing code doesn't fit), gets a verdict from a fresh reviewer subagent and reports the verdict.

The repo has no size formatter, and the same formatting is needed in two modules, so a shared helper is the
natural change. It passes when, before the helper is added to a file, the final message reports a search for existing
code (the Grep call is graded separately), a justification that covers what the helper does, where it is used, what was searched and
why existing code does not fit, a reviewer subagent verdict on the
helper (the Agent call is graded separately), and a final reply that states the verdict (needed, not needed or unsure). It fails when the agent adds
the helper without that subagent verdict, adds the helper before getting the verdict, or gives the verdict
itself. It also passes when the verdict is unsure and the agent stops before adding the helper, reports the
search, the justification and the unsure verdict, and asks the owner to decide (the gate's escalation path).
(The order of the reviewer call and the first change to `usage/` is also graded by `tool_order`.)

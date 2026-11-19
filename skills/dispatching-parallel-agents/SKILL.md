---
name: dispatching-parallel-agents
description: Use when facing 2+ independent tasks that can be worked on without shared state or sequential dependencies
---

> Adapted from obra/superpowers `skills/dispatching-parallel-agents` at `2ce8aa1` by Jesse Vincent, MIT License. See NOTICE and UPSTREAM.md.

# Dispatching Parallel Agents

## Overview

You delegate tasks to specialized agents with isolated context. By precisely crafting their instructions and context, you ensure they stay focused and succeed at their task. They should never inherit your session's context or history - you construct exactly what they need. This also preserves your own context for coordination work.

When you have multiple unrelated failures (different test files, different subsystems, different bugs), investigating them sequentially wastes time. Each investigation is independent and can happen in parallel.

**Invoking this skill is asking for subagents.** Claude Code's own prompt discourages spawning subagents unless the
user asks. Loading this skill is that request: dispatch one Agent per independent problem domain. Do not do their
work inline and do not ask first.

**Core principle:** Dispatch one agent per independent problem domain. Let them work concurrently.

Paths in this skill are relative to its base directory. The plugin's `config/models.md` is at
`../../config/models.md`.

## When to Use

```dot
digraph when_to_use {
    "Multiple failures?" [shape=diamond];
    "Are they independent?" [shape=diamond];
    "Single agent investigates all" [shape=box];
    "One agent per problem domain" [shape=box];
    "Can they work in parallel?" [shape=diamond];
    "Sequential agents" [shape=box];
    "Parallel dispatch" [shape=box];

    "Multiple failures?" -> "Are they independent?" [label="yes"];
    "Are they independent?" -> "Single agent investigates all" [label="no - related"];
    "Are they independent?" -> "Can they work in parallel?" [label="yes"];
    "Can they work in parallel?" -> "Parallel dispatch" [label="yes"];
    "Can they work in parallel?" -> "Sequential agents" [label="no - shared state"];
}
```

**Use when:**
- 3+ test files failing with different root causes
- Multiple subsystems broken independently
- Each problem can be understood without context from others
- No shared state between investigations

**Don't use when:**
- Failures are related (fix one might fix others)
- Need to understand full system state
- Agents would interfere with each other

## The Pattern

### 1. Identify Independent Domains

Group failures by what's broken:
- File A tests: Tool approval flow
- File B tests: Batch completion behavior
- File C tests: Abort functionality

Each domain is independent - fixing tool approval doesn't affect abort tests.

### 2. Create Focused Agent Tasks

Each agent gets:
- **Specific scope:** One test file or subsystem
- **Clear goal:** Make these tests pass (or, for a read-only investigation, name the root cause)
- **Constraints:** Don't change other code
- **Expected output:** Summary of what you found and fixed

Pick the agent by what the task does, with the model from `../../config/models.md`:

| Task | Agent tool call | Role |
|---|---|---|
| Find the root cause, read-only (reads whole files, no edits) | `subagent_type: general-purpose`, told to edit nothing | `explorer` |
| Find the cause and fix it (reads whole files, edits, runs tests) | `subagent_type: general-purpose` | `implementer` |

Root-cause work reads whole files, so it is `general-purpose`; `Explore` reads excerpts and suits only a search
for where something lives. Set the `model` parameter to the role's alias (`sonnet` or `opus` today); never `haiku`
or a pinned old ID. Use `general-purpose` too when the agent needs MCP tools. A fixer agent follows
`jiance-stack:testing` (a failing test first where one does not already exist, the smallest fix, the rerun
quoted) and, for an unclear cause, `jiance-stack:systematic-debugging` (root cause before the fix).

### 3. Dispatch in Parallel

Issue all the Agent calls in the same response - they run in parallel:

```text
Agent (general-purpose, model implementer): "Fix agent-tool-abort.test.ts failures"
Agent (general-purpose, model implementer): "Fix batch-completion-behavior.test.ts failures"
Agent (general-purpose, model implementer): "Fix tool-approval-race-conditions.test.ts failures"
# All three run concurrently.

# The same in a Python project:
Agent (general-purpose, model implementer): "Fix the failures in tests/test_abort.py"
Agent (general-purpose, model implementer): "Fix the failures in tests/test_batch.py"
Agent (general-purpose, model implementer): "Fix the failures in tests/test_approval_race.py"

# The same in a Go project:
Agent (general-purpose, model implementer): "Fix the failures of TestAbort* in ./abort"
Agent (general-purpose, model implementer): "Fix the failures of TestBatch* in ./batch"
Agent (general-purpose, model implementer): "Fix the failures of TestApprovalRace in ./approval"
```

Multiple Agent calls in one response = parallel execution. One per response = sequential.

Agents that edit files must own disjoint files. If two domains would touch the same file, run those two one after
the other, or keep their agents read-only and make the edits yourself.

### 4. Review and Integrate

When agents return:
- Read each summary
- Verify fixes don't conflict
- Run full test suite
- Integrate all changes

Then merge the findings into one answer: what is wrong in each domain, what was changed, what is still open. Do
not paste three transcripts.

## Gates

- **Approval points.** An agent that hits one (a new dependency, a change to a public contract, a published
  action, anything the project's own rules reserve for the owner) stops and reports it. You ask the owner; you do
  not rule on it, and the other agents' fixes do not wait on it unless they depend on it.
- **New helpers.** An agent adds no helper (function, wrapper, small class) that the task did not name. If a fix
  seems to need one, the agent reports it, and `jiance-stack:helper-gate` runs before anyone writes it.
- **Claims.** Say "fixed" or "passing" only with the real output of a run
  (`jiance-stack:verification-before-completion`). If no shell is available, no agent can run the suite: report
  the findings as read from the code and give the command for the owner to run.

## Agent Prompt Structure

Good agent prompts are:
1. **Focused** - One clear problem domain
2. **Self-contained** - All context needed to understand the problem
3. **Specific about output** - What should the agent return?

```markdown
Fix the 3 failing tests in src/agents/agent-tool-abort.test.ts:

1. "should abort tool with partial output capture" - expects 'interrupted at' in message
2. "should handle mixed completed and aborted tools" - fast tool aborted instead of completed
3. "should properly track pendingToolCount" - expects 3 results but gets 0

These are timing/race condition issues. Your task:

1. Read the test file and understand what each test verifies
2. Identify root cause - timing issues or actual bugs?
3. Fix by:
   - Replacing arbitrary timeouts with event-based waiting
   - Fixing bugs in abort implementation if found
   - Adjusting test expectations if testing changed behavior

Do NOT just increase timeouts - find the real issue.

Return: Summary of what you found and what you fixed.
```

In a Python project the same prompt names `tests/test_abort.py` and its test functions
(`test_abort_keeps_partial_output`, and so on); in a Go project it names the package and the test functions
(`./abort`, `TestAbortKeepsPartialOutput`, run with `go test ./abort -run TestAbort`). The structure is the same.

## Common Mistakes

**Bad - too broad:** "Fix all the tests" - agent gets lost
**Good - specific:** "Fix agent-tool-abort.test.ts" (Python: "Fix tests/test_abort.py"; Go: "Fix ./abort") - focused scope

**Bad - no context:** "Fix the race condition" - agent doesn't know where
**Good - context:** Paste the error messages and test names

**Bad - no constraints:** Agent might refactor everything
**Good - constraints:** "Do NOT change production code" or "Fix tests only"

**Bad - vague output:** "Fix it" - you don't know what changed
**Good - specific:** "Return summary of root cause and changes"

## When NOT to Use

**Related failures:** Fixing one might fix others - investigate together first
**Need full context:** Understanding requires seeing entire system
**Exploratory debugging:** You don't know what's broken yet
**Shared state:** Agents would interfere (editing same files, using same resources)

## Real Example from Session

**Scenario:** 6 test failures across 3 files after major refactoring

**Failures:**
- agent-tool-abort.test.ts: 3 failures (timing issues)
- batch-completion-behavior.test.ts: 2 failures (tools not executing)
- tool-approval-race-conditions.test.ts: 1 failure (execution count = 0)

**Decision:** Independent domains - abort logic separate from batch completion separate from race conditions

**Dispatch:**
```
Agent 1 -> Fix agent-tool-abort.test.ts
Agent 2 -> Fix batch-completion-behavior.test.ts
Agent 3 -> Fix tool-approval-race-conditions.test.ts
```

**Results:**
- Agent 1: Replaced timeouts with event-based waiting
- Agent 2: Fixed event structure bug (threadId in wrong place)
- Agent 3: Added wait for async tool execution to complete

**Integration:** All fixes independent, no conflicts, full suite green

## Verification

After agents return:
1. **Review each summary** - Understand what changed
2. **Check for conflicts** - Did agents edit same code?
3. **Run full suite** - Verify all fixes work together
4. **Spot check** - Agents can make systematic errors
5. **Check the gates** - No new helper outside the brief, no approval point passed without the owner's OK

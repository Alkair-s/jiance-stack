---
name: writing-plans
description: Use when you have a spec or requirements for a multi-step task, before touching code
---

> Adapted from obra/superpowers `skills/writing-plans` at `2ce8aa1` by Jesse Vincent, MIT License. See NOTICE and UPSTREAM.md.

# Writing Plans

## Overview

Write implementation plans for an engineer who has not seen this codebase or this spec. Assume they write idiomatic code in the project's language once they know the exact interface and the exact test, and that they will make a reasonable choice wherever the plan leaves one open. What they cannot know is what you decided: which files, which names and signatures, which values from the spec, which tests prove each task, which new helpers the plan intends, and which tasks need the owner's OK. Document those. Give them the whole plan as bite-sized tasks. DRY. YAGNI. Test first. Frequent commits.

**Announce at start:** "I'm using the writing-plans skill to create the implementation plan."

**Context:** If working in an isolated worktree, it should have been created via the `jiance-stack:using-git-worktrees` skill at execution time.

**Save plans to:** where the project's own rules say plans go (CLAUDE.md, contracts, decision log); if they say nothing, `docs/plans/YYYY-MM-DD-<topic>.md`.
- (The owner's direct instruction about the location overrides both.)

## Scope Check

If the spec covers multiple independent subsystems, it should have been broken into sub-project specs during brainstorming. If it wasn't, suggest breaking this into separate plans - one per subsystem. Each plan should produce working, testable software on its own.

## File Structure

Before defining tasks, map out which files will be created or modified and what each one is responsible for. This is where decomposition decisions get locked in.

- Design units with clear boundaries and well-defined interfaces. Each file should have one clear responsibility.
- You reason best about code you can hold in context at once, and your edits are more reliable when files are focused. Prefer smaller, focused files over large ones that do too much.
- Files that change together should live together. Split by responsibility, not by technical layer.
- In existing codebases, follow established patterns. If the codebase uses large files, don't unilaterally restructure - but if a file you're modifying has grown unwieldy, including a split in the plan is reasonable.

This structure informs the task decomposition. Each task should produce self-contained changes that make sense independently.

## Task Right-Sizing

A task is the smallest unit that carries its own test cycle and is worth a
fresh reviewer's gate. When drawing task boundaries: fold setup,
configuration, scaffolding, and documentation steps into the task whose
deliverable needs them; split only where a reviewer could meaningfully
reject one task while approving its neighbor. Each task ends with an
independently testable deliverable.

## Step Granularity

**Each step is one action with a checkable result.** Test steps follow `jiance-stack:testing`: the failing run
comes before the code, and the passing run after it.
- "Write the failing test" - step
- "Run it to make sure it fails" - step (the command, and the failure that proves the behaviour is missing)
- "Implement the minimal code to make the test pass" - step
- "Run the tests and make sure they pass" - step
- "Commit" - step

When an automated test would be a bad test (see `jiance-stack:testing`: it tests mocks, mirrors the implementation,
depends on timing or global state, or needs expensive setup for a small change), the task uses a substitute
instead and says so in the plan: the change, the closest real check with its command or checklist item, the
written reason why an automated test would be bad here, and where that reason is recorded (the project's test
checklist or progress log). A substitute without a written reason does not count.
A task with no behaviour change (a refactor, rename or config change) has no "Write the failing test" step: its
check is the existing suite, run green and quoted (`jiance-stack:testing`).

## Plan Document Header

**Every plan MUST start with this header:**

```markdown
# [Feature Name] Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use jiance-stack:subagent-driven-development (recommended) or jiance-stack:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** [One sentence describing what this builds]

**Architecture:** [2-3 sentences about approach]

**Tech Stack:** [Key technologies/libraries]

**Spec:** [path to the spec/design doc this plan implements - the plan
argues from the spec, so the spec travels with it; executors read both]

## Global Constraints

[The spec's project-wide requirements - version floors, dependency limits,
naming and copy rules, platform requirements - one line each, with exact
values copied verbatim from the spec. Every task's requirements implicitly
include this section. End it with one line starting `- Checks:` that holds the project's check commands (tests,
lint, validation), each in backticks and separated by `;`. `../subagent-driven-development/scripts/review-package`
runs them at HEAD for every review.]

## Approval Points

[The tasks that hit one of the owner's approval points, one line each: the
task number and which point (public contract or invariant change, two or
more modules, new dependency, security finding from any review, missed performance
target, project structure setup, edit to the project's own docs or
principles, new helper the reviewer is unsure about). The full list is in
`jiance-stack:using-jiance`. "None" means you checked.]

## Review Focus

[The five input classes or failure modes the spec implies but no task's
tests exercise that are most likely to bite a person using this software
- one line each, naming the input or condition and the behavior a
reasonable person would expect, most likely first. The spec is a vision
document: it says what the software must do, not everything it will
meet, and its silence on an input is not permission for that input to
break the program. Write the list here, once, with the spec in front of
you. Then, for each line, add the test that pins it to the task that
owns the code, in that task's own step style.]

---
```

## Task Structure

````markdown
### Task N: [Component Name]

**Files:**
- Create: `exact/path/to/file.py`
- Modify: `exact/path/to/existing.py:123-145`
- Test: `tests/exact/path/to/test.py`

**Interfaces:**
- Consumes: [what this task uses from earlier tasks - exact signatures]
- Produces: [what later tasks rely on - exact function names, parameter
  and return types. A task's implementer sees only their own task; this
  block is how they learn the names and types neighboring tasks use.]

**New helpers:** [every new helper this task intends to add (utility
function, extension, wrapper, small class), each with its file and
signature, or `none`. Helpers listed here are exempt from
`jiance-stack:helper-gate`: the owner's approval of the plan covers them.
Any helper not listed goes through the gate when it is first needed.]

**Approval point:** [`none`, or which point this task hits and the exact
step to stop at: "Step 3 adds dependency X: stop and wait for the owner's
OK before it". Executors stop at it even when told to keep going.]

**Eval step reachability:** [only for a task with an eval step. If the skill under test cannot yet fire from the
eval prompt (no router row, no calling skill, no description match), write the step as "measured in Task <M>"
and list the case in Task <M>. Otherwise omit this line.]

- [ ] **Step 1: Write the failing test**

```python
def test_specific_behavior():
    result = function(input)
    assert result == expected
```

- [ ] **Step 2: Run test to verify it fails**

Run: `pytest tests/path/test.py::test_name -v`
Expected: FAIL with "function not defined"

- [ ] **Step 3: Implement `function(input: InputType) -> ResultType` in `exact/path/to/file.py`**

One line on the approach when the signature and the test leave a choice
(which library call, which data structure); a code block only for an
algorithm they do not determine.

- [ ] **Step 4: Run test to verify it passes**

Run: `pytest tests/path/test.py::test_name -v`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add tests/path/test.py src/path/file.py
git commit -m "feat: add specific feature"
```
````

## What a Step Contains

A step is done when the implementer can write exactly one reasonable thing
from it. That is the whole requirement: unambiguous, not complete. Each kind
of step carries what makes it unambiguous and nothing more:

- **A test step:** the test's name and its assertions, as code, with the
  spec's exact values in them.
- **A code step:** the exact signature (name, parameters, return type), the
  file it lives in, and the specific values the spec pins. The implementer
  writes the body. A body appears only for an algorithm the signature and
  tests do not determine, or for exact copy the spec fixes.
- **A verification step:** the command to run and the output that means it
  passed (before the code: the failure that shows the test is right).
- **A reference to another task:** that task's Interfaces block says what
  to use; the plan does not repeat that task's code.

A plan is the set of decisions the implementer cannot make alone. A plan
longer than the code it describes has written the code instead. Lines that
decide nothing ("TBD", "handle edge cases", "add appropriate validation",
"write tests for the above", a type or function no task defines) are the
opposite failure, and the self-review catches both.

## Self-Review

After writing the complete plan, look at the spec with fresh eyes and check the plan against it. This is a checklist you run yourself - not a subagent dispatch.

**1. Spec coverage:** Skim each section/requirement in the spec. Can you point to a task that implements it? List any gaps.

**2. Step scan:** Every step must let the implementer write exactly one reasonable thing, and no step may carry more than that: a line that decides nothing is a gap, a function body the signature and tests already determine is a transcript. Fix both.

**3. Type consistency:** Do the types, method signatures, and property names you used in later tasks match what you defined in earlier tasks? A function called `clearLayers()` in Task 3 but `clearFullLayers()` in Task 7 is a bug.

**4. Review Focus:** For each input class or failure mode the spec implies, is there a task whose tests exercise it? The five uncovered ones most likely to bite a person go in the Review Focus section, and each line there gets its test added to the owning task. An empty section means you checked and found none, not that you skipped the check.

**5. Proportion:** Compare the plan's length to the spec's. A plan several times longer than the spec it implements is a transcript of the program, not a plan. If code blocks are most of the document, replace bodies with signatures, test names and assertions, and check that each step is still unambiguous.

**6. Gates:** Every task has a "New helpers" line (a list or `none`). A helper the code steps imply but no list names is a gap: reuse what exists (search first), or list it. Every task whose steps add a dependency, change a public contract, touch two or more modules or edit the project's own docs carries an "Approval point" line, and the Approval Points section lists it. Every test step has a failing run before its code, or a substitute with its written reason; a task with no behaviour change needs only the existing suite green.

If you find issues, fix them inline. No need to re-review - just fix and move on. If you find a spec requirement with no task, add the task.

## Execution Handoff

After saving and self-reviewing the plan, link it for your human partner
to read. If they have already explicitly supplied an execution method, ask
them to review the plan and confirm it captures what they want; wait for that
review before implementation, then use the preserved method. Otherwise, ask
them to review the plan and choose an execution method before implementation.
Name the tasks that stop for their OK (the Approval Points section) in the same message.

**When no execution method has already been supplied:**

**"Plan complete and saved to `<plan path>`. Please review the plan. Which execution approach would you prefer?**

- **Subagent-driven** - A fresh subagent implements each task and a fresh reviewer checks it before the next one starts, then a whole-branch review at the end. Most thorough; costs a fresh context per task and per review.
- **Native** - I implement every task myself in this session, the way this harness runs work, then one fresh reviewer on the most capable model checks the whole branch. Cheapest and fastest; no independent review until the end. Runs well with a mid-tier session model, since the plan carries the design.

**For this plan I recommend <one of the two>, because <one sentence from the plan: how much the tasks depend on each other's interfaces, how many there are, what a shipped mistake would cost>. Does the plan capture what you want, and which approach should we use?"**

**When an execution method has already been supplied:**

**"Plan complete and saved to `<plan path>`. Please review the plan. Does it capture what you want?"**

**If Subagent-driven chosen:**
- **REQUIRED SUB-SKILL:** Use jiance-stack:subagent-driven-development

**If Native chosen:**
- **REQUIRED SUB-SKILL:** Use jiance-stack:executing-plans

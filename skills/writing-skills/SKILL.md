---
name: writing-skills
description: Use when creating new skills, editing existing skills, or verifying skills work before deployment
---

> Adapted from obra/superpowers `skills/writing-skills` at `2ce8aa1` by Jesse Vincent, MIT License. See NOTICE and UPSTREAM.md.

# Writing Skills

## Overview

**Writing skills IS Test-Driven Development applied to process documentation.**

**Personal skills live in `~/.claude/skills/`, a project's skills in `.claude/skills/`, a plugin's in its
`skills/`.** Use the place the owner or the project's own rules name.

You write the test first (a pressure scenario run with a subagent, or an eval case), watch it fail (baseline
behavior), write the skill (documentation), watch the test pass (the agent complies), and refactor (close loopholes).

**Core principle:** If you didn't watch an agent fail without the skill, you don't know if the skill teaches the right thing.

**Invoking this skill is asking for subagents.** Claude Code's own prompt discourages spawning subagents unless the
user asks. Writing or editing a skill with this skill is that request: when you test by pressure scenario, the runs are Agent subagents
(route 1 of the test step below). Do not run them inline and do not ask first.

**REQUIRED BACKGROUND:** You MUST understand `jiance-stack:testing` before using this skill. It defines the
fundamental cycle (the test fails first for the right reason, then the smallest change makes it pass). This skill
adapts it to documentation.

**Official guidance:** For Anthropic's skill authoring documentation, see the Claude Code skills docs
https://code.claude.com/docs/en/skills, and the skill authoring best practices at
https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices. This skill adds
patterns that complement the test-first approach.

Paths in this skill (`references/`) are relative to its base directory. The plugin's `config/models.md` is at
`../../config/models.md`.

## What is a Skill?

A **skill** is a reference guide for proven techniques, patterns, or tools. Skills help future agents find and apply effective approaches.

**Skills are:** Reusable techniques, patterns, tools, reference guides

**Skills are NOT:** Narratives about how you solved a problem once

## TDD Mapping for Skills

| TDD Concept | Skill Creation |
|-------------|----------------|
| **Test case** | Pressure scenario with subagent, or an eval case |
| **Production code** | Skill document (SKILL.md) |
| **Test fails (RED)** | Agent violates rule without skill (baseline) |
| **Test passes (GREEN)** | Agent complies with skill present |
| **Refactor** | Close loopholes while maintaining compliance |
| **Write test first** | Run baseline scenario BEFORE writing skill |
| **Watch it fail** | Document exact rationalizations agent uses |
| **Minimal code** | Write skill addressing those specific violations |
| **Watch it pass** | Verify agent now complies |
| **Refactor cycle** | Find new rationalizations, plug, re-verify |

The entire skill creation process follows RED-GREEN-REFACTOR.

## When to Create a Skill

**Create when:**
- Technique wasn't intuitively obvious to you
- You'd reference this again across projects
- Pattern applies broadly (not project-specific)
- Others would benefit

**Don't create for:**
- One-off solutions
- Standard practices well-documented elsewhere
- Project-specific conventions (put in your instructions file)
- Mechanical constraints (if it's enforceable with regex/validation, automate it - save documentation for judgment calls)

## Skill Types

### Technique
Concrete method with steps to follow (condition-based-waiting, root-cause-tracing)

### Pattern
Way of thinking about problems (flatten-with-flags, test-invariants)

### Reference
API docs, syntax guides, tool documentation (office docs)

## Directory Structure

```
skills/
  skill-name/
    SKILL.md              # Main reference (required)
    supporting-file.*     # Only if needed
```

**Flat namespace** - all skills in one searchable namespace

**Separate files for:**
1. **Heavy reference** (100+ lines) - API docs, comprehensive syntax
2. **Reusable tools** - Scripts, utilities, templates

**Keep inline:**
- Principles and concepts
- Code patterns (< 50 lines)
- Everything else

Keep a SKILL.md to about 300 lines; move detail into `references/` and link it from the line that needs it.

## Writing SKILL.md

A skill's `description` says only when to use it: triggering conditions and
symptoms, starting with "Use when...". It never summarizes the skill's
workflow, because an agent that reads a workflow summary follows it instead
of reading the skill.

When you write or change a skill's frontmatter, name or description, or
need to cut its size, read [references/discovery.md](references/discovery.md):
the SKILL.md template, description and keyword guidance, naming, token
budgets, and cross-referencing other skills.

## Flowcharts

When you add or change a flowchart in a skill, read
[references/flowcharts.md](references/flowcharts.md) first: when a flowchart
earns its place and the graphviz conventions.

## Code Examples

**One excellent example beats many mediocre ones**

Choose the most relevant language, and keep examples language-agnostic or in Python, Go or PowerShell:
- Testing techniques and data processing: Python
- System debugging and services: Go, or shell for one-liners
- Windows tooling: PowerShell

**Good example:**
- Complete and runnable
- Well-commented explaining WHY
- From real scenario
- Shows pattern clearly
- Ready to adapt (not generic template)

**Don't:**
- Implement in 5+ languages
- Create fill-in-the-blank templates
- Write contrived examples

You're good at porting - one great example is enough.

## File Organization

A self-contained skill is one SKILL.md. Add a reusable script only when the tool is code, not narrative. Move heavy
reference (hundreds of lines) into a separate file. Examples and the script-invocation rule are in
[references/discovery.md](references/discovery.md).

A script or helper that a skill bundles is a new helper: if the approved plan or the owner's request does not name
it, run `jiance-stack:helper-gate` before you write it.

## The Iron Law (Same as TDD)

```
NO SKILL WITHOUT A FAILING TEST FIRST
```

This applies to NEW skills AND EDITS to existing skills.

Write skill before testing? Delete it. Start over.
Edit skill without testing? Same violation.

**No exceptions:**
- Not for "simple additions"
- Not for "just adding a section"
- Not for "documentation updates"
- Don't keep untested changes as "reference"
- Don't "adapt" while running tests
- Delete means delete

**REQUIRED BACKGROUND:** `jiance-stack:testing` explains why this matters. Same principles apply to documentation.

## The Test Step: Two Routes

Pick one before you write the skill, and say which in your report.

| Route | Use it when | How |
|---|---|---|
| **Subagent pressure test** | A one-off or first draft; you want to read what the agent says and why | Run the scenario with a fresh Agent subagent without the skill, then with it: [references/testing-skills-with-subagents.md](references/testing-skills-with-subagents.md) |
| **`claude plugin eval` case** | The skill will be kept and re-measured; a tool call or file change can prove the behavior | Write the case, run it before the skill exists, then after: [references/plugin-eval.md](references/plugin-eval.md) |

Either way the test is written, and watched failing, before the skill. If no tool can run it (no shell, no
subagent tool), write the scenario or case down first, say that it could not be run, and give the command for the
owner. Never claim a skill passes without the quoted output of a real run.

What each skill type needs from its test (rules, techniques, patterns, references) is in
[references/testing-skill-types.md](references/testing-skill-types.md), with the excuses for skipping tests and why
they fail.

**Final report.** End with the route you took and where its scenario or case lives, whether it ran (quoted
output, or "not run" with the command), and the new skill's `description:` line quoted verbatim so the owner can
check it starts with "Use when" and names only the trigger.

## Match the Form to the Failure

Classify the baseline failure before you write guidance: a skipped rule needs a prohibition with a rationalization
table; wrong output shape needs a positive recipe; a missing element needs a required slot in the template; a
conditional behavior needs a condition on something observable. The wrong form measurably backfires. Details, the
nuance-clause rule and micro-tests of wording are in [references/wording-and-form.md](references/wording-and-form.md).

## Bulletproofing Against Rationalization

When the baseline failure is a discipline failure, read
[references/bulletproofing.md](references/bulletproofing.md) before you write
the guidance: closing loopholes, the spirit-vs-letter line, the
rationalization table, and the red-flags list.

## RED-GREEN-REFACTOR for Skills

### RED: Write Failing Test (Baseline)

Run the pressure scenario or the eval case WITHOUT the skill. Document exact behavior:
- What choices did they make?
- What rationalizations did they use (verbatim)?
- Which pressures triggered violations?

This is "watch the test fail" - you must see what agents naturally do before writing the skill.

### GREEN: Write Minimal Skill

Write skill that addresses those specific rationalizations. Don't add extra content for hypothetical cases.

Run same scenarios WITH skill. Agent should now comply.

### REFACTOR: Close Loopholes

Agent found new rationalization? Add explicit counter. Re-test until bulletproof
([references/closing-loopholes.md](references/closing-loopholes.md)).

Do not change a skill only to make its own case pass: if a run shows the skill is wrong, fix the skill for the
reason, and say why. If it shows the case or a grader is wrong, fix that first and run again.

## Anti-Patterns, Checklist and Deployment

Before you call a skill done, work through [references/checklist.md](references/checklist.md): the anti-patterns,
the stop-after-each-skill rule and the full creation checklist. Create a todo for each item. Pushing, tagging or
publishing a skill, or contributing it back by PR, is an approval point: wait for the owner's OK. If it adapts
someone else's skill, keep that author's license and credit as their license requires.

## Discovery Workflow

How future agents find your skill:

1. **Encounters problem** ("tests are flaky")
2. **Searches skills** (greps descriptions, browses categories)
3. **Finds SKILL** (description matches)
4. **Scans overview** (is this relevant?)
5. **Reads patterns** (quick reference table)
6. **Loads example** (only when implementing)

**Optimize for this flow** - put searchable terms early and often.

## Reference Files

- [references/discovery.md](references/discovery.md): template, description, naming, token budgets, file organization
- [references/checklist.md](references/checklist.md): anti-patterns, stop rule, creation checklist
- [references/flowcharts.md](references/flowcharts.md), [references/graphviz-conventions.dot](references/graphviz-conventions.dot)
- [references/testing-skills-with-subagents.md](references/testing-skills-with-subagents.md) and
  [references/closing-loopholes.md](references/closing-loopholes.md): the pressure-test method
- [references/plugin-eval.md](references/plugin-eval.md): the eval-case route
- [references/testing-skill-types.md](references/testing-skill-types.md), [references/wording-and-form.md](references/wording-and-form.md)
- [references/bulletproofing.md](references/bulletproofing.md), [references/persuasion-principles.md](references/persuasion-principles.md)
- [references/CLAUDE_MD_TESTING.md](references/CLAUDE_MD_TESTING.md): a worked test campaign for instruction-file variants

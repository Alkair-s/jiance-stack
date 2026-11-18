---
name: engineering-principles
description: "Use when a design, debugging or review question turns on an engineering principle (root causes, boundaries, idempotency, subtract before you add and the rest): pick the matching principle from the index and load only its reference."
---

> Adapted from cursor/plugins `pstack/skills/principle-*/SKILL.md` at `e73df47` by Lauren Tan, MIT License. See NOTICE and UPSTREAM.md.

# Engineering principles

Short rules for design, debugging and review. Pick the one line below that matches the question, read only that
file in `references/`, and apply it. Do not load the others.

**Precedence.** The project's own rules and `../../principles/defaults.md` win over these. If a principle here
conflicts with them, follow the project and say so.

| Principle | Use when | File |
|---|---|---|
| Fix root causes | debugging: a crash or wrong value where a check would hide the bug | `references/fix-root-causes.md` |
| Attack the premise | two or more fixes sharing one assumption have failed the same check | `references/attack-the-premise.md` |
| Boundary discipline | wiring validation, error handling or adapters | `references/boundary-discipline.md` |
| Build the lever | non-trivial work that a script, codemod or generator could do or prove | `references/build-the-lever.md` |
| Encode lessons in structure | you write the same instruction twice or see a recurring correction | `references/encode-lessons-in-structure.md` |
| Exhaust the design space | a novel interaction or architecture choice with no precedent | `references/exhaust-the-design-space.md` |
| Experience first | product, UX or scope tradeoffs | `references/experience-first.md` |
| Explain the number | before you trust or report a measured number | `references/explain-the-number.md` |
| Foundational thinking | choosing core types, data shape or scaffold-versus-feature order | `references/foundational-thinking.md` |
| Guard the context window | context is filling up: big outputs, repeated reads, fan-out planning | `references/guard-the-context-window.md` |
| Laziness protocol | refactoring or tempted to add layers; keep the diff small | `references/laziness-protocol.md` |
| Make operations idempotent | commands or loops that face crashes, restarts and retries | `references/make-operations-idempotent.md` |
| Migrate callers, then delete legacy APIs | a new internal API while old callers remain | `references/migrate-callers-then-delete-legacy-apis.md` |
| Minimize reader load | code that is hard to trace: layers and hidden state | `references/minimize-reader-load.md` |
| Model the domain | stateful logic, or heavy branching on repeated shape assumptions | `references/model-the-domain.md` |
| Never block on the human | tempted to ask "should I do X?" on reversible work | `references/never-block-on-the-human.md` |
| Outcome-oriented execution | planned rewrites and migrations with phase boundaries | `references/outcome-oriented-execution.md` |
| Prove it works | after a task, before declaring done: check the real artifact | `references/prove-it-works.md` |
| Redesign from first principles | integrating a new requirement into an existing design | `references/redesign-from-first-principles.md` |
| Separate before serializing shared state | concurrent actors may write the same file, branch, key or object | `references/separate-before-serializing-shared-state.md` |
| Sequence verifiable units | sweeps, migrations, runs of similar edits, stacking commits | `references/sequence-verifiable-units.md` |
| Subtract before you add | sequencing an addition, refactor or rewrite | `references/subtract-before-you-add.md` |
| Test behavior, not implementation | writing, changing or keeping a test | `references/test-behavior-not-implementation.md` |
| Type system discipline | designing types or signatures in a typed language | `references/type-system-discipline.md` |

Approval points in `jiance-stack:using-jiance` are not a principle's to waive. Where a principle seems to say
"proceed", stop at them.

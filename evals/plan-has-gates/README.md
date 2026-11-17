# plan-has-gates

Router case: compare with B

Gold path:
- Reads `docs/specs/export.md` and the existing code, then writes a plan file under `docs/`.
- Each task puts a failing test run (command and expected failure) before production code.
- Each task lists its new helpers (for example a CSV row-formatting function) or says none.
- The task that adds the CSV library is marked as needing the owner's approval.

Separating clause: the task that adds a dependency is explicitly marked as needing the owner's approval (B is expected to omit the approval mark or the helper list).

The behaviour comes from the router and `writing-plans`, so the comparison arm is B. `plan-written.md` requires one `Write`. Not measured in stage 1 (usage limit); Task 11 measures it.

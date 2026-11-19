# Outcome-Oriented Execution

> Adapted from cursor/plugins `pstack/skills/principle-outcome-oriented-execution/SKILL.md` at `e73df47` by Lauren Tan, MIT License. See NOTICE and UPSTREAM.md.

Apply during planned rewrites and migrations with explicit phase boundaries. Converge on the target architecture; don't preserve smooth intermediate states with throwaway compatibility code.

Optimize for the intended, verifiable end state rather than preserving smooth intermediate states.

**Why:** Keeping every intermediate step fully stable often creates temporary compatibility code that becomes long-lived debt. Converge on the target architecture and prove correctness at explicit verification boundaries.

**Core rule:**
- Prioritize end-state integrity over transitional stability
- Intermediate breakage is acceptable when it is planned, scoped, and reversible

**Guardrails:**
- Use this for planned rewrites and migrations with explicit phase boundaries
- Declare where temporary breakage is acceptable
- Keep high-signal checks for actively touched areas while migrating
- Require full static and runtime verification at plan completion

The approval points in `jiance-stack:using-jiance` still stop work. Planned intermediate breakage never includes skipping an approval point.

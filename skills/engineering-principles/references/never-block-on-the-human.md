# Never Block on the Human

> Adapted from cursor/plugins `pstack/skills/principle-never-block-on-the-human/SKILL.md` at `e73df47` by Lauren Tan, MIT License. See NOTICE and UPSTREAM.md.

Apply when tempted to ask 'should I do X?' on reversible work.

The human supervises asynchronously. Agents must stay unblocked. Make reasonable decisions, proceed, and let the human course-correct after the fact. Since code changes are reversible and reviewable, a wrong decision usually costs less than blocking.

- Proceed, then present. Do the work, show the result. Don't ask "should I do X?" Do X, explain why.
- Make the system self-healing. When you notice a problem, log it and fix it in the next round.
- Irreversible actions (force-push, delete production data, send external messages) still require confirmation.
- Reversible actions (write code, edit notes, split tasks) should proceed without blocking.
- Product direction comes from the human. Execution should not block.

The approval points in `jiance-stack:using-jiance` still stop work: where the router's list, the plan or the project's rules require approval (for example new dependencies, changes to a project's rules or principles, publishing; the full list is in the router), stop and wait. This principle never overrides them.

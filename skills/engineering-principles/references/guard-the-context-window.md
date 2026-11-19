# Guard the Context Window

> Adapted from cursor/plugins `pstack/skills/principle-guard-the-context-window/SKILL.md` at `e73df47` by Lauren Tan, MIT License. See NOTICE and UPSTREAM.md.

Apply when context is filling up: large outputs, long files, repeated reads, fan-out planning. Route bulk to subagents; keep summaries in the main thread, not raw payloads.

**Why:** Context overflow degrades reasoning quality, creates compression artifacts, and halts progress.

**Pattern:**
- **Size phases and cap scope.** Limit files per phase, set turn budgets, account for mechanism costs.

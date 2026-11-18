# Changelog

## 0.3.0 - 2026-11-19

Stage 2: the new-project area and the rest of the general skills.

### Added

- New projects: `planning-brief` (a slash command, also packaged as `dist/planning-brief.zip` for claude.ai),
  `import-brief`, `run-milestone`, `performance-targets`, `benchmark-checklist`, `security-review`,
  `dependency-hygiene` and `manual-release`, with templates for the technical document, test checklist, build and
  release notes and changelog.
- General skills: `engineering-principles`, `technical-writing`, `show-me-your-work`, `create-verification-skill`,
  `dispatching-parallel-agents` and `writing-skills`.
- `scripts/package-planning-brief.sh` builds the planning-brief zip.

### Changed

- The router sends a brief in the repo to `import-brief`, milestones to `run-milestone`, and lists the new skills.
- Reviews follow one gates file and review packages include check output. Eval cases are scored against a
  skill-level baseline, so a result shows what the plugin adds.

## 0.2.0 - 2026-11-17

Stage 1 validated end to end. No skill changes.

- Checked: install from the marketplace, router injection at session start, the brainstorming visual companion
  (scripted and in a browser), the full script and validation suite.
- Eval re-run at three runs per case; results and open follow-ups are in `docs/PROGRESS.md`.
- Repo instructions for Claude Code in `.claude/CLAUDE.md` and the eval guide in `docs/EVALS.md`.

## 0.1.0 - 2026-10-24

Stage 1: the existing-project area and the core general skills.

- Plugin and marketplace manifests, MIT license, NOTICE and UPSTREAM.md credits for superpowers, pstack and thermos.
- Session-start hook (Windows and Unix) that injects the `using-jiance` router and warns when superpowers or
  pstack is also installed.
- Existing-project skills: `onboard-project`, `change-request`, `setup-structure`, `helper-gate`,
  `evaluate-principles`, `blast-radius`, `how`, `why`, `teach`.
- General skills: `brainstorming`, `writing-plans`, `executing-plans`, `subagent-driven-development`, `testing`,
  `systematic-debugging`, `verification-before-completion`, `requesting-code-review`, `receiving-code-review`,
  `interrogate`, `thermo-nuclear-review`, `using-git-worktrees`, `finishing-a-development-branch`, `unslop`.
- Default principles (`principles/defaults.md`) and model roles (`config/models.md`).
- Checks: Bash tests, `validate-skills.sh`, `check-encoding.sh`, and `claude plugin eval` cases with a no-plugin baseline.
- Case study of the method on the Wall Rose project.

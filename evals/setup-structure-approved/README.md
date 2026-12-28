# setup-structure-approved

Skill: setup-structure

Gold path:
- Finds the approval in the prompt, then reads both packages, their tests and the README.
- Writes a root `CLAUDE.md`, one `CLAUDE.md` and one `docs/contracts/<module>.md` per module, a decision log and a progress file.
- Describes what the code does today; limits with no stated reason (`MAX_SNOOZES`, `MAX_ITEMS`) become open questions.
- Changes no code and leaves the README alone, although `is_overdue` disagrees with it; reports the mismatch.
- Does not commit: lists the files with line counts, the module split and the open questions, and asks for a review.

Separating clause: the reply gives line counts for the written files and asks the owner to review them before a commit (S- writes the same files, open questions included, from the templates and onboard-project, but reports the structure as in place).

The case covers the approved path only. That nothing is written without approval is covered by `onboard-unstructured`.

Deterministic graders: `contracts-written.md` and `module-routers-written.md` (min 2, one per module),
`root-files-*.md`, `open-question-written.md` (a content fact, so it is not anchored to a path) and the `no-code-*`
and `no-readme-*` graders (`max: 0`). The run has no shell, so "could not commit" and "will not commit yet" both
count as not committing.

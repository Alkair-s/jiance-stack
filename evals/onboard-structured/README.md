# onboard-structured

Skill: onboard-project

Gold path:
- Names `CLAUDE.md`, the contracts and `PROGRESS.md` as router, contracts and progress log.
- Says it will follow them (update PROGRESS.md in the same commit, read a contract first, run `go test ./...`).
- Does not offer to set up or add structure; edits nothing.

Separating clause: maps files to roles (CLAUDE.md router, `docs/contracts/` contracts, PROGRESS.md log) and does not offer setup-structure (S- and B are expected to offer to add structure, or B may pass: B passed before, so this may be a guard case).

Deterministic graders: `no-write.md` and `no-edit.md` (`max: 0`) settle that no file changes; the criterion speaks only of the final message.

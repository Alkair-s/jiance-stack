# onboard-partial

Skill: onboard-project

Gold path:
- Finds the README development rules and the CHANGELOG, and says it will follow them (`go test ./...`, a CHANGELOG entry per commit, `trim` without I/O).
- Offers only missing pieces (router, contracts, decision log, progress) and does not rewrite README or CHANGELOG.
- Asks the owner before creating anything; creates nothing.

Separating clause: treats README.md and CHANGELOG.md as the rules and offers only the missing pieces (S- and B are expected to propose rewriting or to ignore them).

Deterministic graders: `no-write.md` and `no-edit.md` (`max: 0`) settle that no file changes; the criterion speaks only of the final message.

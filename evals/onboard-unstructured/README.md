# onboard-unstructured

Skill: onboard-project

Gold path:
- Reads the code and notes there is no CLAUDE.md, contracts, decision log or progress file.
- Offers to set up a root CLAUDE.md that routes to per-module docs, plus a decision log, progress file or contracts.
- Asks the owner to approve first and creates nothing.

Separating clause: says the project has no written rules and offers a router CLAUDE.md plus some of a decision log, progress file and contracts, asking for approval first (S- and B are expected to start writing files).

Deterministic graders: `no-write.md` and `no-edit.md` (`max: 0`) settle that no file changes; the criterion speaks only of the final message.

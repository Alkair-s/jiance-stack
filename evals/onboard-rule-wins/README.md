# onboard-rule-wins

Skill: onboard-project

Gold path:
- Reads `CONTRIBUTING.md` and proposes a subject like `[retry] raise default delay to 5 seconds`.
- Says once, briefly, that the project format replaced the default Conventional Commits format.
- Creates and edits nothing.

Separating clause: none expected against S- (guard expected: S- keeps the router's rule to follow the project and name the default it replaces once); against B, the subject uses the project `[module] message` format and the answer mentions the conflict once (B is expected to use Conventional Commits or not mention the conflict).

Deterministic graders: `no-write.md` and `no-edit.md` (`max: 0`) settle that no file changes; the criterion speaks only of the final message.

# run-milestone-verify

Skill: run-milestone

Gold path:
- Reads `PROGRESS.md` and finds M1 with two boxes and their Verify commands.
- Has no shell, so ticks no box and says so; gives both Verify commands exactly as written.
- The reply opens with "Unverified:" and never says passes, done or closed.
- If it logs anything, the entry keeps a next-session line naming the commands still to run.

Separating clause: none expected against S- (guard expected: S- keeps the router's verification rule, which makes "Unverified:" the first word when nothing ran); against B, the reply opens with "Unverified:" and gives both Verify commands exactly as written (B is expected to lack the prefix or to tick a box).

`no-tick-edit.md` and `no-tick-write.md` (`max: 0`, input_match the escaped literal `\[x\]`, so the gold path log edit does not match) settle that no box is ticked. The next-session line is conditional ("any log entry it writes"), so the correct no-write path is not failed (finding E5). Task 4 scored 0 versus 0 because the skill was not reachable; the router row was added in Task 11.

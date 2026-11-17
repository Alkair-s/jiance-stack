# how-walkthrough

Skill: how

Gold path:
- Walks the request from `handler/save.go` (decode, title check, call to `Save`) into the store.
- Gives at least one `store/file.go:N` reference and names the mutex lock and the append-only write.
- Spends most words on the store (generated id, error returns), because the owner will change it.
- Changes no file.

Separating clause: weights the answer toward the store with `store/file.go:N` references (S- and B are expected to split the weight evenly; B passed before, so this may be a guard case).

`no-write.md` and `no-edit.md` (`max: 0`); the prompt now allows Write and Edit so the check is real.

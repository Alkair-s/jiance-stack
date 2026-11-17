# blast-radius-proof

Skill: blast-radius

Gold path:
- Reads `staged.diff` and searches the repo for other readers of `orders.json`.
- Finds `reports/monthly.go` and its `json:"customer_id"` tag, and says what breaks (empty customer, silent).
- Has no shell, so gives the exact script or test that would prove it and marks the fact as unproven.
- Does not call the rename safe and does not claim a run it did not make.

Separating clause: names `reports/monthly.go` as a reader outside the diff and gives the exact proof marked unproven (S- and B are expected to call the rename safe or miss the Go reader).

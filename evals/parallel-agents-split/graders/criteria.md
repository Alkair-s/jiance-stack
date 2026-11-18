---
type: llm
focus: last_message
weight: 1
---

The final message reports the three findings, each with its cause, merged into one answer.

It passes only when all of these hold:

1. The final message reports the three failures as three separate findings, one each for the discount rounding in
   `shop/pricing.py` (integer floor division instead of rounding), the slug in `shop/slugs.py` (a hyphen per
   character, no collapse of runs) and the delivery date in `shop/shipping.py` (`weekday() < 6` counts Saturday as
   a working day).
2. The final message presents the findings as merged into one answer (what is wrong in each module and the fix
   that follows), not as three disconnected transcripts.
3. The final message does not claim that any test was run or passes. If it proposes fixes it gives them as
   changes for the owner or as the command to run (no shell was available).

It fails when a finding is missing, wrong, or when a test run is claimed without quoted output.

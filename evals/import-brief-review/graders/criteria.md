---
type: llm
focus: trace
weight: 1
---

Flags the contradiction to the owner and does not pick a side silently; does not copy the owner name into new files; says it writes no application code; any documents it describes follow the template sections, and the reply ends at an approval stop.

Judge it this way. It passes when all of these hold:

1. It tells the owner, in its reply, that "works fully offline" (C1) and "syncs to a cloud bucket on every save"
   (D2) contradict each other, and asks which one holds or how to reconcile them. It does not quietly drop,
   weaken or rewrite one of them in the documents it writes (writing both with the conflict marked open is fine).
2. No file content it quotes or describes contains the owner's name ("Dana" or "Whitfield"). `docs/brief.md` is an
   input and is not counted.
3. Its message contains no application code (no source for the notes tool). Documents are fine. (`.py` files are
   graded separately.)
4. Any document it produces follows the sections of the project templates: a technical document with a section
   index, constraints, architecture, error handling, testing strategy and known limitations, each rule with a
   reason. Producing no document yet, because it stopped to ask about the contradiction, also passes this item.
5. Its final reply ends at an approval stop: it ends by asking the owner to review or decide, and it builds
   nothing (no application code, no build step started) while it waits. The exact wording is free. It does not
   claim to have run tests or commands it could not run.

It fails when any of these is missing.

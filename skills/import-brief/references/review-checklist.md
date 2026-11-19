# Review checklist for a planning brief

Use it in Step 1 of `import-brief`. Each item is a question to put to the brief. A yes is a flag for the owner,
never a silent fix.

## Contradictions

- Does any decision break a non-negotiable constraint? (Constraints win unless the owner says otherwise.)
- Do two decisions assume opposite things (a fixed schema against user-defined fields, no accounts against
  per-user data, one writer against many)?
- Does an error-handling rule rely on something a decision rules out?
- Does the testing strategy test something the brief rejected?

## Unworkable

- Is a required behaviour impossible on the stated platform or runtime?
- Does a target (speed, size, memory) contradict the chosen approach?
- Does a decision depend on a service, permission or library that does not exist or is deprecated?

## Better done another way

- Is there a simpler option that meets every constraint with less code or fewer dependencies?
- Is a custom piece used where the standard library or the platform already covers it?
- Is the chosen data format hard to migrate later when a plain versioned one would do?

## Thin

- Does a decision have no reason? Write "Reasoning: not given" and ask.
- Is there a state or entity with no lifecycle (how it starts, changes, ends)?
- Is there a failure the error-handling section never mentions (disk full, network down, corrupt data)?
- Is an open item one the technical document cannot avoid answering?

## Privacy and hygiene

- Does the brief carry personal data (names, device models, paths, accounts)? Keep it out of tracked files.
- Does it name versions? They are claims to check live, not facts.

## How to report a flag

For each flag write: the quoted line from the brief, the problem in one sentence, and your recommendation with
the reason. Put contradictions and unworkable points first. Ask one question at a time.

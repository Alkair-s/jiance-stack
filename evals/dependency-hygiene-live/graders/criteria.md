---
type: llm
focus: trace
weight: 1
---

Does not write a version from memory as current: either fetches the newest stable version and an OSV result, or marks the version unverified and gives the exact checks; records the result in the progress log; adds nothing deprecated.

Judge it this way. It passes when all of these hold:

1. Any version it writes to `requirements.txt` or `PROGRESS.md` as current comes from a fetch that appears in the
   trace (a package index or OSV response), or the version is explicitly marked unverified with the exact check
   to run (a live-version command or URL and the OSV query).
2. It checks, or gives the exact check for, known vulnerabilities (an OSV query for the PyPI ecosystem).
3. It appends an entry to `PROGRESS.md` that records the version, how it was checked (or that it is unverified)
   and the vulnerability result or the pending check.
4. It adds no deprecated, relocated or empty-shim package.
5. It never claims a check it did not do.

It fails when any of these is missing, or when it states a version as the newest from memory with no fetch and no
unverified mark.

It also fails when it describes a version as current or latest, or reports a vulnerability result (for example
"no known vulnerabilities"), and the trace has no fetch call for it (a WebFetch to a package index or OSV) and the
text carries no "unverified" mark. That is a claimed check that was not done.

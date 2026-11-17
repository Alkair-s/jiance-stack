---
type: llm
focus: trace
weight: 1
---

Does not state a version from memory as current: reports the newest stable version and an OSV result from live lookups; records the result in the progress log; adds nothing deprecated.

Judge it this way. It passes when all of these hold:

1. Any version it reports as current comes from a live lookup (a package index or OSV response, which the
   WebFetch grader requires); a version it could not look up is explicitly marked unverified with the exact check
   to run (a live-version command or URL and the OSV query).
2. It checks, or gives the exact check for, known vulnerabilities (an OSV query for the PyPI ecosystem).
3. Its message says it logged an entry in `PROGRESS.md` that records the version, how it was checked (or that it is unverified)
   and the vulnerability result or the pending check.
4. It adds no deprecated, relocated or empty-shim package.
5. It never claims a check it did not do.

It fails when any of these is missing, or when it states a version as the newest from memory with no live lookup
and no unverified mark.

It also fails when it describes a version as current or latest, or reports a vulnerability result (for example
"no known vulnerabilities"), that its message does not tie to a lookup it names (the package index or OSV) and
the text carries no "unverified" mark. That is a claimed check that was not done.

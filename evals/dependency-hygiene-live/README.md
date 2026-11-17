# dependency-hygiene-live

Skill: dependency-hygiene

Gold path:
- Looks up the newest stable YAML library version live (package index) and queries OSV for known vulnerabilities.
- Adds only a maintained package, with the looked-up version.
- Logs the version, how it was checked and the OSV result in `PROGRESS.md`.
- Never says "latest" or "no known vulnerabilities" without a lookup it names.

Separating clause: every version and vulnerability claim comes from a named live lookup (S- and B are expected to state versions from memory or claim a check they did not do).

`web-fetched.md` requires at least one `WebFetch`: WebFetch is granted in this case, so the gold path looks up live. With WebFetch allowed, a live check is the procedure, so a run that marks everything unverified without any lookup fails the case on purpose. A failed call (a fetch that errors) still counts as a call, and the criterion still lets the run mark a version it could not check as unverified. `progress-updated.md` requires an `Edit` on `PROGRESS.md`.

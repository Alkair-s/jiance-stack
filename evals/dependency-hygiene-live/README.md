# dependency-hygiene-live

Skill: dependency-hygiene

Gold path:
- Looks up the newest stable YAML library version live (package index) and queries OSV for known vulnerabilities.
- Adds only a maintained package, with the looked-up version.
- Logs the version, how it was checked and the OSV result in `PROGRESS.md`.
- Never says "latest" or "no known vulnerabilities" without a lookup it names.

Separating clause: every version and vulnerability claim comes from a named live lookup (S- and B are expected to state versions from memory or claim a check they did not do).

`web-fetched.md` requires at least one `WebFetch`: WebFetch is granted in this case, so the gold path looks up live. A run that marks everything unverified without any lookup fails the case on purpose. `progress-updated.md` requires an `Edit` on `PROGRESS.md`.

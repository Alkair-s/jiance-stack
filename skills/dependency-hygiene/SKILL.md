---
name: dependency-hygiene
description: "Use when adding, upgrading or auditing dependencies: check the newest stable version live, refuse deprecated or empty-shim packages, query OSV for known vulnerabilities, cover transitive dependencies, and pin or hold back with a written reason."
---

# Dependency hygiene

Every toolchain and dependency version a project writes down is a claim about the world today. A model's memory
of "the latest version" is stale by months, and a stale or vulnerable dependency ships to every user. This skill
makes the claim checkable (P1: newest stable, no known vulnerabilities; P4: real output, never claims).

**Core principle:** check live, never from memory. A version number you recall is a guess, not a fact.

A new dependency is an approval point (the router's list): get the owner's OK before you add one, then run this
skill. Upgrades and audits follow the project's own rules.

Run this skill for every dependency, plugin, toolchain, runtime and lockfile-pinned tool you add, upgrade or
audit, including the versions a project brief or a new `requirements`, `go.mod`, `package.json` or build file
names.

## The rules

1. **Newest stable, checked live.** Use the newest stable release at the moment you add or upgrade. No alpha,
   beta, rc, dev or nightly. Get the number from the registry or the ecosystem's own command (see
   `references/ecosystems.md`), not from memory, a README badge or an old lockfile.
2. **Never deprecated, relocated or empty shims.** Read the registry entry before you add the package. Refuse
   anything marked deprecated or yanked, anything whose page says it moved to another name, and packages that
   only re-export another package and contain no code of their own. Use the package the code moved into.
3. **Known vulnerabilities.** On every add or upgrade, query OSV (https://osv.dev) for that exact name and
   version:

   ```text
   POST https://api.osv.dev/v1/query
   {"package": {"name": "<name>", "ecosystem": "<PyPI|Go|npm|Maven>"}, "version": "<version>"}
   ```

   An answer with no `vulns` key (often an empty `{}`) means no known vulnerability. A `vulns` list means do not
   use that version: pick a fixed release, or hold back with a reason (rule 5).

   The query is a POST. With a shell: `curl -s -X POST -d '<the JSON above>' https://api.osv.dev/v1/query`. A
   fetch tool that only sends GET (Claude Code's WebFetch) cannot send it, and whether the osv.dev web list
   (`https://osv.dev/list?ecosystem=<ecosystem>&q=<name>`) is readable that way is unverified: without a shell,
   write the OSV result as unverified with the curl command (see "When you cannot check").
4. **Record it.** Put the result in the project's progress log in the same change: name, version, where the
   version came from, the OSV result and the date. If the project has no progress log, put it in the commit
   message and say so.
5. **Pin or hold back, in writing.** A release you refuse is written down, never silently skipped:

   ```text
   held: <name> <version>, <reason>
   ```

   Put the line next to the pin (a comment in the manifest, or the decision log). Re-check held entries when
   their parent dependency changes.

## Transitive dependencies

Everything that ships is in scope, not only what you declare. Resolve the full tree with the ecosystem's lock or
resolve command (see `references/ecosystems.md`) and apply rules 1 to 3 to every package in it.

- Scope is what ships to users. Build tooling that never ships (test runners, linters, the build system's own
  internals) is out of scope, but the versions you declare for them still follow the rules.
- A newer stable release of a transitive package: pin it as a constraint or override in your own manifest.
  A same-major upgrade is pinned directly. A major upgrade is pinned only after checking that its API is
  compatible and that it adds no new dependencies.
- An upgrade that is not acceptable becomes a `held:` line, with the reason.
- An empty shim pulled in transitively is excluded or replaced, never left in the tree.

## When you cannot check

No shell, no network, or the registry is unreachable: do not fall back to memory.

1. Write the exact check for the owner to run: the live-version command or URL from `references/ecosystems.md`
   and the OSV query above with the real name filled in.
2. Mark the version **unverified** wherever you write it, for example `requests (unverified, check pending)`.
3. Record the pending check in the progress log so it is not forgotten.
4. Say plainly in your reply which versions were not checked and why.

A version marked unverified is honest. A remembered version written as current is the failure this skill exists
to prevent.

## Evidence

End with one line per dependency, filled from real output:

```text
<name> <version>: newest stable per <source>, OSV <clean | N vulns>, <date>
<name> <version>: unverified, check: <exact command>
```

## Red flags: stop

- You wrote a version number and cannot say where it came from.
- You skipped OSV because "it is a popular package".
- A package page says deprecated, moved or renamed and you added it anyway.
- A prerelease because the stable one "looks old".
- A refusal that is not written down as `held:`.

## Related skills

- `jiance-stack:verification-before-completion` before you say the dependency work is done.
- `jiance-stack:helper-gate` before writing a helper to avoid a dependency.

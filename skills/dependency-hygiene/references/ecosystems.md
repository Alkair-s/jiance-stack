# Ecosystem commands

For each ecosystem: the live newest-version check, the lock or resolve command for the full tree, and the OSV
ecosystem name. Check the registry page for deprecation notices as well.

## pip (PyPI)

```powershell
# newest stable version, live (pip skips prereleases by default)
pip index versions <name>
# or: GET https://pypi.org/pypi/<name>/json   -> info.version, info.yanked
# full resolved tree
pip install --dry-run --report - -r requirements.txt
pip freeze
```

OSV ecosystem: `PyPI`. Pin with `==` and, for releases, hashes (`pip-compile --generate-hashes`).

## Go modules

```powershell
# newest release, live
go list -m -u -versions <module>
go list -m -u all
# full resolved tree
go list -m all
go mod tidy
go mod verify
```

OSV ecosystem: `Go`. A module marked `Deprecated:` in its go.mod shows in `go list -m -u -json`. Pin with
`require` and override with `replace` or `exclude` only with a written reason.

## npm

```powershell
# newest stable, live (dist-tag latest)
npm view <name> version dist-tags deprecated
# full resolved tree
npm ls --all
npm install --package-lock-only
npm audit
```

OSV ecosystem: `npm`. `deprecated` prints the registry's deprecation message. Pin transitive versions with
`overrides` in `package.json`; commit the lockfile.

## Gradle (Maven coordinates)

```powershell
# newest stable, live
Invoke-RestMethod "https://search.maven.org/solrsearch/select?q=g:<group>+AND+a:<artifact>&core=gav&rows=20&wt=json"
# full resolved tree for the shipped configuration
./gradlew dependencies --configuration runtimeClasspath
./gradlew dependencyInsight --dependency <name>
```

OSV ecosystem: `Maven`, package name `group:artifact`. Pin transitive versions with a `constraints { }` block.
Pin the wrapper's `distributionSha256Sum`. The shipped configuration name differs per project (for example
`releaseRuntimeClasspath`); use the one that is packaged.

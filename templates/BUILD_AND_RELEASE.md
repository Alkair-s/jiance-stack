# Build and release

<!-- Only for projects that are built and released as an artifact (a package, an installer, an app). Delete
this file when none applies. Written for the owner; the `manual-release` skill follows it. Delete these
comments and the examples once filled. -->

## Overview

<How the project is built and published, in two sentences. Say whether anything runs automatically (CI) or all
by hand, and which steps the owner approves: tag, push and upload.>

## 1. One-time: tools

<The tools to install, with the version or where to read it. One line each.>

- <Language toolchain, with the version the project needs.>
- Git, and optionally the GitHub CLI (`gh`).
- <Signing or packaging tool.>

## 2. One-time: repository hygiene

The `.gitignore` MUST cover every secret and every build output, because a key or password that reaches the
repository must be treated as leaked.

```
# secrets
signing.properties
.env
*.pem
*.key
# build output
dist/
build/
*.whl
```

Check it: `git check-ignore -v <path>` prints the rule for each file; `git ls-files` must list none of them.

## 3. One-time: signing key

<How the signing key or certificate is created, where it is stored (outside the repository), and where it is
backed up. Two separate places.>

> Example: `gpg --quick-generate-key "<release identity>" rsa4096 sign 2y`, then export the public key and
> store the private key in a password manager.

State what happens if the key is lost (for example: users cannot upgrade in place).

## 4. One-time: how the build finds the key

<How the build reads the key and its password: a git-ignored file or an environment variable, never a value in
tracked code.>

```
# signing.properties (git-ignored)
key_file=<absolute path outside the repository>
key_password=<set locally, never committed>
```

## 5. Every release: bump the version

- Version: `MAJOR.MINOR.PATCH` in <every file that holds it>.
- <Build number rule, if any: it must always increase.>
- Add the entry to `CHANGELOG.md` (newest first, user-facing words).

## 6. Every release: test and build

```bash
<test command, for example: python -m pytest>
<build command, for example: python -m build>
```

The output is `<path of the artifact>`. <What a wrong output name means, for example an "unsigned" suffix.>

## 7. Every release: verify

1. **Signature:** `<verify command>`. The key or certificate fingerprint MUST be the same as in the previous
   release. Note it once in `<file>`.
2. **Checksum**, published next to the artifact:

   ```bash
   sha256sum <artifact> > <artifact>.sha256
   ```

   PowerShell: `(Get-FileHash <artifact> -Algorithm SHA256).Hash > <artifact>.sha256`
3. **Smoke test on the real target:** <install or run the artifact on the real device, OS or clean
   environment, then run these checks: IDs from `TEST_CHECKLIST.md`>. A release whose smoke test did not run MUST
   NOT be tagged.

## 8. Every release: tag and publish

Tag, push and upload are owner approval points.

```bash
git add -A && git commit -m "release: v<version>"
git tag -a v<version> -m "v<version>"
git push && git push origin v<version>
```

Then create the release page, paste the changelog entry and attach the artifact and its checksum. With the
GitHub CLI: `gh release create v<version> <artifact> <artifact>.sha256 --notes-file <entry file>`.

## 9. Install or update

<How a user or the owner installs the release, how an update keeps the user's data, and what warning the
system may show and why it is expected.>

## 10. One-time per target: setup after first install

<Settings the target needs once (permissions, service start, firewall). Skip when there are none.>

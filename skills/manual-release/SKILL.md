---
name: manual-release
description: "Use to cut a release by hand: bump the version, update the changelog, build, verify the signature or checksum, smoke test on the real target, then tag and publish manually, keeping artifacts and secrets out of the repo."
---

# Manual release

A release done by hand is a list of steps where one skipped step ships a leaked key or an untested build. This
skill runs the steps in order, and the owner decides at the three that cannot be undone: tag, push and upload.

**Core principle:** nothing is called built, verified, tagged or published unless its command ran in this
session and its real output is quoted (P4). A step that could not run is reported as not run, with the exact
command for the owner.

## Before you start

1. Read the project's `docs/BUILD_AND_RELEASE.md` (template: `../../templates/BUILD_AND_RELEASE.md`) and
   `CHANGELOG.md` (template: `../../templates/CHANGELOG.md`). Read the project's `CLAUDE.md` and note the version
   the owner asked for. If there is no release document, tell the owner and offer to write one from the
   template; do not invent steps.
2. Confirm the working tree is clean and you are on the branch the release document names.

## Step 1: Secrets and artifacts are git-ignored (before anything else)

Check before any bump or build:

- List the files that hold secrets: signing keys, keystores, configuration or `.env` files with passwords or
  tokens, certificates, credentials. The release document usually names them; also search the tree.
- Read `.gitignore` and confirm each one, each build output folder and each package file is covered. Use
  `git check-ignore -v <path>` when a shell exists.
- Check that none of them is already tracked (`git ls-files`).

If a secret is not covered, or is tracked, **stop and tell the owner first**, with the file and the line that
holds the secret. Propose the `.gitignore` line, and for a tracked secret say it must be rotated because it is
already in history. Never print the secret itself.

While the finding is open, the version bump and the changelog entry (Steps 2 and 3, plain edits to tracked files)
may go ahead, but nothing after them: no commit, build, tag, push or upload until the owner has decided. End your
reply with the finding first, then what you changed, then the remaining steps (build, verify, tag) as exact
commands for the owner.

## Step 2: Bump the version

Change the version in every place the release document lists, to the exact version asked for. If a build number
must always increase, raise it too. Version rules (semver, a build-number formula) come from the project.

## Step 3: Update the changelog

Add the entry for this version at the top, with the date, in the changelog's own style (template: newest first,
grouped bullets, words a user understands). Take the content from the commits and `PROGRESS.md` since the last
tag, not from memory.

## Step 4: Test and build

Run the project's test command, then the build command, from a clean state. Paste the real output of each.

## Step 5: Verify the artifact

Verify what was built, not what was meant to be built: the signature (for example `gpg --verify` or
`signtool verify`) and a checksum written next to the artifact (`sha256sum`, or
`Get-FileHash -Algorithm SHA256` in PowerShell). Compare the signing key or certificate with the one of the
previous release.

## Step 6: Smoke test on the real target

Install or run the built artifact on the real target (the device, the OS, the clean environment) and run the
checks the release document names. A passing unit run is not a smoke test.

**A smoke test that could not run blocks the release.** Say so, give the exact commands, and stop: the owner runs
them or accepts the risk in writing. Do not go on to Step 7.

## Step 7: Tag and publish (owner approval points)

Tag, push and upload are approval points this skill adds: anything published waits for the owner. They join the
router's list and the project's own (`../requesting-code-review/references/gates.md` section 1). Show the owner
what each will do, with the exact command, and wait for the OK before each one:

1. Commit the bump and the changelog, staged by name (never `git add -A`), then `git tag -a v<version> -m "v<version>"`.
2. `git push` and `git push origin v<version>`.
3. Create the release and upload the artifact and its checksum.

Without a shell, or without the owner's OK, give the commands and stop. Never say "released" for commands that
were not run.

## Red flags: stop

- You started the bump or the build before checking `.gitignore` for secrets and build output.
- A secret or an artifact is tracked or not ignored, and you went on past Step 3.
- You say "built", "verified", "tagged" or "published" with no command output in this session.
- The smoke test did not run and you moved on to the tag.
- You tagged, pushed or uploaded without the owner's OK.

## Related skills

- `jiance-stack:verification-before-completion` for every claim of success and the "Unverified:" rule.
- `jiance-stack:security-review` before a first release.
- `jiance-stack:finishing-a-development-branch` for merging the release branch.

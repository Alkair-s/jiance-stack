# Technical document: <project>

<!-- Written by `jiance-stack:import-brief` from the planning brief, reviewed by the owner before any code.
Each section has a one-line purpose and a short example. Keep what applies, delete what does not (say so in one
line in the section index, never leave a section silently missing), and delete these comments and the examples
once filled. Every rule line ends with a "because". Aim for about 300 lines; move long detail into
`docs/modules/` or a `references/` file and link it. Versions named here were checked live, with the date and
the source (see `jiance-stack:dependency-hygiene`). -->

## 0. How to use this document

Purpose: tell a reader how much to read, what the normative words mean and what to do when documents disagree.

- **Scope your reading.** Start from the section index and open only the parts your task touches. When you work
  inside one module, its contract in `docs/contracts/` normally suffices, since this document is the wider
  background.
- **Strength of a statement.** MUST, MUST NOT, SHOULD and MAY carry their RFC 2119 meaning. A statement without
  MUST is guidance: you may depart from it when you explain why, since otherwise every line would read as law.
- **Disagreements.** When this document, a contract or `DECISIONS.md` say different things, stop and tell the
  owner instead of choosing. The three are meant to match, and a quiet choice would bury a real error.
- **Reasons.** Most rules explain themselves. Lean on the explanation when a case is not covered, and if the
  explanation no longer applies, raise that with the owner rather than skipping the rule.

**Section index:** 1 Product summary, 2 Global constraints, 3 Architecture, 4 Core flows, 5 Threading and
concurrency, 6 Persistence schemas, 7 Error-handling matrix, 8 Security and privacy invariants, 9 Non-functional
targets, 10 Testing strategy, 11 Known limitations, 12 Review focus, 13 Glossary.

## 1. Product summary

Purpose: one short paragraph a stranger can read in a minute. Who uses it, what they can do, what is out of scope.

> Example: `shortlink` is a service that turns long URLs into short codes and redirects them. One operator runs
> it. Out of scope: accounts, analytics, custom domains.

## 2. Global constraints

Purpose: the non-negotiable rules from the brief, each with its reason. Everything below must respect them.

- The project MUST run on the operator's existing host, because no new server is budgeted.
- Source and docs MUST be English and UTF-8, because tooling and reviewers assume it.

## 3. Architecture

Purpose: the pieces, how they depend on each other and who may call whom, so a change has an obvious home.

### 3.1 Modules

One row per module: name, one-line responsibility, contract link.

| Module | Responsibility | Contract |
|---|---|---|
| `store` | persists code-to-URL mappings | `docs/contracts/store.md` |
| `api` | HTTP handlers, validation | `docs/contracts/api.md` |

### 3.2 Dependency graph

A diagram of allowed direction only. Arrows point from the caller to the callee.

```text
main -> api -> store
```

- Dependencies MUST point one way, because a cycle makes modules impossible to test alone.

### 3.3 Composition root

Which single place builds the objects and wires them, and what it MUST NOT contain (no business rules).

- Wiring MUST live in `main` only, because then every other module can be tested with fakes.

### 3.4 Toolchain and build

Runtime, build tool and lock file, each version checked live with the date and source. A held-back version is
written as `held: <name> <version>, <reason>`.

> Example: `Go <version> (go.dev/dl, checked <date>)`. Put real numbers here only after checking.

### 3.5 Allowed dependencies

The full list of external dependencies, why each is needed, and the rule for adding one.

- A new dependency needs the owner's approval, because every dependency ships to users and must be kept current.

## 4. Core flows

Purpose: each important behaviour as a diagram plus the rules that make it correct. One subsection per flow.

```text
client -> api: POST /links {url}
api -> store: Put(url) -> code
api -> client: 201 {code}
```

- A flow that mutates state MUST finish the write before it replies, because a reply promises durability.

## 5. Threading and concurrency

Purpose: which threads, tasks or processes exist, what each owns, and the locking or ownership rule.

- Shared state MUST be owned by one task and reached by message, because shared locks hide ordering bugs.
- Blocking work MUST NOT run on the request path, because one slow call would stall every caller.

If the project is single-threaded, say so in one line and why.

## 6. Persistence schemas

Purpose: every stored shape with its version and migration rule, so a later change cannot corrupt old data.

```text
links.json  version 1
{ "version": 1, "links": { "<code>": "<url>" } }
```

- Each schema MUST carry a version number, because a reader needs to know what it is reading.
- A migration MUST keep the old file until the new one is written, because a failed write must not lose data.

## 7. Error-handling matrix

Purpose: for each failure, what the system does and what the user sees. Nothing is left to improvisation.

| Situation | Behaviour | Surfaced to the user |
|---|---|---|
| Disk write fails | keep the old file, return an error | message naming the path |
| Malformed input | reject, no state change | 400 with the field name |
| Dependency unreachable | retry twice, then fail the one request | 503, the service stays up |

- One request's failure MUST NOT affect another, because the service has many independent callers.

## 8. Security and privacy invariants

Purpose: the properties that must hold for every change, so a reviewer can check them one by one.

- Secrets MUST NOT be committed or logged, because the repository is public.
- Personal data MUST stay out of logs and tracked files, because it cannot be removed from history.
- Input from outside the process MUST be validated at the boundary, because inner code assumes valid data.

## 9. Non-functional targets

Purpose: measurable numbers set before building. They are measured at the end (see `jiance-stack:performance-targets`).
A missed target is reported with the measured number before anyone optimizes. Do not optimize past a met target.

| # | Metric | Target | Hard limit | How to measure | Reason |
|---|---|---|---|---|---|
| N1 | Startup time | <= 200 ms | 500 ms | timed cold start, 10 runs | operators restart often |
| N2 | Memory at idle | <= 50 MB | 100 MB | process RSS after 1 min idle | runs on a small host |
| N3 | Request latency p95 | <= 20 ms | 50 ms | load script, 1000 requests | redirects must feel instant |

## 10. Testing strategy

Purpose: what kind of test covers each module, where it lives and what runs it. Tests come first (see
`jiance-stack:testing`).

| Module | Kind | Where | Runs on |
|---|---|---|---|
| `store` | unit, table-driven | `store/tests` | CI and laptop |
| `api` | integration with a fake `store` | `api/tests` | CI and laptop |
| whole system | manual checklist | `docs/TEST_CHECKLIST.md` | the real target |

- A behaviour that cannot be unit tested MUST be on the manual checklist, because an untested path is a guess.
- Add the manual checklist only when a real target (device, hardware, deployment) needs one.

## 11. Known limitations

Purpose: things that are documented and accepted, not bugs. Each states what is affected and why it was accepted.
Security-review findings the owner accepts are added here.

1. **One writer at a time:** concurrent writes queue, because a single file store is simpler and enough for one
   operator.

## 12. Review focus

Purpose: the inputs most likely to break a real session. Each is pinned by a named test, so a reviewer can
confirm it.

1. **Empty input** to every endpoint. It MUST be rejected without changing state (`api`).
2. **A corrupt data file at startup.** It MUST fail with the path named and leave the file untouched (`store`).

## 13. Glossary

Purpose: one line per term that has a specific meaning in this project.

- **Code:** the short identifier that stands for one long URL.
- **Mapping:** one code and its URL.

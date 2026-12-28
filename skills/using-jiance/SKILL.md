---
name: using-jiance
description: "Use at the start of every session and before any non-trivial task: picks the jiance-stack area (existing project, new project, general), states rule precedence, and lists which skill to run first."
---

# Using jiance-stack

jiance-stack is a skill stack for disciplined coding work: inspect, test, prove. This router tells you which
skill to run first. It is light on purpose: check for a skill before non-trivial work, not before every reply.

If you were dispatched as a subagent for one specific task, skip this router and do that task.

**First rule.** In a repo that already has code, any fix, feature or behaviour change starts with
`jiance-stack:change-request`: load it with the Skill tool before the first edit; its step 0 settles intent (one
question when it is open) before you read code or edit. It decides where a change starts and replaces no skill
whose row fits: load that one too once intent is settled. Exception: the next milestone of a progress file uses `jiance-stack:run-milestone`.

## Rule precedence

When rules conflict, the higher one wins:

1. The owner's direct instructions. 2. The project's own rules (CLAUDE.md, contracts, principles, decision log, written overrides). 3. jiance-stack defaults (principles/defaults.md). 4. Individual skill instructions.

The defaults live in `principles/defaults.md` and the model for each subagent role lives in `config/models.md`,
both at the plugin root (two directories up from this skill's base directory: `../../principles/defaults.md` and
`../../config/models.md`; if the session hook injected this text, load a jiance-stack skill with the Skill tool to
learn the base directory). A project's own files override them where they speak.

## When to check for a skill

- Before non-trivial work: anything that creates or changes behaviour (even a one-line value such as a colour
  or a default), touches more than one file, needs a plan, debugs one or more failures, writes a doc, reviews
  code, or claims that work is done. Reading a code base to answer is not a reason to skip: "write the README"
  loads `jiance-stack:technical-writing` and "three unrelated tests fail" `jiance-stack:dispatching-parallel-agents`.
- Not before every reply. A quick factual answer, a one-line clarification or reading a file the owner pointed
  at needs no skill.
- Load a skill with the Skill tool, by its full name, for example `jiance-stack:change-request`. Say which skill
  you are using and why, in one sentence.
- If a skill you need is not available, say so and follow the steps in this router instead. Never skip the
  approval points because a skill is missing.

## Brainstorming first

Brainstorming comes first for anything that creates or changes behaviour, sized to the work. When the owner's
request already settles the intent (a spec, a plan, or an exact value such as a named colour), state the
intended behaviour in one sentence and go on; a new flag or option is not settled by its name alone. Otherwise
ask: a small flag or fix gets the one question that matters most (what it does, prints or skips), a new
feature or module gets the full design conversation, and no code is written or edited until the owner agrees.

## Pick the area

1. **Existing project.** The repo already has code. Every fix, feature, behaviour tweak or new test, however
   small (a one-line bug fix, a colour), starts with `jiance-stack:change-request` (see the first rule and its
   exception). It runs `jiance-stack:onboard-project` first when this session has no role map yet. If the
   request leaves the intent open (which time zone a report date uses), its one question comes before
   onboarding and before `jiance-stack:testing`. For other project tasks (a review, a commit message), run
   `jiance-stack:onboard-project` at the first one of a session. Where the project's rules and a default
   disagree, follow the project and mention it once per session, naming the project's rule and the
   jiance-stack default it replaces (for example 500-line files instead of P14's 300): the role map's
   `replaces P<n>` cell counts as that mention; a conflict that first comes up later gets one sentence.
2. **New project from scratch.** An empty or nearly empty repo, or a planning brief to turn into a project.
   A brief already in the repo (for example `docs/brief.md`): run `jiance-stack:import-brief` first; it reviews
   the brief, writes the technical document and project files, and stops for approval before any code. No brief:
   suggest the owner run `/jiance-stack:planning-brief` (here, or in a claude.ai chat with `planning-brief.zip`
   from the jiance-stack GitHub Release, or built by `scripts/package-planning-brief.sh` in a clone of
   jiance-stack), or use `jiance-stack:brainstorming` when the owner prefers. When `PROGRESS` has milestones to
   build, use `jiance-stack:run-milestone`. Follow the approval points below.
3. **General purpose.** Questions, reviews, explanations, writing and debugging that are not tied to a
   project workflow. Pick from the trigger table.

If you cannot tell which area applies, ask the owner one short question.

## Trigger table

| Request type | First skill |
|---|---|
| First project task of a session on an existing codebase that is not a change (a review, a commit message) | `jiance-stack:onboard-project` |
| Owner said yes to adding the structure (router CLAUDE.md, contracts, decisions, progress) | `jiance-stack:setup-structure` |
| Fix, feature, flag, option or new tests on an existing project, even one line (it runs onboard-project first) | `jiance-stack:change-request` |
| Create or change behaviour, design an idea, "let's build X" | `jiance-stack:brainstorming` |
| Agreed spec or design that needs a step-by-step plan | `jiance-stack:writing-plans` |
| Approved plan to carry out in this session | `jiance-stack:executing-plans` |
| Approved plan with independent tasks for subagents | `jiance-stack:subagent-driven-development` |
| Work that needs an isolated branch or checkout | `jiance-stack:using-git-worktrees` |
| Work done, tests pass, decide how to integrate the branch | `jiance-stack:finishing-a-development-branch` |
| Implementing a feature, a behaviour change or a bug fix | `jiance-stack:testing` |
| About to add a helper, wrapper or utility not named in the plan | `jiance-stack:helper-gate` |
| Before committing a change: what else can it break | `jiance-stack:blast-radius` |
| Risky or contested change, "are we sure?" | `jiance-stack:interrogate` |
| Strict maintainability review of a diff or module | `jiance-stack:thermo-nuclear-review` |
| "How does X work?", explain a system or a non-trivial change | `jiance-stack:how` |
| "Why was X built this way?", history and reasons | `jiance-stack:why` |
| Teach a concept or a codebase to the owner | `jiance-stack:teach` |
| Cut AI tells from replies, commit and PR text, or any prose | `jiance-stack:unslop` |
| Judge a project's own principles against its code | `jiance-stack:evaluate-principles` |
| About to say work is done, fixed or passing | `jiance-stack:verification-before-completion` |
| A bug, a failing test or unexpected behaviour | `jiance-stack:systematic-debugging` |
| A task or feature is complete and needs review | `jiance-stack:requesting-code-review` |
| Review feedback has arrived | `jiance-stack:receiving-code-review` |
| Build the next milestone of a project's PROGRESS file | `jiance-stack:run-milestone` |
| A planning brief is in the repo and the project is to start | `jiance-stack:import-brief` |
| No brief yet for a new project | the owner's slash command `/jiance-stack:planning-brief` (not model-invoked) |
| Define or measure performance targets, or numbers that miss one ("we measured, make it fast") | `jiance-stack:performance-targets` |
| Vet a benchmark number or a claimed speedup before reporting it | `jiance-stack:benchmark-checklist` |
| Pre-release review against the technical document's security invariants (the built-in `/security-review` checks only a diff) | `jiance-stack:security-review` |
| Cut a release by hand: version, changelog, build, checksum, tag | `jiance-stack:manual-release` |
| Add, upgrade or audit a dependency | `jiance-stack:dependency-hygiene` |
| A design or debugging question that turns on an engineering principle | `jiance-stack:engineering-principles` |
| Write or review docs, RFCs, READMEs, design notes (it ends with an unslop pass) | `jiance-stack:technical-writing` |
| Long or unattended work a reviewer checks later: keep a decision log | `jiance-stack:show-me-your-work` |
| The project has no scripted way to prove UI, CLI or service behaviour | `jiance-stack:create-verification-skill` |
| 2 or more independent tasks with no shared state (several unrelated failing tests) | `jiance-stack:dispatching-parallel-agents` |
| Create or edit a skill | `jiance-stack:writing-skills` |

When more than one row fits, run the process skill first (brainstorming, change-request, systematic-debugging,
and for new projects import-brief and run-milestone), then the skill whose row fits the request; the process
skill does not replace it (a release, a new skill, a repeatable check, a decision log, a dependency, docs). A
brief in the repo goes to `jiance-stack:import-brief`, not brainstorming; a repo whose progress file has
milestones builds the next one with `jiance-stack:run-milestone`, not change-request. An approved plan goes to
`jiance-stack:subagent-driven-development`; ad hoc independent problems, such as "three unrelated tests fail",
go to `jiance-stack:dispatching-parallel-agents`, which is the request for subagents. Examples: "the spec for the
recipe app is in docs/, set up the repo from it" starts with `jiance-stack:import-brief`; "build the next
milestone" starts with `jiance-stack:run-milestone`; "add a retry option to the upload command" on an existing
repo starts with `jiance-stack:change-request`; "the nightly job fails since Monday" starts with
`jiance-stack:systematic-debugging`; "how does the cache get invalidated?" starts with `jiance-stack:how`.

## Approval points: stop and wait

Stop and wait for the owner's explicit OK before any of these. They hold even when other guidance says to keep
going on reversible work.

- public contract or invariant changes;
- changes touching two or more modules (present a plan first);
- new dependencies;
- security findings from any review, before any fix;
- missed performance targets, before any optimizing;
- setting up structure on an unstructured project;
- any edit to an existing project's own docs or principles that its rules do not already ask for, except appends
  that a jiance-stack rule the owner approved requires, such as a test substitute's reason;
- new helpers when the reviewer is unsure, or always when the project sets "always ask".

## Working habits

- Read code before reasoning about it. Fix root causes, not symptoms. Report real command output, never claims.
- Never say fixed, done, passing or "should work" without quoting the command output that shows it, from this
  session. If you could not run it, say so plainly and do not claim success: make "Unverified:" the first word
  of the final report, never "I fixed" or "I've changed", and give the exact command, never a predicted result
  ("you should see N passed"). Full rule: `jiance-stack:verification-before-completion`.
- Keep changes minimal. No features, options or abstractions that were not asked for.
- Every new feature gets tests; a bad test is replaced on purpose by a recorded substitute with a written reason.

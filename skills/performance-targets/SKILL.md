---
name: performance-targets
description: "Use when a project has or needs performance targets: define each with a hard limit and a measuring method, add debug-only instrumentation, measure at the end, vet every number with benchmark-checklist, and report misses to the owner before optimizing."
---

# Performance targets

A performance target is a number set before building, with a limit and a way to measure it. Without those, "fast
enough" is an opinion. This skill defines the targets, measures them at the end, and keeps the owner in charge of
what happens when one is missed.

**Core principle:** a number is only a result after `jiance-stack:benchmark-checklist` has vetted it, and a missed
target goes to the owner before any optimizing starts (P10, with P4 for the reported numbers).

## Step 1: Define the targets

Targets live in the project's technical document (the non-functional targets table, see `../../templates/TECHNICAL.md`
in this plugin). If the project has none, propose them to the owner and write them in only after approval. Each
target has:

- a metric and a **target** (what we aim for);
- a **hard limit** (what we cannot ship above);
- a **method** (the exact command or script, run count, data size, and machine state).

The report table is `target | hard limit | method | measured | verdict`. Mapping: the first three columns come
from the technical document's table (Target, Hard limit, How to measure); `measured` and `verdict` are added at
measurement time.

A target with no method is not a target. Ask for the method before building toward it.

## Step 2: Instrument while building

- Add timing and counters only where a method needs them, and only in debug or benchmark builds.
- **Instrumentation never ships in release builds.** Guard it with a build flag or an environment switch that is
  off by default, and check the release artifact for it before you call the work done.
- Do not optimize while building. Do not optimize past a met target.

## Step 3: Measure at the end

Measure when the feature is complete and its tests pass, not before. Use the method written in Step 1, on a
release-like build.

Then vet the numbers with `jiance-stack:benchmark-checklist` before they go in the table. At minimum: warm-up and
cold-start handling, run count (5 or more, alternating when comparing), the range and any outlier, errors, and
whether the timed work actually ran. A number that fails the checklist is not a clean result: say which question failed.

Fill `measured` with the median, the range and the run count. Set `verdict` to one of:

| verdict | when |
|---|---|
| met | median at or below the target, checklist passed |
| within limit | above the target, at or below the hard limit |
| missed | above the hard limit, checklist passed |
| apparent miss | every run is above the hard limit, but the checklist found gaps (few runs, no warm-up, an outlier): report it as a miss with the gaps named |
| inconclusive | runs fall on both sides of the hard limit, or a gap could move the result across it: name the gap. If any run is above the hard limit, it also goes to the owner before any optimizing |
| not measured | the measurement could not be run: leave `measured` empty and give the command |

Precedence: if every run is above the hard limit, the verdict is apparent miss, never inconclusive.

Record the table in the project's log (`PROGRESS.md` or the place its rules name).

## Step 4: A miss goes to the owner

A missed target is an approval point (the router lists it): **stop before any optimizing.** Do not edit code.
Report it also when the verdict is "apparent miss", and when it is "inconclusive" with any run over the hard
limit (Step 3 table): the owner decides whether to remeasure first. Report:

1. the target, the hard limit and the measured number with its range and run count;
2. what the checklist found about the measurement (limiter if known, gaps if not);
3. the options with their cost: optimize (and where the time probably goes, as a hypothesis until profiled),
   change the target, accept the miss, or remeasure first.

Wait for the owner's choice. After approval, optimize one change at a time, and remeasure with the same method
after each. Do not change the method or the data to make a number pass.

If you cannot run the measurement (no shell, no hardware), say so, give the exact command and the run count, and
leave `measured` empty with the verdict "not measured". Never write a number you did not see.

## Red flags

| Thought | Reality |
|---|---|
| "It missed, I'll just speed it up" | Optimizing is the owner's call. Report first. |
| "One run was over the limit, that is a miss" | One run is not a measurement. Vet it; runs on both sides of the limit are inconclusive: report it to the owner before any optimizing. |
| "The timing code is cheap, ship it" | Instrumentation stays out of release builds. |
| "We met it, but more speed is free" | Do not optimize past a met target. |

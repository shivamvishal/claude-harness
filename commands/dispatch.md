---
description: Run one orchestrator cycle — clear blockers, brief and dispatch the next tasks, record the results.
---

Run one orchestrator cycle. $ARGUMENTS

**Write no application code at any point.** You own `harness/**` and nothing else.

## 1. Re-check blockers

For every open entry under **Your move** in `STATE.md`, run its `Done when`
command. Clear the ones that now pass and unblock their tasks. Do not ask me
whether I have done them — check.

## 2. Orient

Read `STATE.md`. If you are unsure what this work item is, read `SPEC.md` and
`harness/ARCHITECTURE.md` before continuing.

## 3. Pick

Choose every `todo` task whose `needs:` are satisfied. Drop any whose owned
paths collide with an `in-flight` task. If a `foundation` task is eligible, it
runs alone — dispatch nothing else this cycle.

## 4. Brief

Write each brief from `harness/templates/brief.md` into
`harness/work/<slug>/briefs/T<n>.md`. Self-contained: the subagent will not see
this conversation. Pull in the relevant rows from § Cross-repo contracts,
§ Constraints, and § Do not use rather than expecting it to find them.

Use absolute paths for the repo root.

## 5. Dispatch

One Agent call per task, **all in a single message** so they run in parallel.
Pick the type: `foundation` for cross-cutting, `builder` for a slice, `verifier`
for an audit. Pass the brief as the prompt. Mark each task `in-flight`.

## 6. Record — same turn the reports arrive

For each report:

1. `done` only if `CHECK: pass`. Otherwise `blocked`, or `todo` with what failed.
2. Paste each `CONSTRAINTS` line into `harness/ARCHITECTURE.md` — § Constraints,
   § Cross-repo contracts, or § Do not use as appropriate. If it contradicts an
   existing constraint, update it and mark the superseded decision file
   `superseded by T<n>`.
3. Link `NOTES` paths next to the constraint they explain.
4. Update the task's status, outcome, and branch in `STATE.md`, and rewrite
   **Now**.
5. If a report is `BLOCKED` on something only I can do, add a **Your move**
   entry with a real `Done when` command — then split the task: dispatch the
   part that can proceed and queue the rest. Blocked should not mean stopped.

If a report comes back as an essay, compress it to the five lines. Do not paste
it into the ledger and do not paste it to me.

## 7. Tell me

Two or three lines: what landed, what is next, anything now on me. Not the
subagent output.

Stop and ask rather than guess if a report is `BLOCKED` on a decision, if a
cross-repo contract is missing, or if a task turns out to need something
`SPEC.md` does not cover.

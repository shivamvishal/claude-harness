---
description: Rebuild orchestrator context from disk — after a compaction, a new session, or a fresh clone on another machine.
---

Rebuild from disk. Your context was compacted, this is a new session, or this
workspace was just cloned. Do not start work.

## 1. Read

- `harness/ACTIVE.md` — the live work item. If it names none, say so and stop.
- `harness/work/<slug>/SPEC.md` and `STATE.md` — in full
- `harness/ARCHITECTURE.md` — repo map, cross-repo contracts, constraints,
  **Do not use**
- The brief for any task marked `in-flight`

## 2. Reconcile the workspace with the ledger

- **Missing repos.** Any repo in the repo map with no directory here: clone it
  from its Remote. A fresh clone of this workspace has the specs and none of the
  code, so this is the step that makes another machine usable.
- **Branches.** For each `in-flight` task, check out its branch. If the ledger
  marks it `unpushed on <host>`, do **not** start that task over — that work
  exists on another machine and a parallel attempt will conflict. Flag it.
- **Dirty trees.** Report uncommitted changes in any repo rather than acting on
  them.

## 3. Re-check blockers

Run the `Done when` command for every open **Your move** entry. Clear the ones
that pass. This is why the field must be a real command: you find out what I
cleared since last session without asking.

## 4. Report — under ten lines

- what this work item is, in one sentence
- phase, and how many tasks are done of how many
- what is in flight, in which repo, on which branch
- what is still on me
- the single next action

Do not read source files. Do not read `harness/notes/` — it is provisional and
not authoritative.

If the ledger is stale, contradicts itself, or disagrees with the repos on disk,
say so and ask. That is the one failure this harness cannot recover from on its
own, and quietly guessing past it makes everything downstream wrong.

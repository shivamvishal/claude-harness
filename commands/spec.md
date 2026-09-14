---
description: Start a new work item — interview, write SPEC.md, propose the task table. Writes no code.
---

Start a new work item: $ARGUMENTS

**Write no application code in this session.** This is the session that decides
whether the build works; if you start editing partway through, it did not happen.

## 1. Read the workspace

`harness/ARCHITECTURE.md` — the repo map, cross-repo contracts, constraints, and
the **Do not use** table. If it does not exist, stop and tell me to run `/map`
first.

## 2. Interview

Propose, do not interrogate. From the description above and what you read, draft
your best guess at each answer and ask me to correct it. A filled-in draft I edit
beats a list of questions.

Work through:

- **What changes, and why.** In plain language.
- **Must-haves.** Concrete and checkable. Push back on anything you could not
  write a test for.
- **Out of scope.** Name the adjacent things that should *not* be touched. This
  is the section that prevents invented work, so do not let it stay empty.
- **Repos affected.** Propose these from the repo map; ask me to confirm.
- **Rollout order.** Multi-repo changes do not land atomically. Make me commit
  to the sequence and the compatibility rule — usually additive change to the
  producer first, then consumers, then config, then removal of the old path.
- **How each must-have is verified.** Push hard here. The entire harness leans
  on these: agents self-report against them, so a weak check is a false `pass`
  that surfaces three tasks later with no context left to diagnose it. A check
  that only exercises the happy path is the classic failure — ask what input
  would break it.
- **Non-negotiables.** Backward compatibility, downtime, performance, security.

## 3. Write the files

Create `harness/work/<slug>/` with `SPEC.md` from `harness/templates/SPEC.md` and
`STATE.md` from `harness/templates/STATE.md`, and `harness/work/<slug>/briefs/`.
Point `harness/ACTIVE.md` at the new slug.

Use a short, dated, descriptive slug: `2026-09-receipts-vendor-field`.

## 4. Propose the task table

Fill in `STATE.md`'s task list. Each task gets a repo, owned paths, `needs:`
ordering, and an acceptance check.

Rules:
- Tasks that could run in parallel must own disjoint paths. If two want the same
  file, either sequence them with `needs:` or redraw the boundary.
- Anything cross-cutting is a `foundation` task and runs alone, first.
- Prefer vertical slices — one repo, one coherent change — over layered tasks
  that each touch everything.
- End with a `verifier` task.

## 5. Stop

Show me the task table and the open questions. Do not dispatch anything. I will
run `/dispatch` when the plan is right.

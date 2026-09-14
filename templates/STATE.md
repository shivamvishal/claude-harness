# State — <work item slug>

Work-item-scoped ledger. The orchestrator's memory, externalized.

If this file is current, a compacted orchestrator and a fresh one are
indistinguishable. That is the entire point of the harness, and it is only true
if this file is updated in the same turn a report arrives.

**Phase:** spec | in-flight | verifying | rolling out | done
**Updated:** <date>

---

## Your move

Things only a human can do. Nothing else goes here — task-on-task ordering is
`needs:` on the task, not a blocker. Keep this list short or it stops being read.

### B1 — <short title>                     blocks: T<n>, T<n>

- **What:** <the concrete thing to create, grant, or configure>
- **Why:** <what it unblocks, in one line>
- **Done when:** `<a command that exits 0 once it is done>`
- **Raised:** T<n>, <date>
- **Meanwhile:** <what was dispatched around it, or "nothing — this is hard-blocking">

`Done when` must be a real command. `/dispatch` and `/resume` re-run every open
blocker's check and clear the ones that now pass, so you never have to report
back — the harness notices.

*(none open)*

---

## Now

<Two sentences, written for a reader with zero context: what is in flight and
what unblocks next. First thing a recovering orchestrator reads.>

---

## Tasks

### T1 — <goal in one line>

- **Repo:** `<repo>`
- **Owns:** `<paths>`
- **Needs:** <T<n>, or nothing>
- **Check:** `<command>` → <expected>
- **Branch:** `<branch name>` <pushed | unpushed on HOST>
- **Status:** todo | in-flight | done | blocked
- **Outcome:** <one line, once done>

### T2 — ...

Rules:
- Two `in-flight` tasks must not share a path.
- `done` only when **Check** passed. Not when the agent said it did.
- **Outcome** is one line. Detail belongs in the brief, the decision file, or
  `ARCHITECTURE.md`.

---

## Rollout order

Multi-repo work does not land atomically. Name the sequence, or it gets
improvised at the worst moment.

1. <e.g. additive API change in service1, deployed>
2. <consumers updated>
3. <config flipped>
4. <cleanup of the old path>

---

## Open questions

Things the orchestrator must not guess at. Clear these before fanning out.

-

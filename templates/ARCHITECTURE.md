# Architecture

Workspace-scoped and long-lived. Outlives any single work item.

This file says **what is true now**. `harness/decisions/` says why, and what was
rejected. Every agent reads this file before working; almost none will read a
decision file. So anything that must shape behaviour belongs *here*, with a
pointer to the reasoning — not the other way round.

Generated first by `/map`, then appended to by the orchestrator as reports come
in. Expect the first draft to be partly wrong; correct it as you go.

---

## Repo map

| Repo | Purpose | Remote | Default branch | Stack | Own CLAUDE.md |
|------|---------|--------|----------------|-------|---------------|
| | | | | | |

The **Remote** and **Default branch** columns double as the clone manifest —
`/resume` uses them to pull missing repos on a new machine. Keep them accurate
or a fresh clone of this workspace is useless.

### Per-repo detail

#### `<repo>`

- **Purpose:** <one line>
- **Entry point:** <where execution starts>
- **Exemplar files:** <two files that represent how this repo is written.
  Agents are told to match these. Higher fidelity than any prose convention
  list, and they cannot go stale the way prose does.>
- **Commands:**

  | Purpose | Command |
  |---------|---------|
  | install | |
  | build | |
  | typecheck | |
  | lint | |
  | test | |

- **Gotchas specific to this repo:** <one line each, or a pointer>

Repeat per repo.

---

## Cross-repo contracts

The interfaces that span repos. This section is why the harness earns its keep
on multi-repo work: these contracts live in nobody's repo, no single agent can
see them, and they break silently.

A consumer codes against what is written here — **never** against what the
producer's source happens to do today.

| # | Contract | Producer | Consumers | Shape | Defined by |
|---|----------|----------|-----------|-------|------------|
| C1 | | | | | T<n> |

Expand anything non-trivial:

### C1 — <name>

```
<the actual schema, payload, env var set, or fixture shape>
```

- **Breaking change policy:** <how this may be changed — additive only? versioned?>
- **Rollout order if it changes:** <producer first, then consumers, then cleanup>

---

## Constraints

Rules the codebase follows. Pasted verbatim from subagent `CONSTRAINTS` lines.
One line each; link the decision that produced it.

| Rule | Area | Decision |
|------|------|----------|
| | | → `decisions/<slug>/T<n>.md` |

---

## Do not use

**The highest-value table in this file.** Positive constraints tell an agent what
to reach for; only this one stops a strong training prior from overriding you.

Everything here is something that already failed. It is read by every agent
before it works, which is why prevention lives here and not in `gotchas/`.

| Thing | Why not | Use instead | Decision |
|-------|---------|-------------|----------|
| | | | → `decisions/<slug>/T<n>.md` |

---

## Reference

Canonical docs for things in the stack. Links live next to what they document —
there is deliberately no central link file, because a central link file is
write-only.

| Thing | Doc |
|-------|-----|
| | |

---

## Framework

Harness framework commit this workspace was last verified against: `<sha>`

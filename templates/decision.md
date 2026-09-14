# T<n> — <the thing chosen, stated as a rule>

**Status:** accepted
**Date:**
**Work item:** <slug>
**Area:** <data | api | routing | build | deploy | state | auth | perf | …>
**Constraint:** → the line this produced in `ARCHITECTURE.md`

This file is the appendix. The rule itself lives in `ARCHITECTURE.md`, which is
what agents actually read. Do not restate it at length here — record what
`ARCHITECTURE.md` cannot hold.

## Context

<What forced a choice: the constraint, the requirement, or the obstacle that
made this a decision rather than a default. Two or three sentences. If a gotcha
triggered it, link the file.>

## Alternatives rejected

<The reason this file exists. Without it the next agent re-derives the same
options and may reach the opposite conclusion — then you get a silent reversal
nobody notices for a month.>

| Option | Why not |
|--------|---------|
| | |

## Consequences

<What this now constrains. What becomes harder. What else had to change to
accommodate it. This is what tells a future reader the real cost of revisiting.>

## Evidence

<Links that settled it: the GitHub issue, the benchmark, the vendor doc, the
blog post. Cited here rather than in a central links file, because a link is
only findable when it sits next to the thing it justifies.>

-

## Revisit if

<The condition that would make this wrong. "If we add a second consumer." "If
the dataset exceeds ~10k rows." "If upstream ships the fix in 5.x." Most
decisions have one, and naming it is what stops this file becoming scripture.
Leave blank only if genuinely permanent.>

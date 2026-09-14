# Spec — <work item>

One work item, not the whole product. Frozen once written; change it
deliberately and log the change at the bottom.

Every subagent reads this file and nothing else about your intent. Vague here
means wrong output later.

---

## What changes

<One paragraph, plain language. What is different after this lands. Someone who
has never heard of this work item should understand it from this alone.>

## Why

<The reason. An agent that knows why will make better calls at the edges than
one following instructions.>

## Must have

<Numbered, concrete, checkable. "The vendor field appears in GET /receipts and
in the UI results table" — not "vendor support". Each of these should map to at
least one task, and `verifier` walks this list looking for ones that nobody
built.>

1.
2.

## Explicitly out of scope

<The most valuable section here. Agents fill silence with invention; this is
where you close the gaps. Name the adjacent things you do NOT want touched.>

-
-

## Repos affected

| Repo | What changes |
|------|--------------|
| | |

## Rollout order

<Multi-repo changes cannot land atomically. Name the sequence and the
compatibility rule — usually: additive change to the producer first, then
consumers, then config, then removal of the old path. This is a decision for
you, not something an agent should infer.>

1.
2.

## How it is verified

<Per must-have where possible, the command or observable that proves it. This
is the section the whole harness leans on: agents self-report against these
checks, and a weak check here means a false `pass` that surfaces three tasks
later. Write them while you are thinking about what correct means.>

| Must-have | Check |
|-----------|-------|
| 1 | |

## Non-negotiables

<Hard constraints that must not be traded away under time pressure —
backward compatibility, performance budget, no downtime, data migration safety,
security or compliance requirements. Specific enough to test.>

## Done when

<What has to be true for this work item to be closed.>

---

## Change log

| Date | Change | Why |
|------|--------|-----|
| | | |

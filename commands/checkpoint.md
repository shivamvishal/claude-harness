---
description: Close out a session — flush what is only in context to disk, push in-flight branches, commit the harness.
---

Close out this session. The risk you are mitigating: an hour of reasoning that
lives only in this context and vanishes when the window closes.

## 1. Flush what is not yet on disk

Look back over this session and ask what was decided, discovered, or agreed that
has not been written down. Specifically:

- A choice we made in conversation that constrains future work → a line in
  `harness/ARCHITECTURE.md` § Constraints, plus `harness/decisions/<slug>/T<n>.md`
  if reversing it would cost real time
- Something we found broken → `harness/gotchas/<slug>/T<n>.md`, and a
  § Do not use row if future agents should avoid it entirely
- A procedure we worked out that we will do again → propose it as a skill under
  `.claude/skills/`; show me the name and description before writing it
- Research that did not conclude → `harness/notes/<date>-<slug>.md`, marked
  provisional

List what you are about to write and let me confirm before writing.

## 2. Update the ledger

- `STATE.md` — statuses, outcomes, **Now**, **Your move**
- Any task left mid-flight: record exactly where it stopped
- `harness/ACTIVE.md` if the live work item changed

## 3. Push in-flight branches

For each repo with work from this session:

- commit if there is anything uncommitted, with a message naming the task ID
- push the branch

If I decline to push, record it in `STATE.md` as `unpushed on <hostname>` for
that task. Another machine must know that work is stranded rather than silently
starting over on top of it.

## 4. Sweep stale notes

List anything in `harness/notes/` older than 60 days. For each, ask which it is:

- it settled a question → `harness/decisions/`
- it is a repeatable procedure → `.claude/skills/`
- it is a symptom and its fix → `harness/gotchas/`
- none of the above → delete it

Deleting is the common and correct answer. Most research is scaffolding for a
conclusion; once the conclusion is recorded the scaffolding is dead weight.

## 5. Commit the harness

Commit the workspace repo. Then confirm in three lines: what was flushed, what
was pushed, what is waiting on me next session.

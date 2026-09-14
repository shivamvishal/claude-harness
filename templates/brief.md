# Brief — T<n>: <short goal>

Written by the orchestrator, passed as the subagent prompt.

The subagent has never seen the conversation that produced this and never will.
Anything not written here does not exist to it.

**Test before dispatching:** could a competent stranger do this task with only
this brief plus the files it names? If not, the brief is incomplete.

---

## Repo

`<absolute path to the repo root>`

Branch: `<branch>` — create it from `<default branch>` if it does not exist.

## Read first

- `harness/work/<slug>/SPEC.md`
- `harness/ARCHITECTURE.md` — especially the repo map, § Cross-repo contracts,
  and § Do not use
- `<repo>/CLAUDE.md` if present
- Exemplar files for this repo: `<file>`, `<file>` — match their style

## Goal

<One or two sentences. The outcome, not the steps.>

## You own these paths

```
<exact paths, repo-qualified, that this task may create or modify>
```

## Do not touch

```
<paths owned by other in-flight tasks>
harness/**            (the orchestrator's)
<any other repo>      (unless listed above)
```

## Requirements

<Numbered and concrete. Trace each back to a Must-have in SPEC.md where you can.>

1.
2.

## Contracts you must honour

<Copy the relevant rows out of ARCHITECTURE.md § Cross-repo contracts. Code
against these, not against what the other repo currently does. If one is missing
or ambiguous, that is a BLOCKED, not a judgement call.>

-

## Already decided — do not re-litigate

<Relevant rows from § Constraints and § Do not use. Cheaper than making the
agent infer them, and it stops two parallel agents reaching opposite
conclusions.>

-

## Research provided

<Only if you are deliberately handing over a note: `harness/notes/<file>`.
Say what in it is relevant and that the rest is provisional. Omit this whole
section otherwise — notes are never read by default.>

## Acceptance check

```bash
<the exact command, run from the repo root>
```

Expected: <exit 0 / specific output>.

Run it yourself before reporting. If it fails and you cannot fix it inside your
owned paths, report `BLOCKED` — do not widen your blast radius to make a check
pass.

## Record before you report

- A consequential choice the spec did not specify → `harness/decisions/<slug>/T<n>.md`
  (`templates/decision.md`)
- Something that broke and cost you time → `harness/gotchas/<slug>/T<n>.md`
  (`templates/gotcha.md`), symptom verbatim at the top

Neither by reflex. Nothing to record is a normal outcome.

## Report back exactly this

```
FILES: <paths changed, repo-qualified>
CHECK: <pass | fail — command and result>
CONSTRAINTS: <decisions phrased as rules, for ARCHITECTURE.md — or none>
NOTES: <files you wrote under harness/ — or none>
BLOCKED: <contradictions or out-of-scope needs — or none>
```

Nothing longer. No process summary, no file contents, no next steps.

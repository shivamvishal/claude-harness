# claude-harness

An orchestrator harness for Claude Code: build across several repos without
losing the original ask to compaction.

**The principle:** context is a cache, the filesystem is the source of truth.

The test for whether it is working — if the orchestrator's context were wiped
mid-build, could a fresh session read three files and know exactly what is being
built, what is done, and what is next? When that holds, compaction stops being
data loss and becomes cache eviction.

---

## Two halves

| | Framework (this repo) | Workspace |
|---|---|---|
| Holds | agents, commands, skills, templates | specs, ledgers, decisions, gotchas, notes |
| Scope | every machine, every workspace | one workspace |
| Shareable | yes — contains no work | no — keep it private |
| Installed | symlinked into `~/.claude/` | cloned to `~/work/` |

Splitting them is what makes the harness portable. One repo and you cannot reuse
the framework on a second workspace without dragging the first one's state along,
or hand it to a colleague without handing over your work.

## Install

```bash
git clone <this-repo> ~/src/claude-harness
~/src/claude-harness/install.sh          # --dry-run to preview
~/src/claude-harness/new-workspace.sh ~/work
```

`install.sh` symlinks per file into `~/.claude/`. It never overwrites — a name
collision is reported and skipped — and it never touches `~/.claude/CLAUDE.md`.
Because they are symlinks, a `git pull` here updates every workspace at once.

The agents and commands land at user level, so they work in every project on the
machine, not only the scaffolded workspace.

## Workspace layout

```
~/work/                        ← cd here, run claude here
  CLAUDE.md                    ← orchestrator contract (auto-loaded, survives compaction)
  .gitignore                   ← the product repos
  harness/
    ACTIVE.md                  ← which work item is live
    ARCHITECTURE.md            ← repo map, cross-repo contracts, constraints, do-not-use
    decisions/<slug>/T3.md     ← why, and what was rejected
    gotchas/<slug>/T3.md       ← symptom → fix
    notes/2026-09-14-x.md      ← provisional research, never read by default
    work/<slug>/
      SPEC.md  STATE.md  briefs/
  service1/  ui/  ...          ← independent repos, gitignored here
```

Making `~/work/` itself a git repo with the product repos gitignored gives your
specs and decisions version history without any submodule machinery.

## Commands

| | |
|---|---|
| `/map` | Explore the existing repos, write `ARCHITECTURE.md`. Read-only. Run once when adopting. |
| `/spec <description>` | Interview, write the work item's `SPEC.md`, propose the task table. No code. |
| `/dispatch` | One cycle: clear blockers, brief, dispatch in parallel, record results. |
| `/checkpoint` | Flush context-only knowledge to disk, push branches, commit. Run before closing. |
| `/resume` | Rebuild from disk. After compaction, a new session, or a fresh clone. |

## Agents

| | |
|---|---|
| `foundation` | Cross-cutting work. Runs first and alone. Opus. |
| `builder` | One vertical slice in one repo. Runs in parallel. Sonnet. |
| `verifier` | Read-only audit against spec and architecture. No write tools, on purpose. Opus. |

## Why this works

A subagent gets a **fresh context** and does not inherit the orchestrator's
conversation. It reads twenty files, writes code, runs tests, burns its whole
window — and none of that reaches the orchestrator. Only a five-line report
comes back.

You are not preventing context exhaustion. You are relocating it somewhere
disposable.

Two consequences the templates enforce: briefs are self-contained, because the
subagent has never seen your conversation; and reports are five lines, because
unconstrained agents write essays and the thing you were avoiding leaks back in.

### The report contract

```
FILES:        paths changed
CHECK:        pass | fail — the command and its result
CONSTRAINTS:  decisions phrased as rules — pasted straight into ARCHITECTURE.md
NOTES:        decision / gotcha files written
BLOCKED:      contradictions, or things outside the owned paths
```

`CONSTRAINTS` is not commentary. It is the literal text destined for
`ARCHITECTURE.md`, which is how a contract written once by a producer reaches a
consumer in another repo without either agent reading the other's code.

## Where knowledge goes

| | Where | Read when |
|---|---|---|
| A rule the code follows | `ARCHITECTURE.md` § Constraints | always, by every agent |
| A library that is broken | `ARCHITECTURE.md` § Do not use | always — **this is what prevents recurrence** |
| Why we chose it | `decisions/<slug>/T<n>.md` | when someone questions it |
| A symptom and its fix | `gotchas/<slug>/T<n>.md` | grepped, once already stuck |
| A repeatable procedure | `.claude/skills/<name>/` | auto-loaded when relevant |
| Unconcluded research | `notes/` | only when a brief points at it |
| A link | next to what it documents | — |

Two of these are worth being precise about.

**Prevention lives in `ARCHITECTURE.md`, not in `gotchas/`.** Every agent reads
the architecture unconditionally, so a **Do not use** row lands before an agent
reaches for the broken thing. Nobody greps for a library *before* deciding to
use it — they grep once already stuck. Gotchas are recovery; the do-not-use
table is prevention.

**Notes are never authoritative.** They hold abandoned options and half-formed
reasoning. An agent treating that as fact produces worse output than one that
read nothing, so they are excluded from every default read path.

Links are never collected centrally. A central links file is write-only; a link
is findable only next to the thing it justifies.

## Adopting on an existing workspace

Nothing is written to your product repos, so this needs no PR and no teammate
buy-in. If it is not paying after two work items, delete `harness/`, `CLAUDE.md`,
and the symlinks.

1. `/map` — one session, read-only. Expect the output to be partly wrong; it is
   written by agents that skimmed. Correcting a draft is far cheaper than
   writing one, and `/map` tells you which parts it is least sure of.
2. **Do not backfill** `decisions/` or `gotchas/`. Reconstructing years of
   history is a project that never finishes and produces a document nobody
   reads. Both start empty; the entries that matter arrive from real work.
3. Run one work item that spans three or more repos. A single-repo change will
   not show you anything plain Claude Code does not already give you.

## Adopt in tiers

Cost is certain; benefit is not, until you have seen it on your own work.

**Core** — `SPEC.md`, `STATE.md`, the `CLAUDE.md` role section, `builder`.
That is most of the value.

**Add when you feel the absence** — `decisions/`, `gotchas/`, `verifier`,
cross-repo contracts, skills.

A harness where three files are current beats one where fifteen are stale.

## Working across machines

```bash
git clone <framework> ~/src/claude-harness && ~/src/claude-harness/install.sh
git clone <workspace> ~/work
cd ~/work && claude
/resume
```

`/resume` reads the repo map, clones the product repos that are missing, checks
out in-flight branches, re-runs every open blocker's `Done when` check, and
reports where things stand. You never re-describe the project.

`/checkpoint` pushes in-flight branches so the other machine can pick them up.
Decline and it records `unpushed on <host>` in the ledger, so machine B knows
that work is stranded rather than silently starting over on top of it.

## Known limits

**A weak acceptance check defeats the whole thing.** If a check only exercises
the happy path, an agent reports `pass`, the orchestrator marks the task done,
and the breakage surfaces three tasks later with no context left to diagnose it.
`verifier` catches some of this at integration. The real mitigation is writing
the checks during `/spec`, while you are thinking about what correct means. The
design is load-bearing on you there.

**Nothing mechanically enforces orchestrator thinness.** "Never read source
files" is a prompt instruction, and prompt instructions are exactly what degrades
as context fills. A `PreToolUse` hook blocking reads outside `harness/` would
make it structural; that is unbuilt, because it needs verifying that a project
hook does not also fire for subagents and break the builders.

**The cross-repo contracts section is the weakest output of `/map`.** Those
relationships are usually implicit in code, and an agent skimming will miss
some. They fill in properly as work hits them.

**Parallelism is oversold.** Two agents editing shared files clobber each other
and the merge costs more than was saved. What works is vertical slices with
disjoint ownership after the contracts are frozen. For harder isolation,
dispatch with `isolation: "worktree"`.

## Unverified

Two behaviours this is designed defensively around rather than relying on:

- Whether a project `CLAUDE.md` is injected into subagents. If it is, a builder
  could inherit "you are the orchestrator, never write code" and refuse its task
   — so the role section is explicitly scoped to the top-level session.
- Whether a subagent's working directory can be pinned per dispatch. Briefs
  therefore carry absolute paths and name the target repo's own `CLAUDE.md`,
  which is correct either way.

Packaging the framework as a Claude Code plugin is likely a better end-state than
symlinks. Left as a follow-up until the framework stabilises.

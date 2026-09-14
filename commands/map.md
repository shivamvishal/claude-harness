---
description: Bootstrap harness/ARCHITECTURE.md by exploring the repos in this workspace. Read-only — writes nothing to the product repos.
---

Build or refresh `harness/ARCHITECTURE.md` from the repos that already exist in
this workspace. Run this once when adopting the harness, and again when a repo
changes shape.

**You write to `harness/ARCHITECTURE.md` and nowhere else.** Nothing is added to
any product repo.

## 1. Find the repos

List directories in the workspace root that are git repositories. For each,
record the remote URL and default branch — `/resume` uses these to clone missing
repos on another machine, so a wrong value here makes a fresh clone useless.

Also record the current branch and whether the tree is dirty, so the ledger
starts honest.

## 2. Explore each repo in parallel

Dispatch one `Explore` agent per repo, all in a single message. Each one is
read-only and returns a compact summary — not file contents. Ask each for:

- what the repo is, in one line, and its entry point
- stack and notable dependencies, with versions from the lockfile or manifest
- the **real** commands for install, build, typecheck, lint, test — read from
  package.json / Makefile / CI config, not guessed
- **two exemplar files** that best represent how this repo is written
- anything it produces that another repo consumes: HTTP routes and response
  shapes, events, env vars read at boot, published packages, fixtures
- anything it consumes from another repo
- existing `CLAUDE.md`, `CONTRIBUTING.md`, or `docs/` worth pointing at
- any repeated operational procedure it finds documented — candidates for
  `.claude/skills/`

## 3. Assemble

`harness/ARCHITECTURE.md` already exists as a template with the sections laid
out. Fill it in — do not restructure it. The repo map with remotes, the per-repo
detail, and the reference links.

Then build § Cross-repo contracts by matching producers to consumers across the
summaries — a route one repo serves and another calls, an env var one sets and
another reads, a shape that appears on both sides.

Leave § Constraints and § Do not use empty. They fill from real work.

## 4. Report the gaps, do not paper over them

Tell me plainly, in a short list:

- cross-repo relationships you suspect but could not confirm
- repos where the commands are guesses rather than read from config
- contracts where producer and consumer already appear to disagree — those are
  findings, not errors in your reading

This document is written by agents that skimmed. It will be partly wrong, and §
Cross-repo contracts will be the weakest part because those relationships are
usually implicit. Say which parts you are least confident in so I know where to
look first.

Do not create `harness/decisions/` or `harness/gotchas/` entries. Those start
empty by policy — backfilling an existing system's history is a project that
never finishes and produces a document nobody reads.

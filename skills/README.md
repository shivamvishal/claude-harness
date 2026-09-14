# Skills

Runbooks live here, not in a `docs/` folder.

A runbook is a procedure you want followed when a certain kind of task comes up
— which is exactly what a skill is. As `docs/runbooks/rotate-key.md` it is a file
nobody opens. As a skill with a description like *"Use when rotating credentials
for service1, or when 401s appear after key expiry"*, Claude loads it at the
moment it becomes relevant, and you can fire it manually with `/rotate-key`.

```
skills/
  rotate-service-account/SKILL.md
  deploy-to-staging/SKILL.md
```

Each `SKILL.md` needs frontmatter:

```markdown
---
name: rotate-service-account
description: Use when rotating the service1 service-account key, or when calls
  start returning 401 after a key expiry. Covers generating the new key, the
  overlap window, and the two places it must be updated.
---
```

The description is the whole trigger mechanism. Write it as *when to use this*,
not *what this is* — it is matched against the task at hand, so a description
that only names the topic will not fire.

## What belongs here

Anything you have done twice and will do again: deploys, rotations, migrations,
restoring an environment, cutting a release, debugging a recurring class of
failure end to end.

Steps that must be performed by a human — console access, an approval, a
physical key — still belong in the skill. It just says so, which is better than
the model improvising around a gap it does not know exists.

## What does not

- **One-off investigation** → `harness/notes/` in the workspace
- **A symptom and its fix** → `harness/gotchas/` — that is reactive lookup, not
  a procedure
- **A rule the code must follow** → `harness/ARCHITECTURE.md`

## Scope

Skills in this framework repo install to `~/.claude/skills/` and are available
in every project — so only genuinely portable procedures belong here. Anything
specific to one workspace's repos goes in that workspace's own `.claude/skills/`.

This directory ships empty. `/map` flags candidates it finds documented in
existing repos, and `/checkpoint` proposes one whenever a session works out a
procedure worth keeping.

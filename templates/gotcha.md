# <symptom, verbatim>

Title this file's heading with the **error string as it actually appears**, not
a description of it. Future readers grep the message they are staring at.

These files are found by `grep -r harness/gotchas/`. They are **recovery, not
prevention** — an agent does not grep for a library before deciding to use it,
it greps once already stuck. If this obstacle should stop future agents going
down the same path at all, that belongs in `ARCHITECTURE.md` § Do not use; this
file is the safety net for when it resurfaces from an unexpected direction.

---

- **Symptom:** <exact error text or observable behaviour, and where it appears.
  Include the silent ones — "returns empty string, no exception raised" is the
  kind that costs the most time.>

- **Root cause:** <what is actually wrong. If you never found out, write
  "unknown" — a fix with an unknown cause is still worth recording, and
  pretending to understand it is worse than admitting you do not.>

- **Fix:** <the change that resolved it, concretely enough to reapply without
  rediscovering anything.>

- **Repo / area:** <where this bites>

- **Seen:** T<n>, <date>

- **Related:** <`decisions/<slug>/T<n>.md` if this forced a decision; the
  `ARCHITECTURE.md` § Do not use row if it produced one. Omit if neither.>

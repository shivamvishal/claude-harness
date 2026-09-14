#!/usr/bin/env bash
#
# Scaffold a workspace: the instance half of the harness.
#
# The workspace holds your specs, ledgers, decisions and gotchas — private,
# versioned separately from the framework. Your product repos live inside it as
# independent git repos, gitignored here.
#
#   ./new-workspace.sh ~/work
#
# Safe to re-run: existing files are left alone.

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WS="${1:-}"

if [[ -z "$WS" ]]; then
  echo "usage: $0 <workspace-path>" >&2
  exit 2
fi

mkdir -p "$WS"
WS="$(cd "$WS" && pwd)"

place() {
  local src=$1 dst=$2
  if [[ -e "$dst" ]]; then
    echo "  kept      ${dst#"$WS"/}"
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "  created   ${dst#"$WS"/}"
  fi
}

echo "workspace: $WS"
echo

place "$SRC/templates/CLAUDE.md"      "$WS/CLAUDE.md"
place "$SRC/templates/ARCHITECTURE.md" "$WS/harness/ARCHITECTURE.md"
place "$SRC/templates/ACTIVE.md"      "$WS/harness/ACTIVE.md"
place "$SRC/templates/gitignore"      "$WS/.gitignore"

for d in harness/work harness/decisions harness/gotchas harness/notes; do
  if [[ -d "$WS/$d" ]]; then
    echo "  kept      $d/"
  else
    mkdir -p "$WS/$d"
    echo "  created   $d/"
  fi
done

# Templates the orchestrator and subagents copy from at runtime. Kept in the
# workspace so briefs can reference a stable path regardless of where the
# framework is checked out.
for t in SPEC.md STATE.md brief.md decision.md gotcha.md; do
  place "$SRC/templates/$t" "$WS/harness/templates/$t"
done

if [[ ! -d "$WS/.git" ]]; then
  git -C "$WS" init -q
  echo "  created   .git/"
fi

cat <<EOF

Done.

  1. Clone your repos into $WS and add each to .gitignore
  2. cd $WS && claude
  3. /map        discover the repos, write ARCHITECTURE.md
  4. /spec ...   start the first work item

Existing workspace? Adopt on one real work item that spans three or more repos.
A single-repo change will not show you anything plain Claude Code does not.
EOF

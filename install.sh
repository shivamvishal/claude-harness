#!/usr/bin/env bash
#
# Symlink this framework's agents, commands and skills into ~/.claude so every
# workspace on this machine picks them up.
#
# Symlinks, not copies: `git pull` in this repo updates every workspace at once.
# Per-file, and never overwrites — anything already present is reported and
# skipped. Your ~/.claude/CLAUDE.md is never touched.
#
#   ./install.sh           link
#   ./install.sh --dry-run show what would happen
#   ./install.sh --unlink  remove only the links pointing back here

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${CLAUDE_HOME:-$HOME/.claude}"
MODE=link

case "${1:-}" in
  --dry-run) MODE=dry ;;
  --unlink)  MODE=unlink ;;
  "")        ;;
  *) echo "usage: $0 [--dry-run|--unlink]" >&2; exit 2 ;;
esac

conflicts=0
linked=0
skipped=0

rel() { printf '%s' "${1#"$DEST"/}"; }

do_link() {
  local src=$1 dst=$2 name; name=$(rel "$dst")

  if [[ "$MODE" == unlink ]]; then
    if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
      rm "$dst"; echo "  removed   $name"; linked=$((linked + 1))
    fi
    return
  fi

  if [[ -L "$dst" ]]; then
    if [[ "$(readlink "$dst")" == "$src" ]]; then
      echo "  ok        $name"; skipped=$((skipped + 1))
    else
      echo "  CONFLICT  $name -> $(readlink "$dst")  (skipped)"
      conflicts=$((conflicts + 1))
    fi
    return
  fi

  if [[ -e "$dst" ]]; then
    echo "  CONFLICT  $name exists and is not a link  (skipped)"
    conflicts=$((conflicts + 1))
    return
  fi

  if [[ "$MODE" == dry ]]; then
    echo "  would link $name"
  else
    ln -s "$src" "$dst"; echo "  linked    $name"
  fi
  linked=$((linked + 1))
}

echo "framework: $SRC"
echo "target:    $DEST"
echo

for kind in agents commands; do
  [[ -d "$SRC/$kind" ]] || continue
  [[ "$MODE" == dry ]] || mkdir -p "$DEST/$kind"
  shopt -s nullglob
  for f in "$SRC/$kind"/*.md; do
    do_link "$f" "$DEST/$kind/$(basename "$f")"
  done
  shopt -u nullglob
done

# Skills are directories: <name>/SKILL.md
if [[ -d "$SRC/skills" ]]; then
  [[ "$MODE" == dry ]] || mkdir -p "$DEST/skills"
  shopt -s nullglob
  for d in "$SRC"/skills/*/; do
    do_link "${d%/}" "$DEST/skills/$(basename "${d%/}")"
  done
  shopt -u nullglob
fi

echo
if [[ "$MODE" == unlink ]]; then
  echo "removed $linked link(s)."
  exit 0
fi

echo "$linked linked, $skipped already current, $conflicts conflict(s)."

if (( conflicts > 0 )); then
  cat <<'EOF'

Conflicts were skipped, not overwritten. Each is a file in ~/.claude that shares
a name with one here. Rename yours, or rename the framework's copy and re-run.
EOF
  exit 1
fi

cat <<EOF

Next:
  $SRC/new-workspace.sh ~/work    scaffold a workspace
  cd ~/work && claude             then /map, then /spec
EOF

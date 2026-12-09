#!/usr/bin/env bash
# Copia as skills deste repositório para ~/.claude/skills.
# Uso: ./install.sh [categoria ...]   (sem argumento: todas as categorias, exceto catalogo-skillret)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$DEST"
if [ $# -gt 0 ]; then cats=("$@"); else cats=(); for d in "$ROOT"/*/; do c="$(basename "$d")"; [ "$c" = "catalogo-skillret" ] && continue; cats+=("$c"); done; fi
n=0
for c in "${cats[@]}"; do
  [ -d "$ROOT/$c" ] || { echo "categoria não encontrada: $c" >&2; exit 1; }
  for s in "$ROOT/$c"/*/; do
    [ -f "$s/SKILL.md" ] || continue
    name="$(basename "$s")"
    rm -rf "${DEST:?}/${name:?}"
    cp -R "$s" "$DEST/$name"
    echo "instalada: $c/$name"
    n=$((n + 1))
  done
done
echo "$n skill(s) em $DEST"

#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: install-into-repo.sh <target-repo> [--all|--cursor|--claude|--process-only]

Copies the SDLC kit into another repository.

  --all           process + Cursor + Claude (default)
  --cursor        process + Cursor files
  --claude        process + Claude Code files
  --process-only  only process/
EOF
}

if [[ $# -lt 1 ]]; then
  usage
  exit 1
fi

TARGET=$(cd "$1" && pwd)
shift || true
MODE="${1:---all}"

SRC_ROOT=$(cd "$(dirname "$0")/.." && pwd)

if [[ ! -d "$TARGET/.git" && ! -d "$TARGET" ]]; then
  echo "Target repo not found: $TARGET" >&2
  exit 1
fi

copy_tree() {
  local from="$1"
  local to="$2"
  mkdir -p "$(dirname "$to")"
  rm -rf "$to"
  mkdir -p "$to"
  cp -R "$from"/. "$to"/
}

copy_file() {
  local from="$1"
  local to="$2"
  mkdir -p "$(dirname "$to")"
  cp "$from" "$to"
}

install_process=false
install_cursor=false
install_claude=false

case "$MODE" in
  --all|"")
    install_process=true
    install_cursor=true
    install_claude=true
    ;;
  --cursor)
    install_process=true
    install_cursor=true
    ;;
  --claude)
    install_process=true
    install_claude=true
    ;;
  --process-only)
    install_process=true
    ;;
  *)
    usage
    exit 1
    ;;
esac

if $install_process; then
  copy_tree "$SRC_ROOT/process" "$TARGET/process"
  echo "Installed process/ → $TARGET/process"
fi

if $install_cursor; then
  mkdir -p "$TARGET/.cursor/rules" "$TARGET/.cursor/skills"
  cp "$SRC_ROOT/.cursor/rules/"*.mdc "$TARGET/.cursor/rules/"
  for skill in "$SRC_ROOT"/.cursor/skills/*; do
    name=$(basename "$skill")
    copy_tree "$skill" "$TARGET/.cursor/skills/$name"
  done
  copy_file "$SRC_ROOT/AGENTS.md" "$TARGET/AGENTS.md"
  echo "Installed Cursor pack → $TARGET/.cursor (+ AGENTS.md)"
fi

if $install_claude; then
  mkdir -p "$TARGET/.claude/rules" "$TARGET/.claude/skills" "$TARGET/.claude/agents"
  cp "$SRC_ROOT/.claude/rules/"*.md "$TARGET/.claude/rules/"
  for skill in "$SRC_ROOT"/.claude/skills/*; do
    name=$(basename "$skill")
    copy_tree "$skill" "$TARGET/.claude/skills/$name"
  done
  cp "$SRC_ROOT/.claude/agents/"*.md "$TARGET/.claude/agents/"
  copy_file "$SRC_ROOT/CLAUDE.md" "$TARGET/CLAUDE.md"
  echo "Installed Claude Code pack → $TARGET/.claude (+ CLAUDE.md)"
fi

echo "Done. Next: align process/adapters/<lang>/adapter.yml with the target repo CI commands."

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

process/ is merged: kit files overwrite the same paths, and files the project
added (extra adapters, notes) are kept. A same-named adapter.yml is overwritten;
review that diff. Skill directories that belong to this kit are replaced.
EOF
}

if [[ $# -lt 1 ]]; then
  usage
  exit 1
fi

if [[ ! -d "$1" ]]; then
  echo "Target directory not found: $1" >&2
  exit 1
fi

TARGET=$(cd "$1" && pwd)
shift || true
MODE="${1:---all}"

SRC_ROOT=$(cd "$(dirname "$0")/.." && pwd)

if [[ ! -d "$TARGET/.git" ]]; then
  echo "Warning: $TARGET is not a git repository; files will still be copied." >&2
fi

merge_tree() {
  local from="$1"
  local to="$2"
  mkdir -p "$to"
  cp -R "$from"/. "$to"/
}

replace_tree() {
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
  merge_tree "$SRC_ROOT/process" "$TARGET/process"
  echo "Installed process/ → $TARGET/process"
fi

if $install_cursor; then
  mkdir -p "$TARGET/.cursor/rules" "$TARGET/.cursor/skills"
  cp "$SRC_ROOT/.cursor/rules/"*.mdc "$TARGET/.cursor/rules/"
  for skill in "$SRC_ROOT"/.cursor/skills/*; do
    name=$(basename "$skill")
    replace_tree "$skill" "$TARGET/.cursor/skills/$name"
  done
  copy_file "$SRC_ROOT/AGENTS.md" "$TARGET/AGENTS.md"
  echo "Installed Cursor pack → $TARGET/.cursor (+ AGENTS.md)"
fi

if $install_claude; then
  mkdir -p "$TARGET/.claude/rules" "$TARGET/.claude/skills" "$TARGET/.claude/agents"
  cp "$SRC_ROOT/.claude/rules/"*.md "$TARGET/.claude/rules/"
  for skill in "$SRC_ROOT"/.claude/skills/*; do
    name=$(basename "$skill")
    replace_tree "$skill" "$TARGET/.claude/skills/$name"
  done
  cp "$SRC_ROOT/.claude/agents/"*.md "$TARGET/.claude/agents/"
  copy_file "$SRC_ROOT/CLAUDE.md" "$TARGET/CLAUDE.md"
  echo "Installed Claude Code pack → $TARGET/.claude (+ CLAUDE.md)"
fi

echo "Done. Next: align process/adapters/<lang>/adapter.yml with the target repo CI commands."

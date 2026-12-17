#!/usr/bin/env bash
# Symlink a skill from the library into an agent's skills directory.
# Usage: ./tools/install.sh <skill-dir> <claude|codex|muse> [--copy]
set -euo pipefail

if [ $# -lt 2 ]; then
  echo "usage: $0 <skill-dir> <claude|codex|muse> [--copy]" >&2
  exit 2
fi

src="$(cd "$1" && pwd)"
agent="$2"
mode="${3:-link}"

case "$agent" in
  claude) dest="${CLAUDE_HOME:-$HOME/.claude}/skills" ;;
  codex)  dest="$HOME/.agents/skills" ;;
  muse)   dest="${XDG_CONFIG_HOME:-$HOME/.config}/muse/skills" ;;
  *) echo "unknown agent: $agent (claude|codex|muse)" >&2; exit 2 ;;
esac

if [ ! -f "$src/SKILL.md" ]; then
  echo "not a skill (no SKILL.md): $src" >&2
  exit 1
fi

name="$(basename "$src")"
target="$dest/$name"
mkdir -p "$dest"

if [ -e "$target" ] || [ -L "$target" ]; then
  echo "already installed: $target" >&2
  exit 1
fi

if [ "$mode" = "--copy" ]; then
  cp -R "$src" "$target"
  echo "copied   $src -> $target"
else
  ln -s "$src" "$target"
  echo "linked   $src -> $target"
fi

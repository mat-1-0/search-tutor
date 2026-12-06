#!/bin/sh
# Installs the search-tutor skill for Codex (user level).
# Add --claude for Claude Code and/or --gemini for Gemini (Antigravity), e.g. sh install.sh --gemini
set -e
here="$(cd "$(dirname "$0")" && pwd)"
claude=; gemini=
for a in "$@"; do case "$a" in --claude) claude=1;; --gemini) gemini=1;; esac; done
for s in search-tutor; do
  targets="$HOME/.agents/skills/$s"
  [ -n "$claude" ] && targets="$targets $HOME/.claude/skills/$s"
  [ -n "$gemini" ] && targets="$targets $HOME/.gemini/config/skills/$s $HOME/.gemini/antigravity-cli/skills/$s"
  for t in $targets; do
    rm -rf "$t"; mkdir -p "$(dirname "$t")"; cp -R "$here/$s" "$t"; echo "$s -> $t"
  done
done
echo "Done. Restart Codex (or Antigravity), then try \$search-tutor."

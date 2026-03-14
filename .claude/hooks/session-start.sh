#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

PLUGIN_DIR="$HOME/.claude/plugins/bd-intern"
SKILL_DIR="$HOME/.claude/skills/bd-intern"

# Install or update the bd-intern plugin
if [ -d "$PLUGIN_DIR/.git" ]; then
  echo "Updating bd-intern plugin..."
  git -C "$PLUGIN_DIR" pull --rebase --quiet 2>/dev/null || true
else
  echo "Installing bd-intern plugin..."
  mkdir -p "$(dirname "$PLUGIN_DIR")"
  git clone --quiet https://github.com/mmashiat/bd-intern.git "$PLUGIN_DIR"
fi

# Install the skill file
mkdir -p "$SKILL_DIR"
cp "$PLUGIN_DIR/install/SKILL.md" "$SKILL_DIR/SKILL.md"

echo "bd-intern skill ready."

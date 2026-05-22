#!/usr/bin/env bash
# Install one or all skills into ~/.claude/skills/
set -euo pipefail

GREEN='\033[0;32m'; BLUE='\033[0;34m'; YELLOW='\033[1;33m'; NC='\033[0m'

REPO_URL="https://github.com/kasimmj/claude-skills-mega"
TARGET="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
SKILL_ARG="${1:-all}"

mkdir -p "$TARGET"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

echo -e "${BLUE}→ Fetching skills from $REPO_URL ...${NC}"
git clone --depth 1 -q "$REPO_URL" "$tmp"

if [[ "$SKILL_ARG" == "all" ]]; then
  for d in "$tmp/skills"/*/; do
    name=$(basename "$d")
    rm -rf "$TARGET/$name"
    cp -R "$d" "$TARGET/$name"
    echo -e "${GREEN}✓${NC} installed $name"
  done
else
  src="$tmp/skills/$SKILL_ARG"
  if [[ ! -d "$src" ]]; then
    echo -e "${YELLOW}✗ Unknown skill: $SKILL_ARG${NC}"
    echo "Available:"
    ls -1 "$tmp/skills"
    exit 1
  fi
  rm -rf "$TARGET/$SKILL_ARG"
  cp -R "$src" "$TARGET/$SKILL_ARG"
  echo -e "${GREEN}✓${NC} installed $SKILL_ARG"
fi

echo
echo -e "${GREEN}All done.${NC} Restart Claude Code to pick up the skills."

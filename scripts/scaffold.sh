#!/usr/bin/env bash
# Scaffold a new skill from the template.
set -euo pipefail

name="${1:-}"
if [[ -z "$name" ]]; then
  echo "Usage: ./scripts/scaffold.sh <kebab-case-name>"
  exit 1
fi

dir="skills/$name"
if [[ -d "$dir" ]]; then
  echo "✗ $dir already exists."
  exit 1
fi

mkdir -p "$dir"
cat > "$dir/SKILL.md" <<EOF
---
name: $name
description: <one-line description — what does this skill do, when does it trigger>
triggers:
  - "<phrase 1>"
  - "<phrase 2>"
license: MIT
author: <your name>
---

# $name Skill

You are doing X. Output should be Y.

## Step 1 — <action>

...

## When NOT to use

- ...

## Failure modes

- ⚠️ ...
EOF

echo "✓ Created $dir/SKILL.md"
echo "→ Edit it, then run ./scripts/lint.sh $dir"

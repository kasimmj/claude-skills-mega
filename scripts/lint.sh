#!/usr/bin/env bash
# Validate a skill against the contribution standards.
set -euo pipefail

dir="${1:-}"
if [[ -z "$dir" || ! -d "$dir" ]]; then
  echo "Usage: ./scripts/lint.sh skills/<name>"
  exit 1
fi

skill="$dir/SKILL.md"
if [[ ! -f "$skill" ]]; then
  echo "✗ Missing SKILL.md in $dir"
  exit 1
fi

errors=0
check() { if "$@"; then echo "  ✓ $1"; else echo "  ✗ $1"; ((errors++)); fi; }

echo "Linting $skill ..."

grep -q "^name:" "$skill"        && echo "  ✓ has name"        || { echo "  ✗ missing 'name:' in frontmatter"; ((errors++)); }
grep -q "^description:" "$skill" && echo "  ✓ has description" || { echo "  ✗ missing 'description:'"; ((errors++)); }
grep -q "^triggers:" "$skill"    && echo "  ✓ has triggers"    || { echo "  ✗ missing 'triggers:'"; ((errors++)); }

trigger_count=$(awk '/^triggers:/,/^[a-z]+:/{ if($0 ~ /^  - /) print }' "$skill" | wc -l | tr -d ' ')
if [[ "$trigger_count" -lt 3 ]]; then
  echo "  ✗ needs at least 3 triggers (found $trigger_count)"
  ((errors++))
else
  echo "  ✓ has $trigger_count triggers"
fi

grep -q "## When NOT to use" "$skill" && echo "  ✓ has 'When NOT to use' section" || { echo "  ✗ missing 'When NOT to use' section"; ((errors++)); }
grep -q "## Failure modes" "$skill" && echo "  ✓ has 'Failure modes' section" || { echo "  ✗ missing 'Failure modes' section"; ((errors++)); }

if [[ $errors -eq 0 ]]; then
  echo "✓ All checks passed."
  exit 0
else
  echo "✗ $errors issue(s) found."
  exit 1
fi

#!/usr/bin/env bash
set -euo pipefail

# Validates frontmatter on every practice file.
# Required fields: type, framework, validated, stage, level
# Soft-required (warnings, exit 0): telemetry_referenced, agent_angle, references_present

ERRORS=0
WARNINGS=0
FILES=0
REQUIRED=(type framework validated stage level)
SOFT=(telemetry_referenced agent_angle references_present)

check_field() {
  local file="$1"
  local field="$2"
  if ! grep -qE "^${field}:" "$file"; then
    echo "MISSING required field '${field}' in: $file"
    ERRORS=$((ERRORS + 1))
  fi
}

check_soft_field() {
  local file="$1"
  local field="$2"
  if ! grep -qE "^${field}:" "$file"; then
    echo "WARNING: missing recommended field '${field}' in: $file"
    WARNINGS=$((WARNINGS + 1))
  fi
}

while IFS= read -r -d '' file; do
  FILES=$((FILES + 1))
  for f in "${REQUIRED[@]}"; do check_field "$file" "$f"; done
  for f in "${SOFT[@]}";     do check_soft_field "$file" "$f"; done
done < <(find practice/ -name "*.md" -not -name ".gitkeep" -print0 2>/dev/null)

if [ "$FILES" -eq 0 ]; then
  echo "practice-structure: no practice files yet — ok"
  exit 0
fi

if [ "$ERRORS" -gt 0 ]; then
  echo "practice-structure: $ERRORS error(s), $WARNINGS warning(s) in $FILES file(s)"
  exit 1
fi

echo "practice-structure: $FILES file(s) ok ($WARNINGS warning(s))"

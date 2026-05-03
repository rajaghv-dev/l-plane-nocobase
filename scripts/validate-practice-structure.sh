#!/usr/bin/env bash
set -euo pipefail

# Validates that practice files (if any exist) have required frontmatter fields.
# Required fields: type, framework, validated, stage

ERRORS=0
FILES=0

check_field() {
  local file="$1"
  local field="$2"
  if ! grep -q "^${field}:" "$file"; then
    echo "MISSING field '${field}' in: $file"
    ERRORS=$((ERRORS + 1))
  fi
}

while IFS= read -r -d '' file; do
  FILES=$((FILES + 1))
  check_field "$file" "type"
  check_field "$file" "framework"
  check_field "$file" "validated"
  check_field "$file" "stage"
done < <(find practice/ -name "*.md" -not -name ".gitkeep" -print0 2>/dev/null)

if [ "$FILES" -eq 0 ]; then
  echo "practice-structure: no practice files yet — ok"
  exit 0
fi

if [ "$ERRORS" -gt 0 ]; then
  echo "practice-structure: $ERRORS error(s) in $FILES file(s)"
  exit 1
fi

echo "practice-structure: $FILES file(s) ok"

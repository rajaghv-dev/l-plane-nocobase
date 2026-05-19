#!/usr/bin/env bash
set -euo pipefail

# Validate every reports/schemas/*.schema.json file parses as JSON.

ERRORS=0
FILES=0

while IFS= read -r -d '' file; do
  FILES=$((FILES + 1))
  if ! python3 -m json.tool "$file" >/dev/null 2>&1; then
    echo "INVALID JSON: $file"
    ERRORS=$((ERRORS + 1))
  fi
done < <(find reports/schemas -name "*.schema.json" -print0 2>/dev/null)

if [ "$FILES" -eq 0 ]; then
  echo "json-schemas: no schemas found"
  exit 1
fi

if [ "$ERRORS" -gt 0 ]; then
  echo "json-schemas: $ERRORS invalid out of $FILES"
  exit 1
fi

echo "json-ok"

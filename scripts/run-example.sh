#!/usr/bin/env bash
set -euo pipefail

# Run a named example file and print its content.
# Usage: bash scripts/run-example.sh <framework> <name>
# Example: bash scripts/run-example.sh plane create-workspace

FRAMEWORK="${1:-}"
NAME="${2:-}"

if [ -z "$FRAMEWORK" ] || [ -z "$NAME" ]; then
  echo "Usage: bash scripts/run-example.sh <framework> <name>"
  echo "Available frameworks: plane, nocobase, integrations"
  exit 1
fi

FILE="examples/${FRAMEWORK}/${NAME}.md"

if [ ! -f "$FILE" ]; then
  echo "Example not found: $FILE"
  echo "Available in examples/${FRAMEWORK}/:"
  ls "examples/${FRAMEWORK}/" 2>/dev/null || echo "  (none yet)"
  exit 1
fi

echo "=== Example: $FILE ==="
cat "$FILE"

#!/usr/bin/env bash
set -euo pipefail

# Validates that every required template exists in tools/templates and contains its expected sections.

TEMPLATES_DIR="tools/templates"

declare -a REQUIRED_TEMPLATES=(
  "lesson-template.md"
  "plane-lesson-template.md"
  "nocobase-lesson-template.md"
  "practice-template.md"
  "practice-template-with-tool-workflow.md"
  "example-template.md"
  "example-template-with-tool-workflow.md"
  "ontology-template.md"
  "reference-template.md"
  "stage-report-template.md"
)

ERRORS=0

for t in "${REQUIRED_TEMPLATES[@]}"; do
  file="${TEMPLATES_DIR}/${t}"
  if [ ! -f "$file" ]; then
    echo "MISSING template: $file"
    ERRORS=$((ERRORS + 1))
    continue
  fi
  # Every template should contain a References section (except stage-report-template).
  case "$t" in
    stage-report-template.md|ontology-template.md|reference-template.md) ;;
    *)
      if ! grep -q "^## References" "$file"; then
        echo "MISSING '## References' section in: $file"
        ERRORS=$((ERRORS + 1))
      fi
      ;;
  esac
done

if [ "$ERRORS" -gt 0 ]; then
  echo "templates: $ERRORS error(s)"
  exit 1
fi

echo "templates-ok"

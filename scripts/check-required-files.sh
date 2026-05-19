#!/usr/bin/env bash
set -euo pipefail

# Required top-level files.

REQUIRED=(
  STAGES.md
  CURRENT_STAGE.md
  DONE_CRITERIA.md
  MASTER_SPEC.md
  AGENT_BOOTSTRAP.md
  CHANGELOG.md
  CONTRIBUTING.md
  README.md
  TODO.md
  prompts.md
)

REQUIRED_DIRS=(
  STAGE_PROMPTS
  .learning-session
  scripts
  tools/templates
  telemetry
  dashboards
  reports/schemas
  obsidian
  concepts
  practice
  examples
  ontology
  deployment
  design-principles
  diagrams
  reflections
)

ERRORS=0

for f in "${REQUIRED[@]}"; do
  if [ ! -f "$f" ]; then
    echo "MISSING FILE: $f"
    ERRORS=$((ERRORS + 1))
  fi
done

for d in "${REQUIRED_DIRS[@]}"; do
  if [ ! -d "$d" ]; then
    echo "MISSING DIR: $d"
    ERRORS=$((ERRORS + 1))
  fi
done

if [ "$ERRORS" -gt 0 ]; then
  echo "check-required-files: $ERRORS error(s)"
  exit 1
fi

echo "ok"

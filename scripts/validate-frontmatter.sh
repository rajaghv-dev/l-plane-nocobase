#!/usr/bin/env bash
set -euo pipefail

# Validate frontmatter on every lesson, example, and ontology file (in concepts/, examples/, ontology/).
# Required: type, framework, level, stage

ERRORS=0
FILES=0
REQUIRED=(type framework level stage)

check_field() {
  local file="$1"
  local field="$2"
  if ! grep -qE "^${field}:" "$file"; then
    echo "MISSING field '${field}' in: $file"
    ERRORS=$((ERRORS + 1))
  fi
}

for root in concepts examples ontology; do
  while IFS= read -r -d '' file; do
    case "$(basename "$file")" in
      .gitkeep|README.md) continue ;;
    esac
    FILES=$((FILES + 1))
    for f in "${REQUIRED[@]}"; do check_field "$file" "$f"; done
  done < <(find "$root" -name "*.md" -not -name ".gitkeep" -print0 2>/dev/null)
done

if [ "$FILES" -eq 0 ]; then
  echo "frontmatter: no files to check — ok"
  exit 0
fi

if [ "$ERRORS" -gt 0 ]; then
  echo "frontmatter: $ERRORS error(s) in $FILES file(s)"
  exit 1
fi

echo "frontmatter: $FILES file(s) ok"

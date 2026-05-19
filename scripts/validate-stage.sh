#!/usr/bin/env bash
set -euo pipefail

# Top-level stage validator.

bash scripts/check-required-files.sh
bash scripts/validate-json-schemas.sh
bash scripts/validate-practice-structure.sh
bash scripts/validate-templates.sh
bash scripts/validate-frontmatter.sh
echo stage-ok

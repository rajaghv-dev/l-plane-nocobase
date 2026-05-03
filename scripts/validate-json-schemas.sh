#!/usr/bin/env bash
set -euo pipefail
python3 -m json.tool reports/schemas/validation-report.schema.json >/dev/null
echo json-ok

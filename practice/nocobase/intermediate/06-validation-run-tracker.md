---
type: practice
framework: nocobase
level: intermediate
stage: 7
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — `validation_runs` Collection

## Goal
Stand up `validation_runs` and have local + CI runs write into it.

## Framework
NocoBase

## Level
Intermediate

## Concept
See `concepts/nocobase/intermediate/06-validation-run-tracker.md`.

## Setup
- Schema: `reports/schemas/validation-report.schema.json`.
- Local scripts can `curl` NocoBase API.

## Exercise
- **Goal:** Every `scripts/validate-*.sh` run inserts a `validation_runs` row.
- **First-principles question:** Why both Grafana metric and NocoBase row?
- **Action:**
  1. Create `validation_runs` collection.
  2. Wrap `validate-stage.sh` with a Bash wrapper that POSTs start + end rows.
  3. CI workflow uses the same wrapper.
  4. Failed runs additionally create a `repair` Plane issue.
- **Expected result:** Visible row per run; failed runs trigger Plane repair tickets.
- **Validation check:** row count matches CI build count for the week.
- **Common error:** wrapper swallows the exit code.
- **Fix:** preserve original exit code: `EXIT=$?; <post>; exit $EXIT`.
- **Telemetry event:** `validation_passed/failed`.
- **Ontology note:** validation is a closed event with optional failures array.
- **Agent/API angle:** agent runs the wrapper directly; never the raw script.
- **Domain example:** software-delivery — CI gate.
- **What this teaches:** observability requires wrapping.
- **Where this applies in production:** every CI pipeline.

## Tool workflow

### NocoBase
- `validation_runs` collection.

### Plane
- Auto-created `kind/repair` issues.

### Git/GitHub
- CI uses wrapper.

### VS Code
- Tasks use wrapper.

### Obsidian
- Unvalidated dashboards.

### Grafana
- `delivery-validation-health`.

### Telemetry
- `validation_*`, `repair_event`.

### Coding agent
- Wrapper-only.

## Troubleshooting
- Missing repair issue → check workflow trigger condition.

## References
- NocoBase Workflow — https://docs.nocobase.com/handbook/workflow — overview

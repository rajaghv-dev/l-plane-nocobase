---
type: practice
framework: integration
level: intermediate
stage: 9
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
risky_actions: false
---

# Lab — Failure → Repair Cycle Telemetry

## Goal
Force a validation failure; observe `validation_failed`, the auto-created repair issue, and the resulting `repair_event`.

## Framework
Integration

## Level
Intermediate

## Concept
- `examples/integrations/02-git-validation-loop.md`
- `telemetry/event-taxonomy.md`

## Setup
- All Stage 8 integrations running.

## Exercise
- **Goal:** End-to-end failure → repair loop observed.
- **First-principles question:** What if the repair event never fires?
- **Action:**
  1. Temporarily break a practice file (remove a required frontmatter field).
  2. Run `bash scripts/validate-stage.sh` → expect failure.
  3. CI/wrapper posts `validation_failed`; auto-creates Plane `kind/repair` issue.
  4. Fix the file; close repair issue; emit `repair_event`.
- **Expected result:** dashboard `delivery-failure-repair` shows the loop end-to-end.
- **Validation check:** MTTR < 1 hour (lab target).
- **Common error:** repair event missing the original failure event id.
- **Fix:** include `attributes.failure_event_id` in `repair_event`.
- **Telemetry event:** `validation_failed`, `repair_event`.
- **Ontology note:** repair links to failure 1:1.
- **Agent/API angle:** agent both fails and repairs; both emit.
- **Domain example:** software-delivery — incident drill.
- **What this teaches:** failure is data; lossless is the goal.
- **Where this applies in production:** every incident response.

## Tool workflow

### Telemetry
- `validation_failed` + `repair_event`.

### Plane
- Repair issue lifecycle.

### NocoBase
- `validation_runs` + `audit_events`.

### Git/GitHub
- Commit fix.

### Grafana
- `delivery-failure-repair`.

### Obsidian
- Reflection.

### VS Code
- Tasks.

### Coding agent
- Drives both halves.

## Troubleshooting
- Repair issue lacks failure id → fix wrapper.

## References
- Google SRE Book — Postmortem culture — https://sre.google/books/ — concept

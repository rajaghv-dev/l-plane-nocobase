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
---

# Lab — Join Plane, Git, and NocoBase by correlation_id

## Goal
For one issue, prove a single `correlation_id` joins the Plane issue, the Git commit, and the NocoBase audit row.

## Framework
Integration

## Level
Intermediate

## Concept
- `telemetry/tracing-model.md`
- `telemetry/event-taxonomy.md`

## Setup
- Plane project + issue id `LRN-NN`.
- Repo with a commit referencing `LRN-NN`.
- NocoBase `audit_events` row for the issue.

## Exercise
- **Goal:** Single query in each system filters to the same `correlation_id`.
- **First-principles question:** What's the minimum field set required for joinability?
- **Action:**
  1. Set `CORRELATION_ID=LRN-NN`.
  2. Plane: comment contains `correlation_id`.
  3. Git: commit footer `correlation_id: LRN-NN`.
  4. NocoBase: row `audit_events.correlation_id = LRN-NN`.
  5. Run a Bash query to assert all three are present (or at least Plane + NocoBase via APIs).
- **Expected result:** zero mismatches in three queries.
- **Validation check:** assertion script exits 0.
- **Common error:** Plane comment missing the id.
- **Fix:** commit-msg hook + PR template enforce it.
- **Telemetry event:** `audit_event` referencing `correlation_id`.
- **Ontology note:** correlation_id is the *join key*.
- **Agent/API angle:** agent must read it from the planning boundary and propagate.
- **Domain example:** software-delivery — auditability across systems.
- **What this teaches:** join keys are infrastructure.
- **Where this applies in production:** every distributed system.

## Tool workflow

### Plane
- Comment + label.

### Git/GitHub
- Commit footer + PR template.

### NocoBase
- `audit_events` filter.

### VS Code
- REST Client to query each.

### Obsidian
- Note records the cross-link.

### Grafana
- Filter by `correlation_id`.

### Telemetry
- `audit_event`.

### Coding agent
- Propagates id.

## Troubleshooting
- Missing in one system → backfill.

## References
- W3C Trace Context — https://www.w3.org/TR/trace-context/ — reference

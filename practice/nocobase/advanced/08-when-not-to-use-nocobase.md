---
type: practice
framework: nocobase
level: advanced
stage: 12
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Identify a "Split-Out" Candidate

## Goal
Find one collection / workflow that should *leave* NocoBase; design the split.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/08-when-not-to-use-nocobase.md`.

## Setup
- Mature NocoBase instance.

## Exercise
- **Goal:** Pick one candidate (e.g., high-volume telemetry → ClickHouse).
- **First-principles question:** What two signals indicate it's time to split?
- **Action:**
  1. Audit collections by row count + write rate + query latency.
  2. Identify the worst-fit.
  3. Design split: target system, migration plan, dual-write window, cut-over.
  4. Open Plane `kind/feature` issue with the design.
- **Expected result:** Documented design + Plane epic.
- **Validation check:** dual-write window has rollback path.
- **Common error:** moving without dual-write.
- **Fix:** dual-write with sampling, then cut.
- **Telemetry event:** `audit_event.category=architecture_decision`.
- **Ontology note:** `SplitProposal` is a domain entity.
- **Agent/API angle:** agent proposes; humans approve.
- **Domain example:** software-delivery — architecture evolution.
- **What this teaches:** know your tool boundaries.
- **Where this applies in production:** every growing system.

## Tool workflow

### NocoBase
- DB / collection audit.

### Plane
- Architecture epic.

### Git/GitHub
- ADR (Architecture Decision Record).

### VS Code
- ADR markdown.

### Obsidian
- Decision page.

### Grafana
- Row count panel triggers the decision.

### Telemetry
- `audit_event`.

### Coding agent
- Proposes.

## Troubleshooting
- "Looks fine" → push the load test.

## References
- ADR Examples — https://adr.github.io/ — concept

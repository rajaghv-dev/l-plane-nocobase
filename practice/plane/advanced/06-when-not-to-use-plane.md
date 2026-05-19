---
type: practice
framework: plane
level: advanced
stage: 11
domain: project-tracking
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Audit Plane for Misuse

## Goal
Identify three work types currently in Plane that belong elsewhere; migrate one.

## Framework
Plane

## Level
Advanced

## Concept
See `concepts/plane/advanced/06-when-not-to-use-plane.md`.

## Setup
- Mature Plane project with ≥ 50 issues across types.

## Exercise
- **Goal:** Three misuse cases documented; one migrated out.
- **First-principles question:** What test confirms an issue belongs in Plane?
- **Action:**
  1. Audit labels and content; mark candidates `misfit/<dest>`.
  2. Pick one (e.g., long-form RFCs); migrate to Obsidian.
  3. Add a `do not use Plane for X` line to the team handbook.
- **Expected result:** Plane lighter; new home defined.
- **Validation check:** count of `misfit/` labels ≥ 3.
- **Common error:** migrating without closing the Plane source.
- **Fix:** close source with comment referencing new location.
- **Telemetry event:** `audit_event.category=tool_boundary_change`.
- **Ontology note:** tool boundary is a first-class decision.
- **Agent/API angle:** agent surfaces misfit candidates.
- **Domain example:** project-tracking — boundary hygiene.
- **What this teaches:** tools are best when narrow.
- **Where this applies in production:** every multi-tool org.

## Tool workflow

### Plane
- Audit labels.

### Obsidian
- New home for RFCs.

### NocoBase
- Misfit tracker.

### Git/GitHub
- Commit handbook update.

### VS Code
- Edit handbook.

### Grafana
- Panel of misfit count.

### Telemetry
- `audit_event`.

### Coding agent
- Surfaces candidates.

## Troubleshooting
- Resistance to migration → keep source linked for 30 days, then archive.

## References
- The Tool-Stack Operating Model — `docs/tool-stack-operating-model.md`

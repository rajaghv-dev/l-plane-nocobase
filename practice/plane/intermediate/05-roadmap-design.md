---
type: practice
framework: plane
level: intermediate
stage: 6
domain: project-tracking
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Draft the 6-Cycle Roadmap

## Goal
Lay out the next six cycles × current modules with confidence and dependencies.

## Framework
Plane

## Level
Intermediate

## Concept
See `concepts/plane/intermediate/05-roadmap-design.md`.

## Setup
- Project `LRN` with at least three modules (e.g., `Telemetry Integration`, `Plane Beginner`, `NocoBase Beginner`).

## Exercise
- **Goal:** A 6-column gantt with explicit confidence per cell.
- **First-principles question:** Which cells are *bets* and which are *commitments*?
- **Action:**
  1. Open project gantt.
  2. Lay out modules across cycles.
  3. Annotate each cell with confidence (`low/med/high`) in the issue description.
  4. Add explicit dependency edges via parent/sub-issue.
  5. Export snapshot to `reports/roadmap-snapshots/<date>.md`.
- **Expected result:** dependencies + confidence visible in a single view.
- **Validation check:** weekly review — confidence labels updated; blocked cells documented.
- **Common error:** all cells `high` — overconfidence.
- **Fix:** force at least 30 % of cells `low/med`.
- **Telemetry event:** `audit_event.category=roadmap_revision`.
- **Ontology note:** Roadmap `Cell = (Module, Cycle, Confidence)`.
- **Agent/API angle:** agent reads next-ready cell to plan its scope.
- **Domain example:** project-tracking — quarterly plan.
- **What this teaches:** explicit uncertainty is a planning superpower.
- **Where this applies in production:** every multi-quarter plan.

## Tool workflow

### Plane
- Gantt view.

### Git/GitHub
- Snapshot file in repo.

### NocoBase
- `roadmap_revisions` collection.

### VS Code
- Markdown roadmap export.

### Obsidian
- Roadmap snapshot.

### Grafana
- Delivered vs. planned panel.

### Telemetry
- `audit_event`.

### Coding agent
- Reads next-ready cell.

## Troubleshooting
- Gantt cluttered → archive completed modules to keep it readable.

## References
- Plane Modules — https://docs.plane.so/core-concepts/modules/modules-overview — overview

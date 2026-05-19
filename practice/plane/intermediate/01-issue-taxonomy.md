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

# Practice — Standardize the Label Set

## Goal
Define and enforce a controlled label set across `axis/value` pairs.

## Framework
Plane

## Level
Intermediate

## Concept
See `concepts/plane/intermediate/01-issue-taxonomy.md`.

## Setup
- Project `LRN` from Stage 4.
- API token with `update_label` permission.

## Exercise
- **Goal:** Active labels: `kind/lesson`, `kind/practice`, `kind/doubt`, `kind/repair`, `kind/agent-task`, `kind/reflection`; `domain/office`, `domain/compliance`, `domain/agent-operations`, …; `stage/04` … `stage/17`.
- **First-principles question:** What's the cost of one ambiguous label across 100 issues?
- **Action:**
  1. Audit existing labels; archive or rename to `axis/value`.
  2. Document the dictionary in `obsidian/domains/agent-operations.md` (or new label-inventory page).
  3. Add a PR check or webhook that warns on undefined labels.
- **Expected result:** All open issues use the new label scheme.
- **Validation check:** `Stuck` view + `Mine` view still work.
- **Common error:** double-tagging across axes — looks like noise.
- **Fix:** allow only one value per axis (enforce in the webhook).
- **Telemetry event:** `audit_event.category=label_change`.
- **Ontology note:** label = (axis, value) tuple.
- **Agent/API angle:** agent picks tasks by `kind/agent-task` AND `stage/<current>`.
- **Domain example:** project-tracking — multi-team labels.
- **What this teaches:** taxonomy clarity ≫ verbosity.
- **Where this applies in production:** every label-driven workflow.

## Tool workflow

### Plane
- Project settings → Labels.

### Git/GitHub
- PR description references issue + labels.

### NocoBase
- `labels` collection mirrors Plane.

### VS Code
- Snippet: standard PR template body.

### Obsidian
- Label inventory note.

### Grafana
- Label distribution panel.

### Telemetry
- `audit_event` for retag.

### Coding agent
- Read `labels`; refuse if undefined.

## Troubleshooting
- Old labels still referenced — sweep via API list.

## References
- Plane Labels — https://docs.plane.so/core-concepts/issues/issues-overview — overview

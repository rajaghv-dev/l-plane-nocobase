---
type: practice
framework: plane
level: advanced
stage: 11
domain: compliance
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Tighten Workspace Roles

## Goal
Audit your workspace, downgrade unused admins, rotate tokens, document a quarterly review.

## Framework
Plane

## Level
Advanced

## Concept
See `concepts/plane/advanced/03-permissions-governance.md`.

## Setup
- Workspace with > 1 member.

## Exercise
- **Goal:** Every member's role justified; every token has a rotation date.
- **First-principles question:** Who can lock you out if compromised?
- **Action:**
  1. Export member list via API.
  2. Identify admin-but-not-needed.
  3. Downgrade roles.
  4. Rotate API tokens; store rotation date in NocoBase `tokens` collection.
  5. Add an Obsidian quarterly-review checklist.
- **Expected result:** less admins; fewer tokens; one ledger.
- **Validation check:** report — actor → role → last reviewed.
- **Common error:** rotating tokens breaks integrations not in inventory.
- **Fix:** inventory first; rotate after.
- **Telemetry event:** `audit_event.category=member_change` / `token_rotation`.
- **Ontology note:** `Member`, `Role`, `Token`.
- **Agent/API angle:** agent uses scoped, dated tokens.
- **Domain example:** compliance — quarterly access review.
- **What this teaches:** governance as a quarterly habit.
- **Where this applies in production:** every multi-team org.

## Tool workflow

### Plane
- Member + token mgmt.

### NocoBase
- `tokens`, `members` collections.

### Git/GitHub
- Org-level access review aligned.

### VS Code
- Snippet inventory script.

### Obsidian
- Quarterly review template.

### Grafana
- Token age panel.

### Telemetry
- `audit_event`.

### Coding agent
- Scoped tokens only.

## Troubleshooting
- Token rotation breaks integration → re-inventory and re-rotate.

## References
- Plane Members — https://docs.plane.so/ — overview

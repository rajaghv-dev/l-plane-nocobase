---
type: example
framework: plane
level: intermediate
stage: 13
domain: office
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Example — Office Team Onboarding (Plane)

## Domain story
A new operations teammate joins. Plane drives day-1 through day-30 onboarding: orientation, access, training tasks, weekly check-ins. No PII, no real names.

## Framework
Plane

## Level
Intermediate

## Concepts covered
- Project + module per cohort
- Cycles per week
- Labels `phase/{d1,d7,d30}`, `kind/training`, `kind/access`

## Files
- This file only (Plane data lives in Plane).

## How to run
```bash
bash scripts/run-example.sh plane office-team-onboarding
```

## How to validate
- Module `Onboarding — Cohort <N>` exists.
- Three cycles `Week 1/2/4` planned.
- Issues labeled by phase.
- Weekly burndown visible.

## Telemetry
- `audit_event` on issue state change
- `stage_started/completed` per cycle

## Ontology map
- Entities: `Cohort`, `OnboardingTask`, `AccessRequest`, `Evidence`
- Invariants: `AccessRequest` requires approval.

## Agent/API angle
Agent ensures every access request links to an approval; pings owners for stale ones.

## Production-learning workflow
Plane plans → NocoBase access workflow → Grafana stale-request panel.

## Tool workflow

### Plane
- Onboarding module + cycles.

### NocoBase
- `onboarding_tasks` + `access_requests` collections.

### Git/GitHub
- Issue templates for access patterns.

### VS Code
- Snippets for ticket bodies.

### Obsidian
- Cohort reflection.

### Grafana
- Burndown + stale-request panel.

### Telemetry
- `audit_event`, `approval_*`.

### Coding agent
- Stale-request reminder bot.

## References
- Atlassian Onboarding Checklists — public examples — concept inspiration

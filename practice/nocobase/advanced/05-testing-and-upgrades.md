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

# Practice — CI Matrix for Plugin Versions

## Goal
Build a CI matrix that installs your plugin on the previous and current NocoBase versions; runs unit + integration + upgrade tests.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/05-testing-and-upgrades.md`.

## Setup
- GitHub Actions enabled.
- Docker available in CI.

## Exercise
- **Goal:** Three jobs green: unit, integration, upgrade.
- **First-principles question:** Where does the upgrade job catch what integration doesn't?
- **Action:**
  1. `unit` — pure handlers.
  2. `integration` — Docker Postgres + NocoBase current; run end-to-end.
  3. `upgrade` — install previous NocoBase, install plugin, then upgrade NocoBase; verify state.
  4. Use real DB, never mocks.
- **Expected result:** all three pass on PR.
- **Validation check:** PR is gated on green; CI duration < 15 min.
- **Common error:** caching DB state across jobs.
- **Fix:** fresh DB volume per job.
- **Telemetry event:** `validation_*` per job.
- **Ontology note:** test = contract.
- **Agent/API angle:** agent ships PR; CI gates.
- **Domain example:** software-delivery — change safety.
- **What this teaches:** real > mocked.
- **Where this applies in production:** every shipped change.

## Tool workflow

### Git/GitHub
- Actions matrix.

### NocoBase
- Plugin.

### Plane
- Feature ticket.

### VS Code
- Local equivalent script.

### Obsidian
- Test plan.

### Grafana
- CI dashboards.

### Telemetry
- `validation_*`.

### Coding agent
- Test-first.

## Troubleshooting
- Flaky upgrade → fix the ordering, not the test.

## References
- GitHub Actions Matrix — https://docs.github.com/actions — reference

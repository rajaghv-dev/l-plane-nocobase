---
type: lesson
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

# Testing and Upgrades

Framework: NocoBase
Level: Advanced

## One-line intuition
Plugins ship with unit + integration tests; upgrades pass against real, not mocked, DB.

## Why this exists
Mocked tests pass while real upgrades fail. The cost is incidents.

## First-principles explanation
- Unit tests: pure handlers
- Integration tests: real Postgres in CI (Docker)
- E2E: spin NocoBase + run plugin end-to-end
- Upgrade tests: install old version, then upgrade to new

## Micro-concepts
- test fixtures
- snapshot vs. assertion tests
- contract tests (OpenAPI)

## UI view
N/A.

## API / automation view
- `jest` / `vitest`
- CI matrix across NocoBase versions

## Workflow view
- PR opened → CI runs unit + integration + upgrade
- Merge gated on green

## Telemetry view
- `validation_*` events
- panel `delivery-validation-health`

## Critical thinking
- When does an "integration test" hide a bug because the data is too clean?
- When are upgrade tests redundant?
- What's your acceptable upgrade downtime?

## Systems thinking
Tests are part of the *contract* a plugin gives to operators.

## Agent/API perspective
Agent writes tests *first* (contract). Then implementation.

## Ontology perspective
- Entities: `Test`, `Fixture`, `CIRun`, `Contract`
- Invariants: every endpoint has a contract test

## Practice session
See `practice/nocobase/advanced/05-testing-and-upgrades.md`.

## Tool workflow
- Git/GitHub: CI matrix
- NocoBase: plugin
- VS Code: test runner
- Plane: feature + repair tickets
- Obsidian: test plan
- Grafana: CI dashboards
- Telemetry: `validation_*`
- Coding agent: test-first

## References
- Vitest — https://vitest.dev/ — runner
- NocoBase Dev — https://docs.nocobase.com/development — official

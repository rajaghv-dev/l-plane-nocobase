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

# Custom API Endpoints

Framework: NocoBase
Level: Advanced

## One-line intuition
Register a resource + actions to expose domain-specific endpoints with the same auth/ACL stack.

## Why this exists
Stock CRUD isn't enough for orchestration, aggregation, or workflow control.

## First-principles explanation
- `app.resource({ name: 'agent-runs' })`
- `app.actions({ 'agent-runs:start': handler, 'agent-runs:complete': handler })`
- ACL via `app.acl.allow(role, action)`
- Validation via `joi`/`zod`

## Micro-concepts
- middleware order
- error envelope
- transaction handling

## UI view
None (or block calls the action).

## API / automation view
- `/api/agent-runs:start`, `/api/agent-runs:complete`

## Workflow view
Custom endpoints can be called as `http` step inside a workflow.

## Telemetry view
- per-endpoint latency histogram
- error rate per endpoint

## Critical thinking
- When does a custom endpoint beat a workflow?
- How do you keep backwards compatibility?
- What's the test pyramid here?

## Systems thinking
Custom endpoints are NocoBase's *programmable* surface; they make agents first-class.

## Agent/API perspective
Agent designs the contract first (OpenAPI), implements, tests, documents.

## Ontology perspective
- Entities: `Endpoint`, `Action`, `Handler`
- Invariants: every endpoint has a schema-validated request + response

## Practice session
See `practice/nocobase/advanced/02-custom-api-endpoints.md`.

## Tool workflow
- NocoBase: plugin code
- Git/GitHub: repo per plugin
- Plane: feature issues
- VS Code: tests
- Obsidian: API design notes
- Grafana: endpoint panel
- Telemetry: full set
- Coding agent: designs + ships

## References
- NocoBase Resources & Actions — https://docs.nocobase.com/development — official

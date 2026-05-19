---
type: lesson
framework: nocobase
level: intermediate
stage: 7
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# NocoBase API-First Use

Framework: NocoBase
Level: Intermediate

## One-line intuition
Every UI action has an API equivalent; design API-first so agents and integrations are first-class.

## Why this exists
If your API trails your UI, agents and external systems are second-class users.

## First-principles explanation
- REST endpoints auto-generated per collection
- `?filter[]=`, `?fields=`, `?appends=`, `?sort=`, `?paginate=` query language
- POST/PUT/DELETE follow same shape

## Micro-concepts
- bulk operations: `:bulkCreate`, `:bulkUpdate`
- transactions: best-effort per request
- rate limits + retry semantics

## UI view
N/A — but the UI tracks API calls (open dev tools to learn).

## API / automation view
- `/api/<collection>:<action>?<filter>`
- Auth: token in `Authorization: Bearer <token>`

## Workflow view
HTTP node + code node both speak the same API.

## Telemetry view
- `api_call_started`, `api_call_completed`, `api_call_failed`
- latency histogram per endpoint

## Critical thinking
- When does API surface area get too large?
- How do you handle backwards-compatible breaking changes?
- When is a custom plugin endpoint better than a stock CRUD route?

## Systems thinking
API is the *programmable* face; UI is the *human* face. Both must align.

## Agent/API perspective
Agents should *never* mock the API; always call a sandbox NocoBase. This is also enforced by `feedback-database-testing` style rules.

## Ontology perspective
- Entities: `Endpoint`, `Action`, `Filter`
- Invariants: any UI action ⇔ at least one API equivalent

## Practice session
See `practice/nocobase/intermediate/04-api-first.md`.

## Tool workflow
- NocoBase: API tokens
- Plane: API tasks
- Git/GitHub: API test repo
- VS Code: REST Client extension
- Obsidian: endpoint reference
- Grafana: `api-call` panel
- Telemetry: `api_call_*`
- Coding agent: real API only

## References
- NocoBase API — https://docs.nocobase.com/handbook/data-source-main — reference

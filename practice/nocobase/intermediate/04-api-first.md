---
type: practice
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

# Practice — Drive NocoBase from the API

## Goal
Recreate the `tasks` workflow purely via API: create, filter, paginate, bulk-update, delete.

## Framework
NocoBase

## Level
Intermediate

## Concept
See `concepts/nocobase/intermediate/04-api-first.md`.

## Setup
- API token with `agent-task-writer` role from Stage 5.

## Exercise
- **Goal:** End-to-end CRUD via API + filter and bulk operations.
- **First-principles question:** What does the API expose that the UI hides?
- **Action:**
  1. POST `/api/tasks:create` 5 rows.
  2. GET `?filter[status][$eq]=todo&fields=id,title,status`.
  3. `:bulkUpdate` to set `status=done` for owner X.
  4. GET `?paginate=true&page=1&pageSize=2`.
  5. `:destroy` one row.
- **Expected result:** API responses match expected counts.
- **Validation check:** time histogram for each call < 100ms locally.
- **Common error:** filter shape mismatched (`$eq` vs. `eq`).
- **Fix:** use NocoBase filter syntax precisely.
- **Telemetry event:** `api_call_*` with `service=nocobase`.
- **Ontology note:** API is the canonical surface.
- **Agent/API angle:** every agent path mirrors these calls.
- **Domain example:** software-delivery — programmatic task management.
- **What this teaches:** UI ⊆ API; treat API as primary.
- **Where this applies in production:** every integration.

## Tool workflow

### NocoBase
- N/A — API only.

### Plane
- Issue documenting the API tour.

### Git/GitHub
- Commit a `.http` file with REST Client requests.

### VS Code
- REST Client extension.

### Obsidian
- Endpoint cheatsheet.

### Grafana
- `api-call` latency panel.

### Telemetry
- `api_call_*`.

### Coding agent
- Real API only.

## Troubleshooting
- 429 rate limit → back-off; check plugin config.

## References
- NocoBase API — https://docs.nocobase.com/handbook/data-source-main — reference

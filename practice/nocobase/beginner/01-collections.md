---
type: practice
framework: nocobase
level: beginner
stage: 5
domain: office
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Build the `tasks` Collection

## Goal
Create a `tasks` collection with the minimum useful field set and read it via the API.

## Framework
NocoBase

## Level
Beginner

## Concept
See `concepts/nocobase/beginner/01-collections.md`.

## Setup
- NocoBase running locally (Docker) or self-host.
- Admin login.
- API token created via `Plugins → API Keys` with role `member`.

## Exercise
- **Goal:** Collection `tasks` exists with `title` (string, required), `status` (single-select), `due_date` (date), `owner` (relation to `users`).
- **First-principles question:** Why must `title` be required for this domain?
- **Action:**
  1. Admin → Collections → New collection `tasks`.
  2. Add fields above.
  3. Create one task via UI.
  4. `curl -H "Authorization: Bearer $NOCO_TOKEN" "$NOCO_BASE/api/tasks:list"`.
- **Expected result:** API returns the task you created.
- **Validation check:** the row has `id`, `createdAt`, `updatedAt` system fields populated.
- **Common error:** API returns 403 — token role lacks `view` on `tasks`.
- **Fix:** grant `view` to `member` role on `tasks`.
- **Telemetry event:** `audit_event` `{category: schema_change, collection: tasks}`.
- **Ontology note:** `Task` is your first business entity in this kit.
- **Agent/API angle:** plan a `tasks:create` call by an agent — it will need `create` permission.
- **Domain example:** office team — daily task list.
- **What this teaches:** schema first, then UI and API for free.
- **Where this applies in production:** any internal admin tool.

## Tool workflow

### Git/GitHub
- Commit the exported `tasks.collection.json` (admin → export).

### Plane
- Issue `LRN-NOCO-01` linking to this practice.

### NocoBase
- Admin → Collections.

### VS Code
- Open exported JSON; review fields.

### Obsidian
- `obsidian/ontology/nocobase/tasks.md` describing the entity.

### Grafana
- Add Postgres datasource panel: row count of `tasks`.

### Telemetry
- `audit_event` from the schema change.

### Coding agent
- Provision `agent-task-writer` role with create+update on `tasks`.

## Troubleshooting
- API 401: token expired.
- 403: role missing the action.

## References
- NocoBase Collections — https://docs.nocobase.com/handbook/collections — overview

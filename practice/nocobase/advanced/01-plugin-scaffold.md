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

# Practice — Scaffold a Plugin

## Goal
Generate a `learning-doubts` plugin that registers a `doubts` collection and a `doubts:open` action.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/01-plugin-scaffold.md`.

## Setup
- NocoBase dev environment (`yarn create nocobase-app my-app`).
- Node 18+.

## Exercise
- **Goal:** Enable the plugin; create a doubt via `/api/doubts:create` and `/api/doubts:open` custom action.
- **First-principles question:** what's the contract between `Plugin.load()` and the DB?
- **Action:**
  1. `yarn nocobase create-plugin learning-doubts`.
  2. In `server/plugin.ts`, register `doubts` collection per `reports/schemas/learning-doubts.schema.json`.
  3. Register `doubts:open` action; allow on `member` role.
  4. Build + enable plugin: `yarn nocobase pm enable learning-doubts`.
  5. POST to `/api/doubts:open`.
- **Expected result:** Row created; action returns 200.
- **Validation check:** integration test passes; plugin enable emits `audit_event.category=plugin_lifecycle`.
- **Common error:** missing ACL → 403.
- **Fix:** `app.acl.allow('member', 'doubts:open')`.
- **Telemetry event:** `audit_event` on enable.
- **Ontology note:** plugin = code + schema + ACL.
- **Agent/API angle:** agent ships PR with tests.
- **Domain example:** software-delivery — internal feature shipped.
- **What this teaches:** end-to-end plugin lifecycle.
- **Where this applies in production:** every custom feature.

## Tool workflow

### NocoBase
- Plugin manager.

### Git/GitHub
- Plugin repo.

### Plane
- Feature issue.

### VS Code
- TS dev.

### Obsidian
- Plugin design note.

### Grafana
- Plugin metrics panel.

### Telemetry
- `audit_event`.

### Coding agent
- Author + tester.

## Troubleshooting
- Plugin not visible after build → check `nocobase.json` registration.

## References
- NocoBase Plugin Dev — https://docs.nocobase.com/development/your-fisrt-plugin — official

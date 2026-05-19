---
type: lesson
framework: nocobase
level: beginner
stage: 5
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Self-Hosted Mental Model

Framework: NocoBase
Level: Beginner

## One-line intuition
NocoBase is a NodeJS app + Postgres + storage; treat it like any service you operate.

## Why this exists
Cloud convenience hides operational reality. Self-host forces you to learn the dependency surface.

## First-principles explanation
- Process: Node app
- Storage: Postgres or MySQL (default Postgres)
- File storage: local or S3
- Config: env vars (`.env`)
- Plugins: hot-loadable; ship features

## Micro-concepts
- application, plugin manager, command line (`yarn nocobase`)
- migrations, seeders
- backup / restore strategy

## UI view
Admin → Settings → System → Plugins.

## API / automation view
- Admin endpoints under `/api/__`-prefixed routes.
- CLI: `yarn nocobase upgrade`, `yarn nocobase pm enable <plugin>`.

## Workflow view
Operational workflows: backup, restore, upgrade, plugin enable/disable.

## Telemetry view
- Process metrics (CPU, RSS) via OS exporter
- Postgres metrics via postgres exporter
- App emits its own `audit_event` for plugin/role/collection changes

## Critical thinking
- Where will the first prod incident come from? (Likely DB or storage migration.)
- Which features should be locked behind a tested staging env?
- When is cloud-managed cheaper than self-hosting?

## Systems thinking
NocoBase is one of many services in your cockpit. Treat its host, DB, and storage as separate failure domains.

## Agent/API perspective
For dev, the agent can live on the same host. For prod, agent must call through an HTTP layer with role-scoped tokens.

## Ontology perspective
- Entity: `Application`, `Plugin`, `Database`, `Storage`
- Failure modes: DB lock, disk full, plugin crash on enable

## Practice session
See `practice/nocobase/beginner/07-self-hosted-mental-model.md`.

## Tool workflow
- VS Code: `.env` template
- Git/GitHub: `nocobase/` infra config in repo
- Plane: ops tickets
- NocoBase: plugin enable/disable
- Obsidian: ops runbook
- Grafana: app + DB dashboards
- Telemetry: app + infra metrics
- Coding agent: ops-aware, never destructive without approval

## References
- NocoBase Deployment — https://docs.nocobase.com/welcome/getting-started/installation — official

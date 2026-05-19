---
type: practice
framework: nocobase
level: beginner
stage: 5
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
risky_actions: false
---

# Practice — Run NocoBase Locally

## Goal
Boot NocoBase on your machine with Postgres, enable one plugin, and capture process + DB metrics.

## Framework
NocoBase

## Level
Beginner

## Concept
See `concepts/nocobase/beginner/07-self-hosted-mental-model.md`.

## Setup
- Docker + Docker Compose installed.
- `.env` file with DB creds (template in `deployment/local-dev-setup.md`).

## Exercise
- **Goal:** NocoBase reachable at `http://localhost:13000` with `audit-events` and `workflow` plugins enabled.
- **First-principles question:** What three things must always be up for NocoBase to function?
- **Action:**
  1. `docker compose up -d` per `deployment/local-dev-setup.md`.
  2. Login, enable plugins.
  3. Verify Postgres reachable: `docker exec -it noco-postgres psql -c '\l'`.
  4. Tail app logs: `docker logs -f noco-app`.
  5. Add a Grafana dashboard panel for process RSS (node exporter).
- **Expected result:** UI loads; logs are JSON; one panel shows a green metric.
- **Validation check:** `docker compose ps` shows healthy for app + postgres.
- **Common error:** port collision on 13000.
- **Fix:** set `APP_PORT` in `.env`.
- **Telemetry event:** app `audit_event` on plugin enable.
- **Ontology note:** `Application`, `Plugin`, `Database` form the runtime surface.
- **Agent/API angle:** local agent uses HTTP only — no DB direct writes.
- **Domain example:** software-delivery — local dev parity with prod.
- **What this teaches:** dependency surface visibility.
- **Where this applies in production:** every self-hosted operation.

## Tool workflow

### Git/GitHub
- Commit `docker-compose.yml`, `.env.example`.

### Plane
- Ops ticket for upgrade later.

### NocoBase
- Plugin manager.

### VS Code
- Tasks: `docker compose up`.

### Obsidian
- Local-ops runbook.

### Grafana
- Process + DB panels.

### Telemetry
- App + infra metrics.

### Coding agent
- Read-only ops queries only.

## Troubleshooting
- DB locked: check pending migrations; never restart mid-migration.

## References
- NocoBase Install — https://docs.nocobase.com/welcome/getting-started/installation — official

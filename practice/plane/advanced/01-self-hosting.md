---
type: practice
framework: plane
level: advanced
stage: 11
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
risky_actions: true
---

# Practice — Boot Plane Self-Hosted Locally

## Goal
Run Plane locally via Docker Compose with Postgres, Redis, and MinIO.

## Framework
Plane

## Level
Advanced

## Concept
See `concepts/plane/advanced/01-self-hosting.md`.

## Setup
- Docker + Docker Compose.
- 4 GB RAM free; 5 GB disk.
- Repo cloned.

## Exercise
- **Goal:** Plane API + web reachable; admin user created; one workspace `lrn`.
- **First-principles question:** which three services must be up to serve a single API call?
- **Action:**
  1. Follow `docs/tool-stack-operating-model.md` operational footprint section.
  2. `docker compose up -d` against Plane's official compose file.
  3. Run migrations: `docker compose exec api python manage.py migrate`.
  4. Create admin via shell or env vars.
  5. Verify `/healthz` returns 200 for api, web, worker.
- **Expected result:** `http://localhost/` shows Plane login.
- **Validation check:** `docker compose ps` shows healthy.
- **Common error:** port collision.
- **Fix:** override host ports in compose.
- **Telemetry event:** `deployment_event.category=plane_boot`.
- **Ontology note:** `Service`, `Process`, `Volume`.
- **Agent/API angle:** agent uses HTTP only.
- **Domain example:** software-delivery — local parity.
- **What this teaches:** dependency surface visibility.
- **Where this applies in production:** every self-hosted deploy.

## Tool workflow

### Git/GitHub
- `infra/plane/docker-compose.yml`.

### Plane
- N/A (it's the subject).

### NocoBase
- `deployments` audit row.

### VS Code
- Compose task.

### Obsidian
- Local-ops runbook.

### Grafana
- Process panels.

### Telemetry
- `deployment_event`.

### Coding agent
- Read-only ops only.

## Troubleshooting
- Migrations fail → wait for DB readiness; retry.

## References
- Plane Self-Hosting — https://docs.plane.so/self-hosting/ — official

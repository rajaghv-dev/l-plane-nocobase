---
type: lesson
framework: plane
level: advanced
stage: 11
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Plane Self-Hosting

Framework: Plane
Level: Advanced

## One-line intuition
Self-hosted Plane is a multi-service app: API, web, worker, Postgres, Redis, MinIO. Own each.

## Why this exists
Cloud is fine until data residency, integrations, or cost forces self-host. Either way, you need to know the surface.

## First-principles explanation
- Services: `api`, `web`, `worker`, `space`, Postgres, Redis, MinIO (or S3)
- Composition: Docker Compose / Helm
- Config: env vars, `SECRET_KEY`, S3 creds, DB DSN
- Backups: pg_dump + MinIO snapshot

## Micro-concepts
- worker = async tasks (webhooks, emails)
- `SECRET_KEY` rotation
- email SMTP

## UI view
Admin panel; service logs.

## API / automation view
Same API; behind your own auth boundary.

## Workflow view
Operational: deploy → migrate → backup → restore → upgrade.

## Telemetry view
- Process metrics per service
- Postgres + Redis exporters
- MinIO metrics

## Critical thinking
- What's your RTO/RPO target?
- Where is single-point-of-failure?
- When does multi-tenancy on one instance become unwise?

## Systems thinking
Plane is one of three runtimes (Plane, NocoBase, Grafana). Sharing infra has cost trade-offs.

## Agent/API perspective
Agents never operate directly on infra; they call APIs that operate on infra.

## Ontology perspective
- Entities: `Service`, `Process`, `Volume`, `Backup`
- Failure modes: worker queue stall; secret rotation breaks tokens

## Practice session
See `practice/plane/advanced/01-self-hosting.md`.

## Tool workflow
- Git/GitHub: infra-as-code
- Plane: ops issues
- NocoBase: `deployments` audit
- VS Code: tasks for compose
- Obsidian: ops runbook
- Grafana: infra dashboards
- Telemetry: process + service metrics
- Coding agent: read-only ops

## References
- Plane self-host — https://docs.plane.so/self-hosting/ — official

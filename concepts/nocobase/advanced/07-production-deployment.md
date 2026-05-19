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

# Production Deployment

Framework: NocoBase
Level: Advanced

## One-line intuition
Production NocoBase = app behind a reverse proxy, managed DB, object storage, observable, backed up, with blue/green or rolling upgrades.

## Why this exists
Local Docker is not production. Plan and test the gap.

## First-principles explanation
- App: process manager + reverse proxy (NGINX/Caddy/Traefik)
- DB: managed Postgres (RDS, Aurora, equivalent)
- Storage: S3 (lifecycle rules)
- TLS termination at proxy
- Health checks + readiness probes
- Blue/green via load balancer

## Micro-concepts
- zero-downtime upgrades (read replica + switch)
- secret rotation playbook
- DR site

## UI view
Status pages; dashboards.

## API / automation view
- IaC (Terraform / Pulumi)
- CI builds & deploys

## Workflow view
Deploy → smoke → soak → switchover → monitor → rollback if needed.

## Telemetry view
- `deployment_event.*`
- error rate + latency RED panels

## Critical thinking
- What is the smallest possible production?
- When does HA buy you nothing?
- Where will the first DR drill fail?

## Systems thinking
Production NocoBase is part of your *operational truth*; align with the rest of the cockpit.

## Agent/API perspective
Agent reviews diffs and dashboards; humans deploy.

## Ontology perspective
- Entities: `Environment`, `Deployment`, `HealthCheck`, `Probe`
- Invariants: every deploy has a rollback path

## Practice session
See `practice/nocobase/advanced/07-production-deployment.md`.

## Tool workflow
- Git/GitHub: IaC
- NocoBase: app
- Plane: deploy tickets
- VS Code: IaC editing
- Obsidian: runbook
- Grafana: deployment dashboard
- Telemetry: `deployment_event`
- Coding agent: review + propose

## References
- The Twelve-Factor App — https://12factor.net/ — reference

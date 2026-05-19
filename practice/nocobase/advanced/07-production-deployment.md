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
risky_actions: true
---

# Practice — Deploy NocoBase Behind a Reverse Proxy

## Goal
Run NocoBase behind Caddy (or NGINX) with TLS and health checks; configure managed Postgres + S3.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/07-production-deployment.md`.

## Setup
- A small VPS or local proxy.
- Hostname + TLS cert (Let's Encrypt via Caddy).

## Exercise
- **Goal:** `https://<host>/healthz` returns 200 with valid cert; `/api/...` works.
- **First-principles question:** what fails first when the DB is unreachable?
- **Action:**
  1. Compose stack: Caddy + app + managed DB DSN + S3 creds.
  2. Health-check endpoints wired.
  3. Verify TLS A+ on SSL Labs (or `testssl.sh`).
  4. Smoke test (login + 1 row + 1 workflow).
- **Expected result:** end-to-end works under TLS.
- **Validation check:** smoke test script returns 0.
- **Common error:** mixed-content (http assets) breaks UI.
- **Fix:** set `X-Forwarded-Proto` + Caddy `header_up`.
- **Telemetry event:** `deployment_event.deploy_completed`.
- **Ontology note:** `Environment = proxy + app + DB + storage`.
- **Agent/API angle:** agent never deploys without approval.
- **Domain example:** software-delivery — staging.
- **What this teaches:** the smallest viable production.
- **Where this applies in production:** every real deploy.

## Tool workflow

### NocoBase
- App.

### Git/GitHub
- IaC + secrets via Actions.

### Plane
- Deploy ticket.

### VS Code
- IaC editing.

### Obsidian
- Runbook.

### Grafana
- Deploy dashboard.

### Telemetry
- `deployment_event`.

### Coding agent
- Review + propose.

## Troubleshooting
- 502: app not ready; check readiness probe.

## References
- Caddy — https://caddyserver.com/docs/ — reference
- 12-Factor — https://12factor.net/ — concept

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

# Plane API and Automation

Framework: Plane
Level: Advanced

## One-line intuition
Anything you can do in the UI you can drive via API; treat automation as a first-class user.

## Why this exists
Manual operations don't scale and don't audit. Automation must be observable.

## First-principles explanation
- REST API under `/api/v1/workspaces/<slug>/`
- Auth header `x-api-key`
- Webhooks deliver events: `issue.*`, `cycle.*`, `module.*`, `project.*`
- Rate limits + retries

## Micro-concepts
- token, scope, rotation
- webhook signing (HMAC)
- idempotent operations

## UI view
Settings → API tokens; settings → Webhooks.

## API / automation view
- Bulk operations via paged GETs
- Webhook receiver in NocoBase Workflow / serverless

## Workflow view
Outbound (Plane → others) and inbound (others → Plane).

## Telemetry view
- `api_call_*`
- `audit_event.category=webhook_delivery`

## Critical thinking
- Where does API drift first hurt? (Custom states.)
- When to use webhooks vs. polling?
- How do you avoid token sprawl?

## Systems thinking
API is the *programmable* face of Plane; webhooks are the *eventful* face.

## Agent/API perspective
Agents call API; they should never use personal user tokens.

## Ontology perspective
- Entities: `Token`, `Webhook`, `Delivery`
- Invariants: every delivery is signed and verified

## Practice session
See `practice/plane/advanced/02-api-automation.md`.

## Tool workflow
- Plane: tokens + webhooks
- NocoBase: webhook receiver
- Git/GitHub: API scripts
- VS Code: REST Client
- Obsidian: API map
- Grafana: API latency panel
- Telemetry: `api_call_*`
- Coding agent: scoped token

## References
- Plane API — https://developers.plane.so/ — official

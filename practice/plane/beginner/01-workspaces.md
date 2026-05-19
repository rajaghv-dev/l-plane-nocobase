---
type: practice
framework: plane
level: beginner
stage: 4
domain: project-tracking
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Bootstrap a Plane Workspace

## Goal
Create one Plane workspace with a clean slug, invite yourself, and capture creation as an audit event.

## Framework
Plane

## Level
Beginner

## Concept
See `concepts/plane/beginner/01-workspaces.md`.

## Setup
- Plane Cloud account or self-hosted instance up.
- `PLANE_API_TOKEN` (personal API token) stored in `.env.local` (gitignored).
- `curl` / `httpie` / `gh api` available.

## Exercise

- **Goal:** Workspace `lrn-plane-nocobase` exists.
- **First-principles question:** What does a workspace own that a project cannot?
- **Action:** UI — create workspace with slug `lrn-plane-nocobase`. API — `GET /api/v1/workspaces/` to confirm.
- **Expected result:** Workspace visible in sidebar; API list contains your slug.
- **Validation check:** `curl -H "x-api-key: $PLANE_API_TOKEN" "$PLANE_BASE/api/v1/workspaces/" | jq '.results[].slug'`.
- **Common error:** slug already in use → choose a different slug; you cannot rename later cleanly.
- **Fix:** delete (cloud) or create under a fresh slug.
- **Telemetry event:** `audit_event` `{category: workspace_change, action: created}`.
- **Ontology note:** new `Workspace` entity; every later entity nests under it.
- **Agent/API angle:** provision a *service* member with workspace-scoped token before letting an agent do anything.
- **Domain example:** office team — "Operations" workspace, projects per process.
- **What this teaches:** identity precedes work.
- **Where this applies in production:** every multi-team setup; never run prod on a personal account.

## Tool workflow

### Git/GitHub
- Create a paired GitHub org or use the org you already have.
- Store the slug in `.env.local`.

### Plane
- Workspace settings → Members → invite yourself with admin role.
- Settings → API tokens → create one for the upcoming agent work (read-only).

### NocoBase
- Insert one row in `audit_events` collection with `category=workspace_change`.

### VS Code
- Open the prompt kit in the IDE.
- Run task `Validate Stage` to confirm nothing is broken.

### Obsidian
- Create `obsidian/daily-learning/<date>.md` with a link to the workspace.

### Grafana
- Add workspace label variable to dashboards.

### Telemetry
- Emit `audit_event` from a small script or directly in NocoBase.

### Coding agent
- Do NOT yet hand the agent a token. Just record the *intent* in the agent-task label backlog.

## Troubleshooting
- "Workspace not found" — wrong slug case; slugs are case-sensitive in URLs.
- API 401 — wrong header name. Plane uses `x-api-key`.

## References
- Plane docs — https://docs.plane.so/ — auth + workspaces

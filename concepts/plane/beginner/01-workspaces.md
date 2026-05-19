---
type: lesson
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

# Plane Workspaces

Framework: Plane
Level: Beginner

## One-line intuition
A workspace is the outermost organizational container that groups people, projects, and settings.

## Why this exists
You need *one* boundary that holds membership, billing, permissions, and a shared identity for many projects. Without it, every project would reinvent users and access.

## First-principles explanation
- Identity for an org or team
- Holds members, roles, projects, integrations, billing
- All Plane URLs and API calls start `workspaces/<slug>`
- Multiple workspaces = strict isolation

## Micro-concepts
- workspace slug — URL-safe identifier
- workspace member — user with role in this workspace
- workspace settings — integrations, webhooks, billing
- workspace API root — `api/v1/workspaces/<slug>`

## UI view
`Settings → Workspace → General/Members/Integrations`.

## API / automation view
- `GET /api/v1/workspaces/` — list
- `POST /api/v1/workspaces/` — create (cloud) or via admin (self-host)
- All later endpoints nest under the slug.

## Workflow view
Workspace bootstrap is a one-time step. Treat as infra; rarely changed once stable.

## Telemetry view
Emit `audit_event` (`category: workspace_change`) on member add/remove or role change. Visible in `workflow-audit` dashboard.

## Critical thinking
- Why one workspace for many teams vs. one per team?
- What breaks if you don't get the slug right on day one?
- Where does the boundary leak (webhooks, integrations)?

## Creative thinking
Could you model "company" + "department" + "squad" as nested workspaces, or is one workspace + projects the better shape? Why?

## Systems thinking
- Git org maps to workspace one-to-one (recommended).
- NocoBase has its own tenancy; cross-link by workspace slug in audit collection.

## Agent/API perspective
A coding agent needs a workspace-scoped token. Never share a personal token; provision a service member.

## Ontology perspective
- Entities: `Workspace`, `Member`, `Role`
- Relationships: Member belongs-to Workspace; Workspace has Projects
- Events: `member_added`, `member_removed`, `role_changed`
- Invariants: every workspace has ≥ 1 admin

## Practice session
See `practice/plane/beginner/01-workspaces.md`.

## Tool workflow
- Git/GitHub: organization paired with workspace
- Plane: create workspace, set slug, invite
- NocoBase: log workspace creation as `audit_event`
- VS Code: store slug in `.env.local` (gitignored)
- Obsidian: open a daily-learning note tied to this workspace
- Grafana: enable workspace label on dashboards
- Telemetry: emit audit event
- Coding agent: workspace-scoped token

## References
- Plane docs — https://docs.plane.so/ — official entry point
- Plane Cloud vs self-host — https://plane.so/pricing — boundary trade-offs

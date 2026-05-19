---
type: lesson
framework: nocobase
level: beginner
stage: 5
domain: office
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# NocoBase Roles and Permissions

Framework: NocoBase
Level: Beginner

## One-line intuition
A role grants a user (or a token) a typed set of actions on collections, fields, and pages.

## Why this exists
Without roles, every user (and every agent) can do everything. Audit becomes meaningless.

## First-principles explanation
- Role = set of permissions
- Permission = (collection|page|action) × (allowed/denied + conditions)
- Users get a role; tokens get a role

## Micro-concepts
- general roles, anonymous role
- per-collection action: view, create, update, delete, individual fields
- row-level filters (e.g., own records only)

## UI view
ACL → Roles → permissions matrix.

## API / automation view
- Role applied via token header.
- Use `:list?fields=` to control what an agent sees.

## Workflow view
Workflow steps run as the system role, but their *audit* shows the trigger actor's role.

## Telemetry view
- `audit_event` for permission changes
- `audit_event` on denied calls (security signal)

## Critical thinking
- Why is "row-level filter on own records" insufficient for compliance?
- When does role explosion start to hurt clarity?
- How do you grant a coding agent *just enough*?

## Systems thinking
Roles in NocoBase are your *least privilege* contract for both users and agents.

## Agent/API perspective
Always create a dedicated role per agent kind (planner, validator, repairer). Never reuse a user's role for an agent.

## Ontology perspective
- Entity: `Role`, `Permission`, `Actor`
- Relationship: `Actor` has `Role`; `Role` grants `Permission`
- Invariants: an actor has at least one role; denied actions are audited

## Practice session
See `practice/nocobase/beginner/05-roles-and-permissions.md`.

## Tool workflow
- NocoBase: define roles
- Plane: ticket per role change
- Git/GitHub: export ACL JSON to repo
- Obsidian: permission-map page
- Grafana: denied-call panel
- Telemetry: `audit_event` (allowed + denied)
- Coding agent: dedicated role + scoped token

## References
- NocoBase ACL — https://docs.nocobase.com/handbook/acl — concept

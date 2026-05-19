---
type: lesson
framework: plane
level: advanced
stage: 11
domain: compliance
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Plane Permissions and Governance

Framework: Plane
Level: Advanced

## One-line intuition
Plane has workspace-level, project-level, and (cloud) team-level roles; pick the smallest blast radius.

## Why this exists
Many teams + many projects = many ways to over-share. Governance is a design choice.

## First-principles explanation
- Workspace roles: admin, member, guest
- Project member roles
- Sub-states and label visibility
- SSO + SCIM (where available)

## Micro-concepts
- guest vs. member
- private vs. public project (within workspace)
- token vs. user permission

## UI view
Workspace/Settings/Members; Project/Settings/Members.

## API / automation view
- `/members/` endpoints
- SCIM (if enabled)

## Workflow view
Onboarding: invite → role → audit; offboarding: deactivate → revoke tokens → audit.

## Telemetry view
- `audit_event.category=member_change`
- `audit_event.category=token_rotation`

## Critical thinking
- When does a guest deserve member?
- Where does a deactivated user still have tokens?
- How do you audit shadow access?

## Systems thinking
Plane permissions are not the whole story; pair with NocoBase audit and Git org-level permissions.

## Agent/API perspective
Agents are *service members*; never re-use a real user's tokens.

## Ontology perspective
- Entities: `Member`, `Role`, `Token`, `SSO`
- Invariants: every active member's role is reviewable

## Practice session
See `practice/plane/advanced/03-permissions-governance.md`.

## Tool workflow
- Plane: roles + SSO
- NocoBase: mirror member changes
- Git/GitHub: org/team alignment
- Obsidian: governance runbook
- Grafana: member-change panel
- Telemetry: `audit_event`
- Coding agent: scoped tokens

## References
- Plane Members — https://docs.plane.so/ — overview

---
type: practice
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

# Practice — Define a Least-Privilege Agent Role

## Goal
Create role `agent-task-writer` that can `create` and `update` `tasks` but not `delete`; verify with an API token.

## Framework
NocoBase

## Level
Beginner

## Concept
See `concepts/nocobase/beginner/05-roles-and-permissions.md`.

## Setup
- `tasks` collection in place.

## Exercise
- **Goal:** Token bound to `agent-task-writer` cannot delete; can create/update.
- **First-principles question:** Why is "deny delete" by default safer than "allow all"?
- **Action:**
  1. ACL → Roles → New `agent-task-writer`.
  2. Allow `tasks: view, create, update`; deny `delete`.
  3. Issue an API key under this role.
  4. Try `tasks:destroy/:id` → expect 403.
  5. Try `tasks:create` → expect 200.
- **Expected result:** delete fails, create succeeds.
- **Validation check:** denied-call event in audit log.
- **Common error:** role inherits broader role → delete unexpectedly allowed.
- **Fix:** remove inheritance.
- **Telemetry event:** `audit_event` for denied delete.
- **Ontology note:** `Role` constrains `Actor` actions on `Collection`.
- **Agent/API angle:** every coding agent gets a dedicated role.
- **Domain example:** office — agent updates daily tasks but cannot purge them.
- **What this teaches:** scoped permissions are the foundation of agent safety.
- **Where this applies in production:** every service token.

## Tool workflow

### NocoBase
- ACL → Roles, Tokens.

### Git/GitHub
- Commit ACL export.

### Plane
- Issue tagged `permission-change`.

### VS Code
- Add `.env` entry for the token (gitignored).

### Obsidian
- Update `obsidian/mcp-agent/permission-map.md`.

### Grafana
- Panel on `audit_event.action_denied`.

### Telemetry
- Emit both allowed and denied as `audit_event`.

### Coding agent
- Use scoped token only.

## Troubleshooting
- "Token works but can do everything" → check role inheritance and global ACL.

## References
- NocoBase ACL — https://docs.nocobase.com/handbook/acl — concept

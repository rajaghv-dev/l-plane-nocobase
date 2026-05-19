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

# NocoBase Plugin Scaffold

Framework: NocoBase
Level: Advanced

## One-line intuition
A NocoBase plugin is a typed TS package that registers collections, resources, actions, blocks, and hooks at load time.

## Why this exists
You'll outgrow point-and-click; plugins let you ship reusable, versioned, tested features.

## First-principles explanation
- Plugin file structure: `client/`, `server/`, `package.json`, `nocobase.json`
- Server: `Plugin` class with `load()` / `install()` lifecycle
- Client: React + Antd; registers blocks/actions/scopes
- Hot loadable via plugin manager

## Micro-concepts
- `app.db.collection()` to register
- `app.resource()` for custom REST endpoints
- `app.actions()` for actions on a resource
- `app.acl.allow()` for permissions

## UI view
Plugin Manager → install → enable.

## API / automation view
- `yarn nocobase pm enable <plugin>`
- CI builds plugin tarball, ships, enables

## Workflow view
Plugin lifecycle: dev → test → build → install → enable → upgrade → uninstall.

## Telemetry view
- `audit_event.category=plugin_lifecycle`
- plugin emits its own events

## Critical thinking
- When is a plugin overkill?
- When is a workflow + collection enough?
- How do you version a plugin alongside collection migrations?

## Systems thinking
A plugin is *deployable code* inside NocoBase; treat it like a microservice.

## Agent/API perspective
Plugins are how agents get reusable, audited capabilities; never bake agent secrets into them.

## Ontology perspective
- Entities: `Plugin`, `Resource`, `Action`, `Hook`, `Migration`
- Invariants: enabling a plugin runs migrations exactly once

## Practice session
See `practice/nocobase/advanced/01-plugin-scaffold.md`.

## Tool workflow
- NocoBase: plugin manager
- Git/GitHub: plugin repo
- Plane: feature issues
- VS Code: TS dev
- Obsidian: plugin design notes
- Grafana: plugin metrics
- Telemetry: lifecycle events
- Coding agent: plugin author + tester

## References
- NocoBase Plugin Dev — https://docs.nocobase.com/development/your-fisrt-plugin — official

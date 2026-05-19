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

# NocoBase Pages

Framework: NocoBase
Level: Beginner

## One-line intuition
A page composes blocks (tables, forms, charts, markdown) into a working screen.

## Why this exists
End users live on pages. Without composition, every screen would be a fresh build.

## First-principles explanation
- Page = collection of blocks under a route
- Pages live in a menu; menus respect role
- Sub-pages can drill down by relation

## Micro-concepts
- menu, route, side menu, tab page
- detail page (record-bound)
- markdown block for inline instructions

## UI view
Main menu → "Add page" → drop blocks.

## API / automation view
Pages are persisted as JSON; can be exported and version-controlled.

## Workflow view
Pages are the *operator's* UI; agent operators are still humans here.

## Telemetry view
- `ui_decision` on page navigation / action
- `audit_event` on layout change

## Critical thinking
- One mega-page vs. many small pages — when does each win?
- Where does role-based visibility get expensive to maintain?
- When is a page lying about the data?

## Systems thinking
A page is the *application* surface; below it is collections; above it is the menu.

## Agent/API perspective
Agents do not consume pages. They consume APIs. But your pages should mirror what agents can do, so trust stays consistent.

## Ontology perspective
- Entity: `Page`, `Menu`, `Block`
- Relationship: `Menu` references `Page`; `Page` contains `Blocks`
- Invariants: every menu item has a role allowlist

## Practice session
See `practice/nocobase/beginner/04-pages.md`.

## Tool workflow
- NocoBase: build pages
- Git/GitHub: commit page JSON export
- Plane: ticket per page
- VS Code: review page JSON
- Obsidian: page inventory
- Grafana: page-view panel (if instrumented)
- Telemetry: `ui_decision`
- Coding agent: API-only

## References
- NocoBase Pages — https://docs.nocobase.com/handbook/ui/menus — overview

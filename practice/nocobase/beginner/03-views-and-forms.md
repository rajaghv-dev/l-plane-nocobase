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

# Practice — Build a Tasks Page

## Goal
Compose a kanban + form page over the `tasks` collection.

## Framework
NocoBase

## Level
Beginner

## Concept
See `concepts/nocobase/beginner/03-views-and-forms.md`.

## Setup
- `tasks` with constraints from practice 02.
- One or two existing rows.

## Exercise
- **Goal:** Page `My Tasks` with kanban grouped by `status` and a "+ New" drawer form.
- **First-principles question:** What does kanban reveal that a table hides?
- **Action:**
  1. Pages → New page `My Tasks`.
  2. Add Kanban block; bind to `tasks`; group by `status`.
  3. Add a Table block in a tab; filter by `owner = current user`.
  4. Add a "+ New" action button opening a drawer form.
  5. Save; test by submitting two new tasks.
- **Expected result:** New tasks appear in the right kanban column.
- **Validation check:** moving a card changes `status` (visible via API `:get`).
- **Common error:** kanban not draggable — `status` is text, not single-select.
- **Fix:** convert `status` to `single-select` with predefined options.
- **Telemetry event:** `ui_decision` `{block: kanban, action: drag}`.
- **Ontology note:** `Page` composes `Block`s over `Collection`.
- **Agent/API angle:** the agent never uses the page; it calls `tasks:update`.
- **Domain example:** office — daily personal kanban.
- **What this teaches:** composition; UI parity with API.
- **Where this applies in production:** internal admin tools.

## Tool workflow

### NocoBase
- Pages → New page.

### Git/GitHub
- Commit exported page JSON.

### Plane
- Sub-issue per page.

### VS Code
- Review page JSON.

### Obsidian
- `obsidian/templates/concept-map.md` cross-link.

### Grafana
- Panel on `ui_decision.block=kanban`.

### Telemetry
- `ui_decision`.

### Coding agent
- Mirrors form behavior in API tests.

## Troubleshooting
- Form rejects values: check field constraints.

## References
- NocoBase Blocks — https://docs.nocobase.com/handbook/ui/blocks/block-overview — concept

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

# Practice — Build a Multi-Page App

## Goal
Compose three pages: `My Tasks`, `Team Tasks`, `Task Detail`.

## Framework
NocoBase

## Level
Beginner

## Concept
See `concepts/nocobase/beginner/04-pages.md`.

## Setup
- Page from practice 03.

## Exercise
- **Goal:** Menu with three pages and a record-detail page.
- **First-principles question:** What is the role of the *detail* page in a workflow?
- **Action:**
  1. Add page `Team Tasks` — table over `tasks` without owner filter.
  2. Add detail page bound to `tasks/:id` with form + linked-comments block.
  3. Arrange under a "Tasks" menu.
- **Expected result:** Three pages live; deep links work; back/forward navigates correctly.
- **Validation check:** record-detail page opens for any `tasks` row.
- **Common error:** detail page not linked from list → users hit it only via URL.
- **Fix:** add "View" action on table rows.
- **Telemetry event:** `ui_decision` `{action: navigate_to_detail}`.
- **Ontology note:** `Page` references `Collection` and may include child `Block`s.
- **Agent/API angle:** agents don't read pages; document agent-visible fields in the detail page's markdown block.
- **Domain example:** office — task management.
- **What this teaches:** menus and routes form the operator's mental map.
- **Where this applies in production:** any internal tool.

## Tool workflow

### NocoBase
- Pages, menu config.

### Git/GitHub
- Export page JSON.

### Plane
- Issue per page.

### VS Code
- Review JSON.

### Obsidian
- Page inventory.

### Grafana
- Page-view panel (if instrumented).

### Telemetry
- `ui_decision`.

### Coding agent
- API-only access.

## Troubleshooting
- 404 on detail — check route variable name.

## References
- NocoBase Pages — https://docs.nocobase.com/handbook/ui/menus — concept

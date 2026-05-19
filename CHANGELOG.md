# CHANGELOG

## Unreleased

- Created Plane and NocoBase tooling-first learning prompt kit.

## 2026-05-19 — Open questions resolved + extensions

- Resolved all open architectural questions in `.learning-session/open-questions.md`:
  - Plane → Cloud-first.
  - NocoBase → Community Edition v1.x stable.
  - Telemetry → Prometheus + Loki + Tempo + Grafana.
  - Agents → local CLI dev / GitHub Actions for shipping.
- Stage 9 extension: lab `04-alerting-rules.md` (three Prometheus alerts with runbooks + fire tests).
- Stage 13 extension: `09-software-delivery-end-to-end.md` + `record-deploy.sh` (full DORA loop).
- Stage 10 extension: `ontology/integration/01-retention-and-dr.md` (retention, archival, drills, RPO/RTO).
- Operator playbook: `deployment/github-secrets-setup.md`.
- Refreshed `TODO.md`, `.learning-session/next-actions.md`, ontology dashboard.

## 2026-05-19 — Stages 2–17 complete

### Stage 2 — Visual Dashboards, Reports, Telemetry
- Dashboards: README + learning-metrics + telemetry-map + Grafana README/dashboard-ideas/panel-map (8 dashboards).
- Telemetry: README + event taxonomy + logging/metrics/tracing models.
- Reports: README + 6 JSON schemas (agent-runs, validation-report, stage-progress, workflow-events, learning-doubts, domain-coverage).
- Obsidian: 5 Dataview dashboards + dashboard.md + ontology-dashboard.md.

### Stage 3 — Templates & Validation
- Fleshed out 10 templates with frontmatter contracts.
- Added `scripts/validate-templates.sh`, `scripts/validate-frontmatter.sh`.
- Chained validators inside `scripts/validate-stage.sh`.

### Stage 4 — Plane Beginner
- 7 concepts + 7 practices (workspace, project, issue, cycle, module, view, personal learning tracker).

### Stage 5 — NocoBase Beginner
- 7 concepts + 7 practices (collections, fields, views/forms, pages, roles, workflows intro, self-host model).

### Stage 6 — Plane Intermediate
- 5 concepts + 5 practices (issue taxonomy, stage tracking, doubt-to-agent-task, Git mapping, roadmap design).

### Stage 7 — NocoBase Intermediate
- 7 concepts + 7 practices (data modeling, deep workflows, approvals, API-first, agent-runs tracker, validation-runs tracker, audit events).

### Stage 8 — Integration Patterns
- 4 examples + 5 shell asset scripts (Plane→NocoBase relay, Git validation loop, Obsidian doubt sync, telemetry pipeline).

### Stage 9 — Telemetry Labs
- 3 labs + sample events JSONL + replay docs.

### Stage 10 — Obsidian Ontology
- Domain notes (office, compliance, agent-operations).
- MCP/agent maps (tool, permission, approval, audit).
- 3 ontology files (Plane, NocoBase, Integration).

### Stage 11 — Plane Advanced
- 6 concepts + 6 practices (self-hosting, API automation, governance, backup/restore, observability, when not to use).

### Stage 12 — NocoBase Advanced & Plugins
- 8 concepts + 8 practices (plugin scaffold, custom endpoints, workflow triggers, migrations, tests/upgrades, security, prod deploy, when not to use).

### Stage 13 — Domain Examples
- 6 safe-domain examples (office, compliance, legal-safe, finance-safe, medical-safe, pharma-safe).

### Stage 14 — Diagrams & Ontology
- 6 Mermaid diagrams (Plane core, NocoBase core, integration loop, doubt→evidence, failure→repair, permission boundaries).

### Stage 15 — Design Principles + Reflection
- 10 design principles + 7 reflection banks.

### Stage 16 — References Curation
- 7 reference files (Plane, NocoBase, Git/GitHub, Grafana/Telemetry, Obsidian, Agents/Coding, Systems/SRE).

### Stage 17 — Final Quality Review
- All validations green. Final stage report at `reports/stage-17-final-review.md`.
- Inventory: 270 files, 223 Markdown, 40 practices, 40 concepts, 12 examples, 6 schemas, 10 templates, 7 scripts, 6 diagrams, 10 principles, 7 reflection banks, 7 reference files.

## 2026-05-03 — Stages 0–1

### Stage 0 — Audit, Safety, Session Setup
- Audited repo, confirmed tools, initialized session memory + git repo.

### Stage 1 — Tooling Control Plane Foundation
- Git/GitHub templates, VS Code config, Obsidian templates, deployment checklists, initial validators, tool-stack operating model.

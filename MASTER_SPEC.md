# MASTER_SPEC — Plane and NocoBase Tooling-First Learning Repository

Create a staged, production-style learning repository for Plane and NocoBase as individual frameworks and as integration components.

Target stack:

```text
GitHub / Git
+ Plane
+ NocoBase
+ VS Code
+ Obsidian
+ Grafana
+ Telemetry: logs + metrics + traces + audit/workflow events
+ Coding agents: Claude / OpenCode / Codex
```

Core rules:

- Do not generate the whole repo in one pass.
- Work one stage at a time.
- Validate each stage.
- Update `.learning-session/`.
- Stop and ask permission before continuing.
- Tooling and dashboards must come before lessons.
- Use concise explanations, practice, validation, telemetry, ontology, and references.

Tool role model:

```text
Git/GitHub = artifact truth
Plane = planning, stages, cycles, issues, roadmaps
NocoBase = structured workflow/control plane, API-first business state, approvals, audit
VS Code = engineering cockpit
Obsidian = learning and ontology cockpit
Grafana = telemetry and production-style visibility
Coding agents = staged workers
```

Learning style:

```text
Explain shortly.
Practice immediately.
Validate result.
Observe with telemetry.
Inspect with UI.
Map ontology.
Add agent/API angle.
Ask thinking questions.
Link references.
Emit report signal.
```

Plane learning scope:

- Beginner: workspaces, projects, issues, cycles, modules, views, personal learning tracker.
- Intermediate: issue taxonomy, stage tracking, doubts-to-tasks, agent-task issues, Git mapping, roadmap design.
- Advanced: self-hosting, API/automation, permissions, governance, backup/restore, observability, when not to use Plane.

NocoBase learning scope:

- Beginner: collections, fields, views, forms, pages, roles, permissions, workflows, local/self-hosted mental model.
- Intermediate: data modeling, relations, workflows, approvals, API-first use, agent-run tracker, validation-run tracker, audit events.
- Advanced: plugin development, custom API endpoints, workflow triggers, migrations, testing, upgrades, security, deployment, when not to use NocoBase.

Integration pattern:

```text
Plane issue → coding-agent task → Git patch → validation report → NocoBase validation record → Grafana dashboard → Obsidian reflection
```

Telemetry categories:

- learning events
- stage events
- agent-run events
- validation events
- workflow events
- approval events
- audit events
- API calls
- UI decisions
- failure events
- repair events

Safe domain examples:

- office team workflow
- project tracking
- legal workflow without legal advice
- finance workflow without financial advice
- medical workflow without diagnosis/treatment
- pharma workflow without regulatory claims
- compliance and audit
- AI-agent operations
- software delivery

Reference rules:

Prefer official docs, open-source repos, free guides, high-quality blogs, and short videos under 15 minutes. Do not fabricate references. Use TODO when uncertain.

# TODO

All authoring work is **complete**. Remaining items are operator-bound: they require credentials, a real cloud/workspace, or hardware the kit cannot provision autonomously.

## Resolved this session

- [x] Decided Plane deployment → **Cloud-first; self-host docs available** (`.learning-session/open-questions.md` §1)
- [x] Pinned NocoBase version/edition → **Community Edition v1.x stable** (§2)
- [x] Chose telemetry backend → **Prometheus + Loki + Tempo + Grafana** (§3)
- [x] Decided agent runtime → **Local CLI for dev, GitHub Actions for shipping** (§4)
- [x] Stage 9 lab #4 — alerting rules → `telemetry/labs/04-alerting-rules.md`
- [x] Stage 13 software-delivery example → `examples/integrations/09-software-delivery-end-to-end.md` + `_assets/record-deploy.sh`
- [x] Stage 10 retention/DR ontology → `ontology/integration/01-retention-and-dr.md`
- [x] GitHub Actions secrets playbook → `deployment/github-secrets-setup.md`

## Operator-bound (still open)

These need the human operator's credentials or environment; not something the kit can resolve unsupervised. Each links to the playbook that walks through it.

- [ ] Provision Plane workspace `lrn-plane-nocobase` per `practice/plane/beginner/01-workspaces.md`
- [ ] Provision Plane project `LRN` per `practice/plane/beginner/02-projects.md`
- [ ] Boot local NocoBase per `practice/nocobase/beginner/07-self-hosted-mental-model.md`
- [ ] Run `gh secret set ...` per `deployment/github-secrets-setup.md`
- [ ] Stand up Grafana + Loki + Tempo (any compose; see `dashboards/grafana/dashboard-ideas.md`)
- [ ] Run one end-to-end agent loop per `examples/integrations/09-software-delivery-end-to-end.md`

## Already done (chronological)

- [x] Stage 0 — Audit, Safety, Session Setup (2026-05-03)
- [x] Stage 1 — Tooling Control Plane Foundation (2026-05-03)
- [x] Stage 2 — Dashboards, Reports, Telemetry (2026-05-19)
- [x] Stage 3 — Templates & Validation Scripts (2026-05-19)
- [x] Stage 4 — Plane Beginner (2026-05-19)
- [x] Stage 5 — NocoBase Beginner (2026-05-19)
- [x] Stage 6 — Plane Intermediate (2026-05-19)
- [x] Stage 7 — NocoBase Intermediate (2026-05-19)
- [x] Stage 8 — Integration Patterns (2026-05-19)
- [x] Stage 9 — Telemetry Labs (4 labs) (2026-05-19)
- [x] Stage 10 — Obsidian Ontology + Retention/DR (2026-05-19)
- [x] Stage 11 — Plane Advanced (2026-05-19)
- [x] Stage 12 — NocoBase Advanced & Plugins (2026-05-19)
- [x] Stage 13 — Domain Examples + Software Delivery (2026-05-19)
- [x] Stage 14 — Diagrams & Ontology (2026-05-19)
- [x] Stage 15 — Design Principles + Reflection (2026-05-19)
- [x] Stage 16 — References Curation (2026-05-19)
- [x] Stage 17 — Final Quality Review (2026-05-19)

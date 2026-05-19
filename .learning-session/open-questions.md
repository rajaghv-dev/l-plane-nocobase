# Open Questions — Resolved

All previously-open architectural questions are now resolved. Each resolution is a *default* for the kit; learners may diverge with reason.

## 1. Plane deployment? — RESOLVED → Cloud-first; self-host documented

**Decision (2026-05-19):** Default to **Plane Cloud** for fastest setup; self-host walked through in `concepts/plane/advanced/01-self-hosting.md` + `practice/plane/advanced/01-self-hosting.md` for learners who require data residency or air-gapped environments.

**Why:** Cloud removes ops friction for the first 10 stages of practice. Learners moving past Stage 11 already have the self-host material.

**How to apply:** When practices say "your Plane instance", Cloud is the default. Self-host instructions are always linked but never required.

## 2. NocoBase version/edition? — RESOLVED → Community Edition, v1.x stable

**Decision (2026-05-19):** Use the **NocoBase Community Edition** at the latest **v1.x stable** tag.

**Why:** Community Edition has the workflow, ACL, and plugin systems used by the kit. Pinning to v1.x avoids breaking changes mid-stage.

**How to apply:** `deployment/local-dev-setup.md` already pins a Docker image. Treat v1.x as the supported floor; upgrade-path practices live in `concepts/nocobase/advanced/05-testing-and-upgrades.md`.

## 3. Telemetry backend? — RESOLVED → Prometheus + Loki + Tempo + Grafana

**Decision (2026-05-19):** Local + production stack:

- **Metrics:** Prometheus
- **Logs:** Loki (Promtail or Alloy ingestion)
- **Traces:** Tempo
- **Dashboards:** Grafana
- **Schema validation:** `python3 -m jsonschema` against `reports/schemas/`

**Why:** All four are OSS, integrate natively in a single Grafana stack, and match the dashboards in `dashboards/grafana/dashboard-ideas.md`.

**How to apply:** `examples/integrations/04-grafana-telemetry-end-to-end.md` already targets this stack. Production deployments may swap drop-in alternatives (e.g., Datadog) with no kit changes.

## 4. Where do coding agents run? — RESOLVED → Local CLI for dev, CI for shipping

**Decision (2026-05-19):**

- Dev: local CLI (Claude Code, OpenCode, Codex) per learner choice.
- Shipping: GitHub Actions for any change that touches `main`.
- Always: scoped tokens; never a personal user's token; `agent_runs` collection records each execution.

**Why:** Local CLI is fastest for iterative learning; CI is auditable for change control.

**How to apply:** `practice/plane/intermediate/03-doubt-to-agent-task.md` and `practice/nocobase/intermediate/05-agent-run-tracker.md` already encode this.

---

## Still-open (operator-bound, not authoring-bound)

These are environment provisioning steps that require the operator to execute. The kit cannot resolve them autonomously.

- [ ] Provision Plane workspace `lrn-plane-nocobase` (Cloud login)
- [ ] Stand up local NocoBase per `deployment/local-dev-setup.md`
- [ ] Configure GitHub Actions secrets `PLANE_API_TOKEN`, `NOCO_TOKEN`, `NOCO_BASE`
- [ ] Stand up Grafana + Loki + Tempo (local docker-compose or hosted)

See `TODO.md` "First runs" section for the ordered execution list.

---
type: practice
framework: plane
level: intermediate
stage: 6
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Wire Plane ↔ Git

## Goal
Branch naming hook + PR template + GitHub Action that comments on Plane on merge.

## Framework
Plane

## Level
Intermediate

## Concept
See `concepts/plane/intermediate/04-git-mapping.md`.

## Setup
- Repo paired with project `LRN`.
- GitHub Actions enabled.
- Plane API token stored in GitHub Actions secret `PLANE_API_TOKEN`.

## Exercise
- **Goal:** Every merged PR posts a Plane comment with commit SHA and moves the issue to `Done`.
- **First-principles question:** Where does the audit live if the action fails silently?
- **Action:**
  1. Add `.husky/commit-msg` (or local commit-msg hook) requiring `[LRN-\d+]`.
  2. Add `.github/workflows/plane-comment.yml` action triggered on `pull_request.closed`.
  3. PR template (already present) references `LRN-<id>`.
  4. Open a test PR; merge; verify comment in Plane.
- **Expected result:** Plane issue has merge comment with commit SHA; issue state `Done`.
- **Validation check:** GitHub Action log shows 200 from Plane.
- **Common error:** webhook secret missing → 401 from Plane.
- **Fix:** rotate token; store in Actions secret.
- **Telemetry event:** `audit_event` `{category: pr_merged, issue: LRN-N}`.
- **Ontology note:** `PR` closes `Issue`; both share `correlation_id`.
- **Agent/API angle:** agent sets PR description; CI does the rest.
- **Domain example:** software-delivery — every change tracked.
- **What this teaches:** automation closes the planning ↔ delivery loop.
- **Where this applies in production:** any change-tracked org.

## Tool workflow

### Git/GitHub
- Action + secret + hook.

### Plane
- Issue state transitions.

### NocoBase
- `pull_requests` audit row.

### VS Code
- Hook auto-runs on commit.

### Obsidian
- Link PR ↔ doubt note.

### Grafana
- PR cycle-time panel.

### Telemetry
- `audit_event`.

### Coding agent
- Uses standard branch + PR template.

## Troubleshooting
- Comment missing → check Action token + Plane endpoint URL.

## References
- GitHub Actions — https://docs.github.com/actions — automation

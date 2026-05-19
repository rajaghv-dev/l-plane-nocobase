# GitHub Actions Secrets — Setup Playbook

CI workflows (`.github/workflows/validate-stage.yml` and the integration examples) need three secrets. The operator runs the commands once per repo.

## Required secrets

| Name | Used by | Where to obtain |
|---|---|---|
| `PLANE_API_TOKEN` | `examples/integrations/_assets/create-repair-issue.sh`, `sync-doubt.sh` | Plane: workspace → settings → API tokens |
| `NOCO_TOKEN` | `examples/integrations/_assets/plane-issue-to-noco.sh`, `post-validation-result.sh`, `sync-doubt.sh`, `record-deploy.sh` | NocoBase: settings → API keys (scoped to `agent-task-writer` role) |
| `NOCO_BASE` | every NocoBase script | URL where NocoBase is reachable from CI (e.g., `https://noco.example.internal`) |

## Optional secrets

| Name | Used by | When |
|---|---|---|
| `PLANE_BASE` | every Plane script | only if self-hosting Plane on a custom URL |
| `PLANE_WORKSPACE` | scripts | the workspace slug |
| `PLANE_PROJECT` | scripts | the project id (uuid) |

## One-shot setup (interactive)

Run from the repo root after `gh auth login`:

```bash
# Replace values; do NOT paste real tokens into a tracked file.
gh secret set PLANE_API_TOKEN          # paste when prompted
gh secret set NOCO_TOKEN
gh secret set NOCO_BASE      -b "https://noco.example.internal"
gh secret set PLANE_BASE     -b "https://api.plane.so"
gh secret set PLANE_WORKSPACE -b "lrn-plane-nocobase"
gh secret set PLANE_PROJECT  -b "<uuid>"
```

Verify:

```bash
gh secret list
```

## Rotation

- Rotate `PLANE_API_TOKEN` and `NOCO_TOKEN` every 90 days.
- Record the rotation in NocoBase `tokens` collection (`token`, `actor`, `rotated_at`, `next_rotation_at`).
- Emit `audit_event.category=token_rotation` per rotation.

## Least-privilege checklist

- [ ] `NOCO_TOKEN` is bound to role `agent-task-writer` (no `delete` on any collection).
- [ ] `PLANE_API_TOKEN` is bound to a service member, not a personal user.
- [ ] Secrets only used in jobs that need them (per-job `env:` block).
- [ ] No secret printed to job logs.

## Failure modes

- Missing secret → step prints `Set NOCO_TOKEN` and exits 1; CI fails fast (intentional).
- Rotated but Actions cache references the old value → re-run job, do not edit history.

## Cross-links

- [obsidian/mcp-agent/permission-map.md](../obsidian/mcp-agent/permission-map.md)
- [obsidian/mcp-agent/approval-map.md](../obsidian/mcp-agent/approval-map.md)
- [deployment/security-review-checklist.md](security-review-checklist.md)

---
type: example
framework: integration
level: advanced
stage: 13
domain: software-delivery
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
risky_actions: true
---

# Example — Software Delivery End-to-End

## Domain story
A team ships a feature: Plane plans it → an agent picks it up → branch + PR → CI runs validation + plugin upgrade matrix → merge → NocoBase records the deploy → Grafana shows lead-time + change-failure-rate → Obsidian reflection closes the loop.

## Framework
Integration

## Level
Advanced

## Concepts covered
- Plane stage tracking (Stage 6)
- Doubt → agent-task (Stage 6)
- Git mapping + PR validation (Stages 6 + 8)
- NocoBase `validation_runs` + `agent_runs` (Stage 7)
- Plugin upgrade matrix (Stage 12)
- DORA metrics on Grafana

## Files

- This example (orchestration narrative).
- Uses assets from Stage 8: `examples/integrations/_assets/*.sh`.
- Adds: `examples/integrations/_assets/record-deploy.sh`.

## How to run

End-to-end loop, started by the operator and observed by the agent:

```bash
# 1. Pick up an agent-task issue from Plane
export CORRELATION_ID="LRN-150"           # Plane issue id
export STAGE=8

# 2. Agent emits start
bash examples/integrations/_assets/agent-run-emit.sh \
  | tee -a logs/agent-run.jsonl

# 3. Agent works (out of band): branches, commits, opens PR

# 4. CI runs the validation chain
bash scripts/validate-stage.sh

# 5. Post the result to NocoBase
bash examples/integrations/_assets/post-validation-result.sh passed

# 6. After merge, record the deploy
bash examples/integrations/_assets/record-deploy.sh \
  --pr 42 --sha "$(git rev-parse HEAD)" --env staging
```

## How to validate

- Plane issue `LRN-150` state: `Done` with comment containing commit SHA.
- NocoBase `agent_runs` row with matching `correlation_id`, `status=success`.
- NocoBase `validation_runs` row with `status=passed`.
- NocoBase `deployments` row with PR + SHA + environment.
- Grafana `delivery-validation-health` + `agent-run-health` panels update.
- DORA panels:
  - **Lead time for changes:** issue create → deploy timestamp
  - **Deployment frequency:** count of `deployments` per day
  - **Change failure rate:** failed deploys / total deploys
  - **MTTR:** `validation_failed` → `repair_event` p95

## Telemetry

- `agent_run_started`, `agent_run_completed`
- `validation_passed` / `validation_failed`
- `deployment_event.category=deploy_completed`
- All share `correlation_id`.

## Ontology map

- Entities: `LearningIssue`, `AgentRun`, `ValidationRun`, `Deployment`, `Evidence`
- Relationships: 1:1:1 by `correlation_id`
- Invariants: a `Deployment` references at least one `ValidationRun` with `status=passed`.

## Agent/API angle

The agent's contract:

1. Read `kind/agent-task` issue with `stage/<current>`.
2. Open `agent_runs` row.
3. Refuse if Definition of Done is missing.
4. Branch, commit, push, open PR.
5. Wait for CI to post `validation_runs`.
6. Comment on Plane with commit SHA + `correlation_id`.
7. Close `agent_runs` row with timing + token counts.

## Production-learning workflow

```text
Plane plan
  → Agent task (kind/agent-task)
    → Git branch + PR
      → CI validation
        → NocoBase audit + agent_runs + validation_runs
          → Merge + Deploy event
            → Grafana DORA panels
              → Obsidian reflection
                → next doubt → next task
```

## Tool workflow

### Git/GitHub
- Branch protection on `main`; PR review required.
- Workflow `.github/workflows/validate-stage.yml` runs the validator chain.

### Plane
- `kind/agent-task` + `stage/NN` labels.

### NocoBase
- `agent_runs`, `validation_runs`, `deployments` collections.

### VS Code
- Tasks runner invokes the chain.

### Obsidian
- Reflection per Plane issue id.

### Grafana
- `agent-run-health`, `delivery-validation-health`, DORA dashboard.

### Telemetry
- Full event set.

### Coding agent
- Honors the contract above.

## References

- DORA Metrics — https://dora.dev/ — concept
- Google SRE Book — https://sre.google/books/ — concept
- `examples/integrations/02-git-validation-loop.md` — supporting integration

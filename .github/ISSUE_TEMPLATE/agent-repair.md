---
name: Agent repair
labels: agent-task, repair
---

## Repair target

<!-- What file, stage, or output needs to be fixed? -->

## What broke

<!-- What failed and why? -->

## Evidence

<!-- Validation output, error message, or log excerpt -->

```
paste here
```

## Files allowed

<!-- Which files may the agent touch? -->

## Files not allowed

<!-- Explicit exclusions -->

## Stop condition

<!-- How does the agent know it is done? -->

## Validation

- [ ] `bash scripts/validate-stage.sh` passes after repair

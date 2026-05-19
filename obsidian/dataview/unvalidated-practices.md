# Unvalidated Practices

Practices missing validation, telemetry, or agent-angle metadata.

## Missing `validated: true`

```dataview
TABLE framework, level, stage
FROM "practice"
WHERE validated = false OR validated = null
SORT framework ASC
```

## Missing telemetry reference

```dataview
TABLE framework, level
FROM "practice"
WHERE !contains(file.outlinks, "telemetry") AND framework
```

## Missing agent/API angle

```dataview
TABLE framework, level
FROM "practice"
WHERE agent_angle = false OR agent_angle = null
SORT framework ASC
```

## Missing safe-domain flag (intermediate+)

```dataview
TABLE framework, level, domain
FROM "practice"
WHERE level != "beginner" AND (safe_domain = null OR safe_domain = false)
```

## Backing data

- Schema: [[../../reports/schemas/domain-coverage.schema.json]]
- Validation script: `scripts/validate-practice-structure.sh`

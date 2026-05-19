# Domain Coverage

How many lessons/practices/examples cover each safe domain × framework combination.

## Coverage matrix

```dataview
TABLE
  count(rows) AS "Artifacts",
  filter(rows, (r) => r.safe_domain = true).length AS "Safe-flagged"
FROM "concepts" OR "practice" OR "examples"
WHERE framework AND domain
GROUP BY framework + " × " + domain
SORT framework ASC
```

## Examples per domain

```dataview
TABLE framework, level, file.folder
FROM "examples"
WHERE domain
SORT domain ASC, framework ASC
```

## Missing combinations

Open `dashboards/learning-metrics.md` for the canonical metric `domains_covered`. Cross-check the matrix above against `domain-coverage.schema.json` enum values.

## Backing data

- Schema: [[../../reports/schemas/domain-coverage.schema.json]]
- Safe domains: `office`, `compliance`, `legal-safe`, `finance-safe`, `medical-safe`, `pharma-safe`, `agent-operations`, `software-delivery`, `project-tracking`

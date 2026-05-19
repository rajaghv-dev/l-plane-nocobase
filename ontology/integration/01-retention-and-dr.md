---
type: ontology
framework: integration
level: advanced
stage: 10
domain: software-delivery
safe_domain: true
validated: true
---

# Ontology — Retention and Disaster Recovery

Adds retention, archival, and disaster-recovery entities on top of [[00-integration-core]].

## Entities

- `RetentionRule` — `(scope, hot_window, archive_window, purge_window, owner)`
- `Archive` — frozen export of one scope at one point in time
- `Backup` — point-in-time snapshot of a service's primary store
- `Restore` — proven reverse of a `Backup`
- `Drill` — scheduled, scored execution of a `Restore` on a *separate* environment
- `DisasterRecoveryPlan` — runbook + RTO + RPO targets per service
- `RecoveryPointObjective` (RPO) — max acceptable data loss in time
- `RecoveryTimeObjective` (RTO) — max acceptable downtime
- `FailoverRegion` — passive environment ready to be promoted

## Relationships

- Every `Service` has one `RetentionRule` per `Scope`.
- Every `RetentionRule` produces zero or more `Archive`s on schedule.
- Every `Service` is referenced by a `DisasterRecoveryPlan` with `RTO` and `RPO`.
- Every `Backup` either becomes an `Archive` (after `archive_window`) or is `Restore`d in a `Drill`.
- A `FailoverRegion` is bound to a `DisasterRecoveryPlan` and inherits its targets.

## Events

- `retention_purge` — actual data removed; references `RetentionRule.id` and `correlation_id`
- `archive_created` — frozen export written
- `backup_completed` / `backup_failed`
- `restore_completed` / `restore_failed`
- `drill_started` / `drill_completed` (with score)
- `failover_initiated` / `failover_completed`

## Invariants

- Every `RetentionRule` has an owner.
- `hot_window` ≤ `archive_window` ≤ `purge_window`.
- Every `Backup` has a verified `Restore` within the last `Drill` window.
- `RTO`/`RPO` is reviewed at least quarterly.
- A `retention_purge` carries `correlation_id` and references the parent `RetentionRule`.

## Failure modes

- Drill never run → backup is theater.
- Retention window outlives the schema → restores fail validation.
- Failover region's secrets drift from primary → first failover discovers it.
- Purge runs in primary but archive is missing → unrecoverable.

## Source-of-truth mapping

| Entity | Primary | Mirrors |
|---|---|---|
| `RetentionRule` | NocoBase `retention_rules` | Git config |
| `Archive` | object storage | NocoBase `archives` row |
| `Backup` / `Restore` | object storage + NocoBase `deployments` | Grafana panel |
| `Drill` | NocoBase `drills` | Plane epic |
| `DisasterRecoveryPlan` | Git (as Markdown) | Obsidian runbook |
| `RTO`/`RPO` | `DisasterRecoveryPlan` frontmatter | Grafana SLO panel |
| `FailoverRegion` | IaC repo | NocoBase environment row |

## Retention windows by scope (defaults)

| Scope | hot | archive | purge | Notes |
|---|---|---|---|---|
| `audit_events` | 12 mo | 36 mo | 84 mo | append-only; legal hold may extend |
| `agent_runs` | 90 d | 12 mo | 24 mo | summary kept indefinitely |
| `validation_runs` | 90 d | 12 mo | 24 mo |  |
| `plane_issue_events` | 12 mo | 24 mo | 36 mo | mirror of Plane |
| Loki logs | 30 d | n/a | 30 d | aggregate to metrics before purge |
| Tempo traces | 14 d | n/a | 14 d | keep sample of failures longer |
| Prometheus | 15 d | downsampled 90 d | 90 d | recording rules for long-term |

## Drill cadence (defaults)

| Service | Drill frequency | RPO | RTO |
|---|---|---|---|
| NocoBase | quarterly | 1 h | 4 h |
| Plane (self-host) | quarterly | 1 h | 4 h |
| Grafana stack | semi-annually | 24 h | 2 h |

## Cross-links

- [[00-integration-core]]
- [[../../concepts/plane/advanced/04-backup-and-restore]]
- [[../../deployment/rollback-checklist.md]]
- [[../../obsidian/mcp-agent/audit-map]]
- [[../../reflections/banks/production-thinking]]

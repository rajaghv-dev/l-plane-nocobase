---
type: practice
framework: nocobase
level: advanced
stage: 12
domain: compliance
safe_domain: true
validated: true
telemetry_referenced: true
agent_angle: true
references_present: true
---

# Practice — Run a NocoBase Security Pass

## Goal
Apply the `deployment/security-review-checklist.md` to your instance and fix every red item.

## Framework
NocoBase

## Level
Advanced

## Concept
See `concepts/nocobase/advanced/06-security.md`.

## Setup
- Local NocoBase + your plugin.

## Exercise
- **Goal:** Checklist green; remediation tickets opened for everything not yet green.
- **First-principles question:** What's the *one* misconfiguration that creates the largest blast radius?
- **Action:**
  1. Walk the checklist (ACL, tokens, secrets, dependency scan, plugin review, input validation).
  2. For each red item, open a Plane `kind/repair` issue with severity.
  3. Fix top severities now; schedule rest.
  4. Document findings in `obsidian/reflections/security-pass-<date>.md`.
- **Expected result:** Top severities fixed; ledger of others.
- **Validation check:** re-run checklist; reds reduce.
- **Common error:** "fixed" without tests.
- **Fix:** add a regression test per fix.
- **Telemetry event:** `audit_event.category=security_review`.
- **Ontology note:** `Vulnerability`, `Remediation`.
- **Agent/API angle:** agent runs checklist; humans approve fixes.
- **Domain example:** compliance — quarterly security pass.
- **What this teaches:** governance as habit.
- **Where this applies in production:** every quarter.

## Tool workflow

### NocoBase
- ACL + tokens audit.

### Plane
- Repair tickets.

### Git/GitHub
- Secret scan + dep scan.

### VS Code
- Lint rules.

### Obsidian
- Findings note.

### Grafana
- Denied-call panel.

### Telemetry
- `audit_event`.

### Coding agent
- Read-only audit + propose fixes.

## Troubleshooting
- Dependency scan noisy → triage by exploitability + severity.

## References
- OWASP Top 10 — https://owasp.org/www-project-top-ten/ — reference

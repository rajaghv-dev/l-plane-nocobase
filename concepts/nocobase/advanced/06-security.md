---
type: lesson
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

# NocoBase Security

Framework: NocoBase
Level: Advanced

## One-line intuition
Security = least privilege at every boundary, signed audit, rotated secrets, and reviewed plugins.

## Why this exists
The control plane runs your business state; one mistake leaks everything.

## First-principles explanation
- ACL deny-by-default
- API keys scoped per integration
- Secrets in env / vault
- Plugin code review (esp. third-party)
- DB user least privilege

## Micro-concepts
- CSRF, XSS, SSRF
- input validation at every action
- file upload validation

## UI view
ACL panel; tokens panel.

## API / automation view
- Tokens scoped + dated
- Rate limits per token

## Workflow view
- Quarterly access review
- Quarterly secret rotation
- Continuous dependency scan

## Telemetry view
- `audit_event.category=acl_change/token_rotation`
- denied call panel

## Critical thinking
- Which is more dangerous: an over-broad role or a stale token?
- Where does input validation get skipped?
- What's the worst third-party plugin you'd ever install?

## Systems thinking
Security is *every layer's* job; the audit trail is the proof.

## Agent/API perspective
Agents *cannot* widen their own role. Period.

## Ontology perspective
- Entities: `Secret`, `Token`, `RoleChange`, `Vulnerability`
- Invariants: every secret has a rotation date

## Practice session
See `practice/nocobase/advanced/06-security.md`.

## Tool workflow
- NocoBase: ACL + tokens
- Git/GitHub: secret scanning
- Plane: security issues
- VS Code: lint rules
- Obsidian: security runbook
- Grafana: `workflow-audit`, denied-call panel
- Telemetry: full audit set
- Coding agent: scoped + dated

## References
- OWASP Top 10 — https://owasp.org/www-project-top-ten/ — reference

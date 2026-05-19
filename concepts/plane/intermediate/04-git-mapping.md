---
type: lesson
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

# Plane ↔ Git Mapping

Framework: Plane
Level: Intermediate

## One-line intuition
Every Plane issue has a Git branch; every PR cites the issue id; the merge closes the issue.

## Why this exists
Without a stable mapping, planning and delivery drift.

## First-principles explanation
- Branch: `<PROJ>-<issue_num>-<slug>` (e.g., `LRN-12-add-views`)
- Commit prefix: `[LRN-12]` (enforced by commit-msg hook)
- PR title: `LRN-12 — short summary`
- PR template references issue id and validation evidence

## Micro-concepts
- one-issue-one-branch (default), unless explicitly multi-issue
- never reuse branches after merge
- merge → comment on Plane issue with commit SHA → close

## UI view
Plane issue → comment thread shows linked commits.

## API / automation view
- Webhook from GitHub on PR merge → POST to Plane to comment + close.
- Commit-msg hook validates `[PROJ-\d+]` prefix.

## Workflow view
- Open issue → cut branch → commit → PR → validation → merge → close.

## Telemetry view
- `audit_event` on issue close
- `git.commit` span tied to `learning.stage` parent

## Critical thinking
- When does the 1-issue/1-branch rule break? (Hotfix; spike.)
- What does *missing* commit prefix tell you?
- Why is PR template more important than the commit message?

## Systems thinking
Plane is *intent*; Git is *artifact*. The mapping is the bridge.

## Agent/API perspective
Agents must produce a Plane issue id before they commit. No id, no commit.

## Ontology perspective
- Entities: `Issue`, `Branch`, `Commit`, `PR`
- Invariants: PR description contains issue id; merge triggers Plane comment + close.

## Practice session
See `practice/plane/intermediate/04-git-mapping.md`.

## Tool workflow
- Plane: comment thread captures Git activity
- Git/GitHub: hooks, PR template, action
- NocoBase: `pull_requests` audit collection
- VS Code: extension showing branch ↔ issue
- Obsidian: PR-to-doubt links
- Grafana: PR cycle-time panel
- Telemetry: `audit_event`
- Coding agent: id-first pipeline

## References
- Conventional Commits — https://www.conventionalcommits.org/ — naming convention
- GitHub Actions — https://docs.github.com/actions — automation

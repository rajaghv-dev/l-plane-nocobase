---
type: agent-map
stage: 10
domain: agent-operations
---

# Permission Map

Least-privilege matrix for every actor (user or agent role) on every resource.

## Resources

- Plane: `Workspace`, `Project`, `Issue`, `Cycle`, `Module`, `View`, `Label`
- NocoBase: each collection
- Git: repo, branch, tag, remote
- FS: working directory

## Matrix template

| Actor | Resource | Action | Allowed? | Conditions |
|---|---|---|---|---|
| `user:admin` | * | * | yes | — |
| `user:learner` | Plane | view/create/update | yes | own + visible |
| `user:learner` | NocoBase | view/create/update | yes | own |
| `agent-task-reader` | Plane Issue | view | yes | label `kind/agent-task` |
| `agent-task-reader` | NocoBase | view | yes | `agent_runs`, `tasks` |
| `agent-task-writer` | Plane Issue | update | yes | own runs |
| `agent-task-writer` | NocoBase | create/update | yes | `agent_runs`, `tasks` |
| `agent-task-writer` | Git | commit, push | conditional | local branch only, push needs approval |
| `agent-task-writer` | NocoBase | delete | no | — |
| `agent-task-publisher` | Git remote | push | yes | with approval |
| `agent-task-destroyer` | NocoBase | delete | yes | with approval |

## How to encode

- NocoBase ACL roles
- Plane API tokens scoped per role
- Git: branch protection + reviewer requirement
- FS: working dir only, no parent traversal

## Cross-links

- [[tool-map]]
- [[approval-map]]
- [[audit-map]]
- [[../domains/agent-operations]]

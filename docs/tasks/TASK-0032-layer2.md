---
id: TASK-0032
title: layer2
status: backlog
priority: normal
milestone: "later"
depends_on: [TASK-0021]
requirements: [SEC-001, SEC-004, SEC-009, SEC-012, RUN-002]
---

# layer2

## Objective

Evaluate optional tooling without changing the Layer 1 boundary.

## Scope

Deferred [Layer 2 concept](../concepts/DEVCONTAINER.md). No implementation before verified isolation and approval of the design.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Compare direct Layer 1 use and official Dev Container CLI inside Layer 1; record compatibility and limitations for Features, Compose, Testcontainers and nested privileges.
- [ ] Before adoption demonstrate that hooks, build commands, mounts, ports and run arguments remain inside the boundary without access to the trusted host Docker socket.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

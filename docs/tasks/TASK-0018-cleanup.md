---
id: TASK-0018
title: cleanup
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0016, TASK-0026]
requirements: [OPS-004, OPS-006, OPS-003, SEC-011, SEC-012]
---

# cleanup

## Objective

Implement temporary cleanup, timed cleanup and prune.

## Scope

See [Lifecycle](../LIFECYCLE.md); timer mechanism is proposed.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Verify expiration and explicit prune remove only eligible owned resources, including after interrupted cleanup.
- [ ] Verify active and persistent data are preserved unless the operator explicitly opts into permitted deletion; spoofed workload metadata cannot expand the deletion scope.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

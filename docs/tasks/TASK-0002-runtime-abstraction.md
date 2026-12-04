---
id: TASK-0002
title: runtime abstraction
status: backlog
priority: high
milestone: "0.1.0"
depends_on: []
requirements: [RUN-003, SEC-001, SEC-002, SEC-003, SEC-004, SEC-008, SEC-013]
---

# runtime abstraction

## Objective

Define a common Sysbox/gVisor adapter contract and fail-closed capability checks.

## Scope

Adapter contract for runtime selection, lifecycle, boundary capabilities and diagnostics; see [Runtimes](../RUNTIMES.md).

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Document adapter inputs, outputs, errors and required capabilities for both candidates without moving host policy into the runtime.
- [ ] Use trusted stubs to show selection of a capable adapter and refusal of unknown adapters and missing capabilities; never fall back silently.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

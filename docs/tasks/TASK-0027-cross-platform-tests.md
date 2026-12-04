---
id: TASK-0027
title: cross platform tests
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0018, TASK-0019, TASK-0023, TASK-0036]
requirements: [SEC-001, SEC-002, SEC-003, SEC-004, SEC-005, SEC-006, SEC-007, SEC-008, SEC-009, SEC-010, SEC-011, SEC-012, SEC-013, SEC-014, NET-001, NET-002, NET-003, NET-012, NET-016, NET-017, NET-018, PLAT-001, PLAT-002, OPS-001, OPS-002, OPS-003, OPS-004, OPS-005, OPS-006, RUN-001, RUN-002, RUN-003, VER-001]
---

# cross platform tests

## Objective

Run the full integrated test matrix across the mandatory targets.

## Scope

Debian 13, Ubuntu 24.04 and WSL2 amd64. Compare Sysbox and gVisor and validate any approved alternative with the same checks.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Run the same [matrix](../TESTING.md) on both candidates for each disposable target with the installable stack and trusted fixtures. Record unmet prerequisites that block tests. Check approved forwarding scope and default denial.
- [ ] Publish evidence per target, candidate and requirement, including rejected candidates. At least one runtime must pass every applicable mandatory check on each target; partial evidence or feasibility alone does not pass this task.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

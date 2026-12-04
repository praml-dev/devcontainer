---
id: TASK-0014
title: host isolation tests
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0006, TASK-0007]
requirements: [SEC-001, SEC-002, SEC-003, SEC-004, SEC-005, SEC-008, SEC-009, SEC-010, SEC-011, SEC-012, SEC-013, SEC-014, VER-001]
---

# host isolation tests

## Objective

Build and run the reusable host-isolation suite.

## Scope

Use disposable environments and trusted sentinels, not real secrets or untrusted project code.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Check actual outer privileges/namespaces/mounts; host socket, process, filesystem, management and credential sentinels are inaccessible from Layer 1 and privileged nested workloads.
- [ ] Verify authorized workspace access succeeds without allowing a host hook, unauthorized mount or host-side metadata change; test all resource ceilings with nested descendants and missing controls.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

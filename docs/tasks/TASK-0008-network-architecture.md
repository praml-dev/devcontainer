---
id: TASK-0008
title: network architecture
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0001]
requirements: [SEC-006, SEC-007, SEC-010, SEC-013, NET-001, NET-002, NET-003, NET-012, PLAT-002]
---

# network architecture

## Objective

Design host-side default deny and lifecycle ordering.

## Scope

See [Network](../NETWORK.md) and [OQ-02](../OPEN-QUESTIONS.md#oq-02-firewall-ordering-and-recovery).

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Document allowed service paths and denied zones including bridge/input/forwarding/NAT, peers, nested modes, IPv6 and WSL2 paths.
- [ ] Specify enforcement before attach/start, failure/restart/reload behavior and scoping to project networks; review against ADR-0004 and produce a testable expected-path matrix.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

---
id: TASK-0013
title: network tests
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0012]
requirements: [SEC-006, SEC-007, SEC-010, SEC-013, SEC-014, NET-001, NET-002, NET-003, NET-012, NET-016, NET-017, NET-018, VER-001]
---

# network tests

## Objective

Build and run the reusable network acceptance suite.

## Scope

Run with trusted fixtures before integration in the [full matrix](../TESTING.md).

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Test allowed DNS and HTTP(S) and all denied destination classes from the matrix with IPv4/IPv6, sandbox root, and privileged and inner host-network containers.
- [ ] Verify fail-closed behavior on missing controls, service loss and reload; record expected/observed results, including with proxy variables unset and inner firewall changed.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

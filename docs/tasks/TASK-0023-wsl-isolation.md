---
id: TASK-0023
title: wsl isolation
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0013, TASK-0014, TASK-0022, TASK-0025]
requirements: [PLAT-001, SEC-003, SEC-004, SEC-005, SEC-010, SEC-013, SEC-014, NET-001, NET-012, VER-001]
---

# wsl isolation

## Objective

Verify the WSL2-specific infrastructure boundary.

## Scope

Use disposable WSL2 amd64 candidate stacks; extend the common suites for both initial candidates and any approved alternative. Record evidence if a failing prerequisite blocks a case.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Show Windows filesystem, interop, Windows management services and protected resources of other distributions are unreachable from Layer 1 and nested workloads.
- [ ] Record enabled WSL integrations and the actual networking mode, and verify host/LAN/peer denial and restart behavior on that configuration. Unverified modes are not advertised as supported.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

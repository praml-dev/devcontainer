---
id: TASK-0016
title: cli
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0012, TASK-0015]
requirements: [OPS-002, OPS-004, SEC-009, SEC-012, SEC-013]
---

# cli

## Objective

Expose the PoC CLI and actionable preflight checks.

## Scope

The command set in [Lifecycle](../LIFECYCLE.md); timed cleanup and prune are TASK-0018.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Exercise doctor/create/start/stop/shell/list/remove/test against trusted fixtures in both checkout and system-wide modes.
- [ ] Doctor identifies missing runtime, mount, limit and policy prerequisites; start fails safely regardless of doctor status. Project inputs are never evaluated as host commands.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

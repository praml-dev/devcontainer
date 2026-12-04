---
id: TASK-0003
title: sysbox installation
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0002, TASK-0026]
requirements: [PLAT-001, PLAT-002, OPS-001, OPS-003, RUN-003, SEC-014]
---

# sysbox installation

## Objective

Validate Sysbox and its install paths on the two native Linux targets.

## Scope

Debian 13 and Ubuntu 24.04 amd64 in disposable VMs; WSL2 discovery is [TASK-0022](TASK-0022-wsl-feasibility.md).

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] On both native targets record kernel, engine and Sysbox versions, clean install and reuse of existing Sysbox; confirm the default Docker runtime and unrelated workloads are preserved wherever installation succeeds.
- [ ] Use trusted fixtures to check required runtime features; record failed combinations explicitly and route any unsatisfied mandatory target to TASK-0025. A negative result completes discovery, not platform qualification.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

---
id: TASK-0007
title: resource limits
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0002, TASK-0015]
requirements: [SEC-008, SEC-012, SEC-013, SEC-014]
---

# resource limits

## Objective

Enforce CPU, RAM and PID ceilings over nested workloads.

## Scope

Host-side enforcement and trusted bounded fixture tests independent of the full lifecycle.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Record approved accounting scope and numeric fixture limits from OQ-03; demonstrate CPU enforcement, memory enforcement and PID denial for workloads with descendants.
- [ ] Show workload root and lower-precedence config cannot raise limits and missing or ineffective enforcement prevents launch.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

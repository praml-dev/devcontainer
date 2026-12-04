---
id: TASK-0009
title: host firewall
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0008, TASK-0024]
requirements: [SEC-006, SEC-007, SEC-010, SEC-013, SEC-014, NET-001, NET-012, PLAT-002]
---

# host firewall

## Objective

Implement the host boundary before workload startup.

## Scope

Use a disposable engine and trusted fixtures independent of the full lifecycle.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Demonstrate project-scoped default deny for host/LAN/peer/direct Internet/management traffic; cover bridge, forwarding, NAT and IPv6 or verified IPv6 disablement.
- [ ] Show no exposure with missing rules, engine or firewall reload, and interrupted setup; unrelated Docker networks retain expected access.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

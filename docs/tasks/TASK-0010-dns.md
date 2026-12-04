---
id: TASK-0010
title: dns
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0009]
requirements: [SEC-006, SEC-013, NET-002, NET-012, NET-018]
---

# dns

## Objective

Provide only the controlled DNS path.

## Scope

Host-side dnsmasq and operator-owned upstream configuration.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Show sandbox queries succeed through dnsmasq over UDP and TCP and fail directly to other resolvers, including IPv6 where enabled.
- [ ] Verify resolver outage does not open a direct path and project inputs cannot alter upstream policy. DNS tunneling prevention is not required.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

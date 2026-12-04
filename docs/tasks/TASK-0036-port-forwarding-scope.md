---
id: TASK-0036
title: port forwarding scope
status: blocked
priority: high
milestone: "0.1.0"
depends_on: [TASK-0005]
requirements: [OPS-005, SEC-010, SEC-013, NET-001, PLAT-001]
---

# Port forwarding scope

## Objective

Resolve the release placement and verification of accepted localhost-only forwarding.

## Scope

[OQ-05](../OPEN-QUESTIONS.md#oq-05-port-forwarding-scope), including the loopback boundary on WSL2. Forwarding is disabled by default.

## Out of scope

Wildcard/LAN/peer exposure or changing the accepted controls without approval.

## Acceptance criteria

- [ ] Obtain human approval of the release scope. Update requirements notes, roadmap, network and test matrix together. No silent waiver of OPS-005.
- [ ] If required for 0.1.0, track the approved implementation as a prerequisite to the integrated matrix; verify explicit localhost-only access and deny wildcard, peer and LAN access on all required configurations, including the actual Windows/WSL paths. If scheduled later, record its approved milestone and verify no forwarding is enabled in the PoC.

## Implementation notes

Blocked on scope and loopback-boundary approval. No implementation authorized by this task.

## Verification

Pending.

## Result

Pending.

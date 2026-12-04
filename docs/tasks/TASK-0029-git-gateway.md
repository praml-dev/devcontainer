---
id: TASK-0029
title: git gateway
status: backlog
priority: normal
milestone: "later"
depends_on: [TASK-0021]
requirements: [SEC-005, SEC-006, SEC-010, SEC-012, NET-001]
---

# git gateway

## Objective

Evaluate restricted Git SSH gateways after the verified PoC.

## Scope

Deferred [Git gateway concept](../concepts/GIT-GATEWAY.md). Any exception to current egress policy needs approval.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Document the credential and repository trust model, independent upstream resolution and host-key pinning on both hops.
- [ ] Before adoption, show real keys remain outside the sandbox, only validated Git operations are accepted, and shell, forwarding, management and unapproved network paths remain denied.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

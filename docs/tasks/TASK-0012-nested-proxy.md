---
id: TASK-0012
title: nested proxy
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0006, TASK-0010, TASK-0011]
requirements: [SEC-006, SEC-007, NET-002, NET-003, NET-012, RUN-002]
---

# nested proxy

## Objective

Wire approved DNS and proxy paths for nested Docker.

## Scope

Cover both inner daemon operations and traffic from nested containers.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Demonstrate inner daemon registry access through approved DNS/proxy and nested fixture DNS plus allowlisted HTTP(S).
- [ ] With proxy settings removed or changed, direct access remains denied in ordinary, privileged and inner host-network modes.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

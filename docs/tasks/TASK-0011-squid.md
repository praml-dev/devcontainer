---
id: TASK-0011
title: squid
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0009]
requirements: [SEC-006, SEC-007, SEC-010, SEC-012, NET-003, NET-016, NET-017]
---

# squid

## Objective

Provide allowlisted HTTP(S) through Squid.

## Scope

Operator-managed package domains; no future gateway exceptions.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Verify allowlisted HTTP and HTTPS succeed without proxy authentication or TLS interception; deny nonallowlisted names, IP literals and protected resolved destinations including changed DNS answers.
- [ ] Show proxy errors or unavailability do not create direct access, and workload settings cannot change the allowlist.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

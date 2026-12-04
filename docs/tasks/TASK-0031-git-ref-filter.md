---
id: TASK-0031
title: git ref filter
status: backlog
priority: normal
milestone: "later"
depends_on: [TASK-0029]
requirements: [SEC-006, SEC-011, SEC-012, NET-001]
---

# git ref filter

## Objective

Evaluate additional Git ref policy for an approved gateway.

## Scope

Deferred ref-filter proposal in the [Git gateway concept](../concepts/GIT-GATEWAY.md).

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Obtain review of the proposed ref allowlist and protocol-level enforcement; SSH command validation alone is insufficient.
- [ ] If adopted, exercise permitted and forbidden pushes including mixed multi-ref requests; reject the whole forbidden request and preserve upstream protections.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

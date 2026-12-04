---
id: TASK-0024
title: firewall detection
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0008]
requirements: [SEC-006, SEC-013, NET-012, PLAT-002]
---

# firewall detection

## Objective

Detect the active Docker firewall backend before applying policy.

## Scope

Do not infer daemon behavior solely from installed tools. Legacy support is conditional on evidence.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Use disposable fixtures to distinguish native nftables, iptables-nft and legacy and record which configurations are verified.
- [ ] Reject ambiguous/unknown/unsupported configurations without launching workloads or installing rules against the wrong backend.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

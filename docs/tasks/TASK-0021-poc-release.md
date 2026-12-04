---
id: TASK-0021
title: poc release
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0020, TASK-0025, TASK-0027]
requirements: [SEC-001, SEC-002, SEC-003, SEC-004, SEC-005, SEC-006, SEC-007, SEC-008, SEC-009, SEC-010, SEC-011, SEC-012, SEC-013, SEC-014, SEC-015, NET-001, NET-002, NET-003, NET-012, NET-016, NET-017, NET-018, PLAT-001, PLAT-002, OPS-001, OPS-002, OPS-003, OPS-004, OPS-005, OPS-006, RUN-001, RUN-002, RUN-003, DOC-001, VER-001]
---

# poc release

## Objective

Gate 0.1.0 on reviewed evidence for every mandatory requirement.

## Scope

[Test matrix](../TESTING.md), accepted requirements and approved release scope; no deferred feature implementation.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Publish a requirement-to-evidence checklist with successful results for Debian 13, Ubuntu 24.04 and WSL2 amd64, including actual runtime/backend versions. Record the comparison and select default runtime(s) only from verified configurations; native Ubuntu evidence cannot substitute for WSL2.
- [ ] Block release and untrusted use on required failures, skips, unresolved controls or unsupported target configurations. Document any approved deferred requirement scope without waiving it silently.
- [ ] Review trusted-fixture use, release-cache separation and human approval; do not infer isolation from documentation, CI or feasibility alone.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

---
id: TASK-0006
title: nested docker
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0005]
requirements: [RUN-001, RUN-002, SEC-001, SEC-002, SEC-003]
---

# nested docker

## Objective

Demonstrate the inner daemon works within Layer 1.

## Scope

Use the constrained lifecycle with trusted offline fixtures; outbound dependencies are covered by TASK-0012.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Boot systemd, open an unprivileged user shell with sandbox-local sudo, and run ordinary and privileged nested fixture containers via the inner daemon.
- [ ] Verify separate inner Docker storage and absence of the outer engine socket; outer workload is nonprivileged and does not share host namespaces.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

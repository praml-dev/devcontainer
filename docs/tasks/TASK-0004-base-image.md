---
id: TASK-0004
title: base image
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0001]
requirements: [RUN-001, RUN-002, SEC-009, SEC-015]
---

# base image

## Objective

Build the trusted Debian 13 sandbox image.

## Scope

Image inputs and component checks; integrated boot and isolation are tested after the runtime and policy are wired.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Build from trusted project-owned instructions and reviewed base-image inputs without running workload scripts or using writable untrusted caches.
- [ ] Check image identity and verify Debian 13, systemd, a normal user with passwordless sudo inside the sandbox, and the inner Docker engine are present.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

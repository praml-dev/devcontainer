---
id: TASK-0005
title: sandbox lifecycle
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0003, TASK-0004, TASK-0007, TASK-0009]
requirements: [SEC-001, SEC-002, SEC-003, SEC-004, SEC-010, SEC-011, SEC-012, SEC-013, OPS-004]
---

# sandbox lifecycle

## Objective

Integrate constrained lifecycle and data handling.

## Scope

Named sandboxes and workspace/inner-engine storage; see [Lifecycle](../LIFECYCLE.md). Use trusted offline fixtures for component checks before DNS and Squid integration; do not expose this mode for untrusted workloads.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Exercise named temporary and persistent sandboxes with authorized workspace and inner storage. Stop/start preserves data; remove preserves persistent data unless explicit deletion is authorized.
- [ ] Prove no start or restart without required runtime capabilities, host policy and limits; no outer privileged mode, host socket, shared host namespace or arbitrary mount.
- [ ] Reject unauthorized mappings (including paths resolving outside allowed storage) and ensure workspace changes cannot authorize deletion or access to unrelated resources.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

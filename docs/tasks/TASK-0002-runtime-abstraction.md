---
id: TASK-0002
title: runtime abstraction
status: done
priority: high
milestone: "0.1.0"
depends_on: []
requirements: [RUN-001, RUN-002, RUN-003, SEC-001, SEC-002, SEC-003, SEC-004, SEC-006, SEC-008, SEC-013]
---

# runtime abstraction

## Objective

Define a common Sysbox/gVisor adapter contract and fail-closed capability checks.

## Scope

Sourceable runtime preflight for explicit selection, read-only registration and mandatory capability detection. Document the future lifecycle caller's responsibilities; see [Runtimes](../RUNTIMES.md#adapter-contract).

## Out of scope

Runtime installation/configuration, production capability evidence, host policy, sandbox lifecycle and compatibility or isolation claims.

## Acceptance criteria

- [x] Document adapter inputs, outputs, errors and required capabilities for both candidates without moving host policy into the runtime.
- [x] Use trusted stubs to show explicit selection of either capable candidate and refusal of unknown, unregistered or incapable candidates with no fallback.
- [x] Obtain human review of the implementation.

## Implementation notes

`lib/runtimes/runtime.sh` maps the two candidate IDs to their Docker registration keys and checks the same mandatory capability list for both. It produces an explicit Docker argument only on success. Future tasks must supply validated capability evidence and enforce the independent Layer 0 controls.

## Verification

- `bash tests/runtime_test.sh`: 32/32 passed with GNU Bash 5.2.37 on Linux x86_64. The trusted stubs verified both candidates, each missing capability on both, Docker/probe errors, invalid input, exact registration matching, and no retry or fallback. No Docker engine, real runtime, or sandbox was used.
- `bash -n` passed for `lib/runtimes/runtime.sh`, `tests/runtime_test.sh`, and `tests/fixtures/docker`. `git diff --check` passed. ShellCheck, shfmt and Bats were unavailable and were not installed.

## Result

Completed after static review and operator-confirmed integration on main. Only the preflight control flow is verified; runtime compatibility and isolation remain unverified on all mandatory targets.

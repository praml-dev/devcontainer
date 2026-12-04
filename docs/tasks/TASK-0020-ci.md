---
id: TASK-0020
title: ci
status: backlog
priority: high
milestone: "0.1.0"
depends_on: [TASK-0001]
requirements: [DOC-001, SEC-009, SEC-014, SEC-015, VER-001]
---

# ci

## Objective

Define and adopt reviewed static/unit checks and CI boundaries.

## Scope

ShellCheck, shfmt, Bats and GitHub Actions are proposed, not accepted architecture.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Record approved tooling and demonstrate a passing fixture and a failure visible to review.
- [ ] Validate documentation references and task graph in the chosen check set; separate static checks from disposable isolation runs. Untrusted changes must not use a trusted host, privileged workflow or writable release cache.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

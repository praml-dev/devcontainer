---
id: TASK-0025
title: alternative runtime
status: backlog
priority: high
milestone: "0.0.2"
depends_on: [TASK-0002]
requirements: [PLAT-001, RUN-001, RUN-002, RUN-003, SEC-001, SEC-002, SEC-013]
---

# alternative runtime

## Objective

Evaluate gVisor alongside Sysbox during the initial PoC; investigate further alternatives if neither meets mandatory requirements.

## Scope

See linked project architecture, requirements and roadmap.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Evaluate gVisor alongside Sysbox during the initial PoC; investigate further alternatives if neither meets mandatory requirements.
- [ ] Run equivalent systemd, sudo, nested Docker, Compose, Testcontainers and storage tests on all three platforms.
- [ ] Record required flags, compatibility gaps, performance and security tradeoffs.
- [ ] Record verification evidence and limitations; propose runtime selection without weakening mandatory controls.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

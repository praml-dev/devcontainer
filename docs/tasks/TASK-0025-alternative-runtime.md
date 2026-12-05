---
id: TASK-0025
title: alternative runtime
status: backlog
priority: high
milestone: "0.0.2"
depends_on: [TASK-0003, TASK-0004, TASK-0022]
requirements: [PLAT-001, RUN-001, RUN-002, RUN-003, SEC-001, SEC-002, SEC-013, SEC-014, VER-001, RUN-004]
---

# alternative runtime

## Objective

Evaluate Sysbox and gVisor in parallel and identify any mandatory target with no viable candidate.

## Scope

Early candidate adapters and comparative evidence under [ADR-0008](../adr/0008-comparative-runtime-poc.md). Use trusted component fixtures without depending on the integrated lifecycle; final qualification belongs to the full matrix.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Mandatory workload gate: MariaDB 10.4, 11.8 LTS and 12.3 LTS, Microsoft SQL Server 2022 and 2025, IBM Db2 LUW 12.1, Microsoft Edge Stable and Google Chrome Stable must each run successfully as nested Docker containers inside the candidate sandbox on every mandatory platform. Verify database readiness and SQL read/write, and browser headless WebDriver navigation against a local fixture. A reproducible incompatibility in any workload disqualifies the candidate; no bypass of outer isolation or host Docker socket. Pin image versions/digests and record configuration, logs and results. Pin exact patch versions and image digests for each run; browser Stable channels are proposed pending operator confirmation. MariaDB 10.4 is a mandatory legacy compatibility target, not a supported production recommendation. Eight workload variants across two runtimes and three mandatory platforms yield 48 matrix entries for a full comparison; a disqualified runtime need not complete remaining entries if the failure is reproducible and documented. No workload compatibility verified yet.

- [ ] Exercise both candidates with equivalent trusted fixtures on all mandatory targets: systemd, sudo, nested Docker, Compose, representative Testcontainers and persistent storage. Document prerequisites, unsupported cases, runtime-specific flags, performance and security tradeoffs.
- [ ] Recommend which candidates proceed to the full matrix without selecting an unverified default. If neither candidate qualifies on a target, evaluate further options against the same requirements; seek approval and add any necessary implementation and verification tasks as prerequisites for integration and target-specific evidence.

## Implementation notes

Pending refinement before implementation.

## Verification

Pending.

## Result

Pending.

---
id: TASK-0022
title: wsl feasibility
status: in-progress
priority: high
milestone: "0.0.2"
depends_on: [TASK-0001]
requirements: [PLAT-001, RUN-001, RUN-002, RUN-003, SEC-013, SEC-014]
---

# wsl feasibility

## Objective

Compare Sysbox and gVisor feasibility on WSL2 early.

## Scope

Early disposable WSL2 amd64 experiments for both candidates; proposed Ubuntu 24.04 guest, native Docker Engine and systemd.

## Out of scope

Unrelated changes and weakening security controls.

## Acceptance criteria

- [ ] Record Windows/WSL, distro, kernel, engine, runtime and network mode; test both candidates for cgroups, namespaces, mounts, systemd and nested workload prerequisites with trusted fixtures.
- [ ] Record proven capabilities and blockers with evidence; send failures to TASK-0025. Do not equate feasibility with WSL2 isolation or use on untrusted workloads.

## Implementation notes

Pending refinement before implementation.

## Verification

Operator-reported 2026-12-05: gVisor release-20261130.0 (OCI spec 1.2.1), archive SHA512 check passed, standalone `runsc --rootless --network=none do` echo, uname and dmesg succeeded on Debian 13.8 and Ubuntu 24.04 WSL2. Both reported 4.19.0-gvisor and Ready. WSL Bash emitted a compdef startup configuration error. No Docker registration, systemd, nested Docker, resource enforcement or isolation verification. Standalone do is not the intended production boundary; use trusted fixtures only.

## Result

Partial feasibility evidence only; remaining acceptance criteria pending.

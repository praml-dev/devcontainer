# Runtimes

[ADR-0008](adr/0008-comparative-runtime-poc.md) supersedes Sysbox-first and requires evaluating Sysbox and gVisor (runsc) in parallel through a common adapter contract and equivalent tests. [ADR-0005](adr/0005-platforms.md) requires all three amd64 targets. Neither candidate is verified and no default is selected.

| Target | Status |
|---|---|
| Debian 13 Linux host | Mandatory; both candidates unverified |
| Ubuntu 24.04 Linux host | Mandatory; both candidates unverified |
| WSL2 | Mandatory, not interchangeable with native Ubuntu; early comparison and Windows-boundary tests pending |

Proposed WSL2 configuration: Ubuntu 24.04 guest with systemd and native Docker Engine. Exact Windows/WSL versions, guest and networking mode remain open. WSL1 is excluded; Docker Desktop and remote engines are outside the initial plan. Verify kernel features, cgroups, namespaces, mounts and nested privileged workloads. No Windows mounts, interop or management sockets may cross into the sandbox.

## Candidate comparison

| Aspect | Sysbox | gVisor |
|---|---|---|
| Isolation mechanism | Shared host kernel with additional namespace isolation | Userspace kernel reduces direct host syscall exposure |
| Nested Docker and systemd | Primary use case; verify on each target | Docker-in-Docker documented; systemd and compatibility need testing |
| Filesystem and networking | Expected higher Linux compatibility; measure it | Potential overhead and feature restrictions; measure them |

Record required flags, storage drivers, cgroups, port behavior and measured security, compatibility and operational tradeoffs. gVisor-specific inner daemon networking settings and capability needs are investigation items, not approved defaults. Never weaken the host boundary. Prefer gVisor only if verification shows it satisfies all mandatory requirements and its security benefits outweigh measured compatibility and operating costs; this is a selection proposal, not a predetermined default.

If neither candidate qualifies on a required target, [evaluate further alternatives](tasks/TASK-0025-alternative-runtime.md) (e.g. Incus, rootless Docker/Podman, Kata, VM-backed runtimes) against the same requirements. An evaluation is not approval or a verified fallback. A target with no verified runtime blocks the PoC release; it cannot be dropped or replaced by a weaker mode.

Upstream: [Sysbox](https://github.com/nestybox/sysbox), [gVisor](https://github.com/google/gvisor), [Docker in gVisor](https://gvisor.dev/docs/tutorials/docker-in-gvisor/).

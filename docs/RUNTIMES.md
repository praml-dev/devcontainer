# Runtimes

[ADR-0008](adr/0008-comparative-runtime-poc.md) supersedes Sysbox-first and requires evaluating Sysbox and gVisor (runsc) in parallel through a common adapter contract and equivalent tests. [ADR-0005](adr/0005-platforms.md) requires all three amd64 targets. Neither candidate is verified and no default is selected.

| Target | Status |
|---|---|
| Debian 13 Linux host | Mandatory; both candidates unverified |
| Ubuntu 24.04 Linux host | Mandatory; both candidates unverified |
| WSL2 | Mandatory, not interchangeable with native Ubuntu; early comparison and Windows-boundary tests pending |

Proposed WSL2 configuration: Ubuntu 24.04 guest with systemd and native Docker Engine. Exact Windows/WSL versions, guest and networking mode remain open. WSL1 is excluded; Docker Desktop and remote engines are outside the initial plan. Verify kernel features, cgroups, namespaces, mounts and nested privileged workloads. No Windows mounts, interop or management sockets may cross into the sandbox.

## Adapter contract

[`lib/runtimes/runtime.sh`](../lib/runtimes/runtime.sh) is a sourceable Bash library for trusted Layer 0 code, not an operator CLI. Its preflight is `devc_runtime_require <candidate> <probe-function>`. Select `sysbox` (Docker key `sysbox-runc`) or `gvisor` (Docker key `runsc`) explicitly. Names are exact and case-sensitive. There is no default, custom alias, or fallback to another candidate or `runc`.

The adapter queries Docker's runtime registrations using read-only `docker info` in the caller's trusted context. A registered key is not proof of runtime identity, capability, or isolation. The caller must pass a function defined by trusted host code, never a project-supplied command or function name. The adapter calls it as `probe_function <candidate> <docker-key> <capability>` for each of the following mandatory capabilities:

| Capability | Evidence the probe must require |
|---|---|
| `systemd` | The trusted Debian 13 image can boot systemd. |
| `nested_docker` | A sandbox-local engine can run nested workloads without the physical host socket. |
| `unprivileged_outer` | The runtime supports the workload without privileged outer mode. |
| `isolated_namespaces` | The workload does not share host namespaces. |
| `controlled_mounts` | Only authorized storage mappings are needed; no host filesystem or socket exposure outside those mappings. |
| `descendant_limits` | Host-side CPU, RAM, and PID ceilings can cover nested descendants. |

The probe explicitly returns `0` only with evidence for the selected runtime, daemon, and target configuration; return `1` for missing or unverified capability, and any other nonzero status for a probe error. The adapter runs each probe in a subshell and discards probe stdout. Probes must check errors explicitly rather than relying on `set -e`. No production capability probe is supplied by TASK-0002: registration alone is insufficient and no missing probe is accepted.

On success the adapter returns `0` and prints exactly one Docker argument, `--runtime=sysbox-runc` or `--runtime=runsc`. On failure it prints no stdout, reports diagnostics on stderr, and returns `2` for bad arguments or an unknown candidate, or `1` for unavailable registration, capability, or probe. Future lifecycle code must check the exit status, use the result as one argument when creating the sandbox on the same trusted engine, and refuse rather than retry with a default on failure. Revalidate prerequisites before start/restart. The adapter does not validate shell or engine provenance, authorize launch, apply limits/mounts, or configure network/security policy. Those controls belong to trusted Layer 0 and are required independently of runtime preflight.

## Candidate comparison

| Aspect | Sysbox | gVisor |
|---|---|---|
| Isolation mechanism | Shared host kernel with additional namespace isolation | Userspace kernel reduces direct host syscall exposure |
| Nested Docker and systemd | Primary use case; verify on each target | Docker-in-Docker documented; systemd and compatibility need testing |
| Filesystem and networking | Expected higher Linux compatibility; measure it | Potential overhead and feature restrictions; measure them |

Record required flags, storage drivers, cgroups, port behavior and measured security, compatibility and operational tradeoffs. gVisor-specific inner daemon networking settings and capability needs are investigation items, not approved defaults. Never weaken the host boundary. Prefer gVisor only if verification shows it satisfies all mandatory requirements and its security benefits outweigh measured compatibility and operating costs; this is a selection proposal, not a predetermined default.

If neither candidate qualifies on a required target, [evaluate further alternatives](tasks/TASK-0025-alternative-runtime.md) (e.g. Incus, rootless Docker/Podman, Kata, VM-backed runtimes) against the same requirements. An evaluation is not approval or a verified fallback. A target with no verified runtime blocks the PoC release; it cannot be dropped or replaced by a weaker mode.

Upstream: [Sysbox](https://github.com/nestybox/sysbox), [gVisor](https://github.com/google/gvisor), [Docker in gVisor](https://gvisor.dev/docs/tutorials/docker-in-gvisor/).

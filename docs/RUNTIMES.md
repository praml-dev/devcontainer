# Runtimes

Evaluate Sysbox and gVisor (runsc) in parallel during the initial PoC; validate on Debian 13 and Ubuntu 24.04, and investigate WSL2 early. WSL2 is mandatory, WSL1 excluded. Proposed WSL default: Ubuntu 24.04 with native Docker Engine and systemd; Docker Desktop and remote engines out of initial scope. Verify kernel features, cgroups, user namespaces, mount support and nested privileged containers. No Windows mounts, interop or management sockets in sandbox. If neither candidate meets mandatory requirements, evaluate Incus, rootless Docker/Podman, Kata or VM-backed alternatives against identical requirements. No fallback that weakens isolation. Both candidates remain unverified. No default runtime is selected yet.

## Candidate comparison

| Aspect | Sysbox | gVisor |
|---|---|---|
| Isolation | Shared host kernel, namespaces and additional isolation | Userspace kernel reduces direct host syscall exposure |
| Nested Docker and systemd | Primary use case | Docker-in-Docker documented; systemd and compatibility need testing |
| Filesystem and networking | Expected higher Linux compatibility | Potential overhead and feature restrictions |
| WSL2 | Unverified | Unverified |

Use the same acceptance tests and record versions, required flags, storage drivers, port mapping, cgroups, security tradeoffs and performance. gVisor's documented nested Docker configuration may require disabling inner Docker iptables/ip6tables and enabling runtime-specific networking capabilities; these are investigation items, not approved defaults. Never weaken the outer boundary. Verify Compose and representative Testcontainers workloads, persistent storage, sudo and systemd. Prefer gVisor if all mandatory requirements are satisfied and its security advantages outweigh measured compatibility and operational costs. Otherwise select a verified candidate per platform. No unverified fallback.

Upstream: [Sysbox](https://github.com/nestybox/sysbox), [gVisor](https://github.com/google/gvisor), [Docker in gVisor](https://gvisor.dev/docs/tutorials/docker-in-gvisor/).

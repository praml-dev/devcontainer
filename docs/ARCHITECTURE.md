# Architecture

```mermaid
flowchart TD
  H[Layer 0: trusted Linux host / devc] --> R[Replaceable runtime: Sysbox or gVisor]
  H --> N[Host firewall / DNS / Squid]
  R --> S[Layer 1: Debian 13 / systemd / sudo / Docker]
  S --> D[Nested Docker workloads]
  S -. later .-> L[Layer 2: optional tools or Dev Container client]
  S --> N
```

- **Layer 0 — trusted control plane.** Owns launch, storage mapping, limits and egress policy. It never evaluates untrusted project scripts, mounts host credentials into the sandbox or delegates enforcement to an inner daemon. On WSL2, the distribution running the native engine (if the proposed setup is selected) is on the trusted side; Windows and other WSL distributions are protected infrastructure, not sandbox resources.
- **Layer 1 — generic sandbox.** A trusted Debian 13 base image boots systemd and supplies a normal user with passwordless sudo *inside* the sandbox. Treat root and all descendants as untrusted. The inner Docker daemon belongs exclusively to that sandbox; no host socket or namespaces are shared. Its privileged containers must still be confined by the outer boundary.
- **Layer 2 — deferred.** Optional Dev Container tooling and agent integrations are not PoC features; no Layer 2 implementation before isolation is verified. Direct use of Layer 1 does not require Layer 2.

[Sysbox and gVisor are initial candidates](RUNTIMES.md) under ADR-0008; neither is selected or verified. The common runtime adapter is replaceable; mandatory policy and verification do not change with the runtime. Debian 13, Ubuntu 24.04 and WSL2 are all mandatory amd64 targets. The Debian 13 sandbox image is separate from the choice of host or WSL guest.

The Bash [runtime preflight](RUNTIMES.md#adapter-contract) lives under `lib/runtimes`. It does not configure host policy or launch workloads. A Bash `devc` CLI, Docker Compose for trusted persistent services, and Docker labels and trusted metadata rather than a database remain implementation proposals. Dynamic profiles are later. See [ADRs](adr/README.md) for accepted decisions and [Open questions](OPEN-QUESTIONS.md) for undecided implementation details.

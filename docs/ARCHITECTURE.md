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

Bash host CLI, Docker Compose for trusted persistent services, Docker labels and metadata rather than a database. Build trusted base images; dynamic profiles later. Never interpret or execute untrusted project scripts on the physical host. Inner Docker belongs exclusively to the sandbox. Runtime adapters for Sysbox and gVisor under lib/runtimes; host policy independent of runtime. Layer 2 is deferred, including official Dev Container CLI and any agent integration. No physical Docker socket inside sandbox. Debian 13 and Ubuntu 24.04 hosts plus WSL2 required; amd64 first.

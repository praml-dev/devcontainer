# Roadmap

Version labels below are proposed checkpoints, not acceptance evidence or task dependencies. Task frontmatter records an intended milestone; the `0.1.0` gate includes earlier prerequisites.

- 0.0.1: documentation and backlog, pending human review.
- 0.0.2: comparative Sysbox/gVisor smoke tests with trusted fixtures, base image checks and early WSL2 feasibility.
- 0.0.3: firewall design, backend detection and enforcement with trusted fixtures.
- 0.0.4: DNS and Squid, integrated lifecycle and nested Docker.
- 0.0.5: comparative runtime, isolation and lifecycle evidence on all three mandatory amd64 targets.
- 0.1.0: installable, verified Layer 0/1 PoC; [release evidence](tasks/TASK-0021-poc-release.md) required for Debian 13, Ubuntu 24.04 and WSL2. No untrusted workloads before the applicable isolation checks pass.

Evaluate further runtimes if neither initial candidate qualifies on a mandatory target; no default is selected without verification. Still unresolved: [the supported WSL2 configuration](OPEN-QUESTIONS.md#oq-01-platform-and-runtime-support) and [port forwarding release placement](OPEN-QUESTIONS.md#oq-05-port-forwarding-scope).

Later: [deferred concepts](concepts/README.md), ARM64 and additional runtimes beyond what is needed to meet the mandatory platform gate. No Layer 2 implementation before Layer 0/1 isolation is verified.

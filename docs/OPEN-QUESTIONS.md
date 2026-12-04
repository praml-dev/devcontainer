# Open questions

These are unresolved; none authorizes a weaker default, a supported-platform claim or a new architecture decision.

## OQ-01 Platform and runtime support

Which Sysbox, gVisor, Docker and kernel versions work on each mandatory amd64 target? Which Windows/WSL versions, guest and networking modes will be supported? How will a production capability probe obtain and invalidate evidence for the actual daemon, registered runtime implementation and target configuration as they change? Compare both candidates and select a default only after verification. If neither candidate qualifies on a target, which approved alternative can pass the same gates without a silent fallback? [TASK-0003](tasks/TASK-0003-sysbox-installation.md), [TASK-0022](tasks/TASK-0022-wsl-feasibility.md), [TASK-0025](tasks/TASK-0025-alternative-runtime.md).

## OQ-02 Firewall ordering and recovery

Which backends can be supported, and what startup/reload/recovery mechanism proves there is no exposure while the engine, firewall or policy services are unavailable? Which network ranges, allowlist and DNS upstreams are safe for the supported environments? [TASK-0008](tasks/TASK-0008-network-architecture.md), [TASK-0024](tasks/TASK-0024-firewall-detection.md).

## OQ-03 Resource defaults and accounting

What are the operator defaults for CPU, RAM and PIDs? Does the implementation also need a host-wide aggregate ceiling across sandboxes in addition to accounting for each sandbox and all its descendants? Define measurable limits before claiming enforcement. [TASK-0007](tasks/TASK-0007-resource-limits.md).

## OQ-04 Storage and trusted inputs

What storage roots, mount validation and ownership records will permit operator-authorized workspaces without exposing host paths or trusting project metadata? What config schema and precedence rules fit that model, including WSL2 and runtime-specific limitations? [TASK-0005](tasks/TASK-0005-sandbox-lifecycle.md), [TASK-0015](tasks/TASK-0015-configuration.md), [TASK-0026](tasks/TASK-0026-installation-ownership.md).

## OQ-05 Port forwarding scope

OPS-005 is accepted, but the original network design placed forwarding later while the test plan expected it. Is verified localhost-only forwarding required for 0.1.0, or is a reviewed post-PoC milestone intended? Which loopback listeners (Linux guest and Windows side on WSL2) are authorized? Keep forwarding disabled until the decision; do not treat the documentation conflict as a waiver. [TASK-0036](tasks/TASK-0036-port-forwarding-scope.md).

## OQ-06 Installation and host privilege

How should Docker-group operators manage host rules safely? What are the preflight, approval and rollback procedures if dependency installation needs a Docker restart, without silently compromising coexistence? What dependency and base-image provenance or pinning rules must be adopted before distribution? [TASK-0017](tasks/TASK-0017-install-uninstall.md), [TASK-0019](tasks/TASK-0019-docker-coexistence.md).

## Deferred, not release blockers

Layer 2 tooling and future gateways/caches can be reconsidered after Layer 0/1 verification. Their design choices are not needed for this PoC. See [deferred concepts](concepts/README.md).

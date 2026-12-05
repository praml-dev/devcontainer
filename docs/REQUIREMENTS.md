# Requirements

These requirements state accepted targets and spell out their verification obligations; none is a verified runtime claim. See [accepted ADRs](adr/README.md), the [threat model](THREAT-MODEL.md) and the [test matrix](TESTING.md).

| ID | Requirement |
|---|---|
| SEC-001 | No physical host Docker socket |
| SEC-002 | No privileged outer container |
| SEC-003 | No host namespaces |
| SEC-004 | Only explicitly authorized workspace/storage mappings; project inputs cannot grant arbitrary host filesystem access. |
| SEC-005 | Keep infrastructure credentials (including provider credentials and host credential sockets) outside the sandbox and its descendants. |
| SEC-006 | Network policy enforced outside sandbox |
| SEC-007 | No direct Internet access |
| SEC-008 | Operator-controlled CPU, RAM and PID ceilings enforced outside the workload, including all nested descendants. |
| SEC-009 | Never execute untrusted project code, hooks or build steps on the trusted host side of the boundary. |
| SEC-010 | Deny access to host, runtime and infrastructure management APIs and sockets, including on WSL2. |
| SEC-011 | Treat workspace, cached data and other workload-controlled inputs as untrusted across the host boundary. |
| SEC-012 | Only trusted operators set security policy. Project data, profiles selected by projects and untrusted overrides cannot weaken policy or limits or confer ownership of host resources. |
| SEC-013 | Refuse start and restart when mandatory controls cannot be established; a running sandbox must not gain access on control failure or reload. |
| SEC-014 | Use only trusted verification fixtures until mandatory isolation checks pass for the target configuration; use dedicated disposable environments for runtime verification. |
| SEC-015 | Trusted release builds never consume writable untrusted caches. |
| NET-001 | Default deny including host, LAN and peer sandboxes |
| NET-002 | Controlled DNS only |
| NET-003 | External HTTP(S) only via the operator-managed Squid allowlist. Deny IP literals and private/internal destinations, including after DNS resolution changes. |
| NET-012 | Same policy for nested containers and IPv6 |
| NET-016 | No TLS interception |
| NET-017 | No proxy authentication |
| NET-018 | DNS exfiltration filtering not required |
| PLAT-001 | Debian 13 Linux host, Ubuntu 24.04 Linux host and WSL2 are three mandatory amd64 targets. WSL1 is excluded. On WSL2 the boundary also denies Windows filesystem, interop and management access. |
| PLAT-002 | Existing Docker workloads unaffected |
| OPS-001 | Existing or automatic Docker and selected runtime installation (Sysbox/gVisor candidates) |
| OPS-002 | CLI system-wide or from checkout; Docker group trusted |
| OPS-003 | Idempotent install and uninstall; preserve unrelated resources |
| OPS-004 | Temporary and persistent sandboxes; configurable storage |
| OPS-005 | Port forwarding must be explicitly requested and bind only to localhost. Disabled until implemented and verified; its release placement needs approval (see [OQ-05](OPEN-QUESTIONS.md#oq-05-port-forwarding-scope)). |
| OPS-006 | Timed cleanup and prune |
| RUN-001 | Debian 13 base, systemd, normal user with passwordless sudo |
| RUN-002 | Nested Docker without host socket |
| RUN-003 | Replaceable runtime |

## Project process

| ID | Requirement |
|---|---|
| DOC-001 | Keep decisions, requirements, deferred work and tasks traceable in Markdown; record actual verification evidence and obtain human review. |
| VER-001 | Record results for every required check on each advertised target configuration before releasing a verified PoC. Static and unit checks do not substitute for runtime evidence. |

Storage quotas are optional; disk exhaustion is an accepted risk. Deferred [concepts](concepts/README.md) are not accepted requirements.

## Mandatory workload compatibility

- **RUN-004:** Mandatory workload gate: MariaDB 10.4, 11.8 LTS and 12.3 LTS, Microsoft SQL Server 2022 and 2025, IBM Db2 LUW 12.1, Microsoft Edge Stable and Google Chrome Stable must each run successfully as nested Docker containers inside the candidate sandbox on every mandatory platform. Verify database readiness and SQL read/write, and browser headless WebDriver navigation against a local fixture. A reproducible incompatibility in any workload disqualifies the candidate; no bypass of outer isolation or host Docker socket. Pin image versions/digests and record configuration, logs and results. Pin exact patch versions and image digests for each run; browser Stable channels are proposed pending operator confirmation. MariaDB 10.4 is a mandatory legacy compatibility target, not a supported production recommendation. Eight workload variants across two runtimes and three mandatory platforms yield 48 matrix entries for a full comparison; a disqualified runtime need not complete remaining entries if the failure is reproducible and documented. No workload compatibility verified yet.

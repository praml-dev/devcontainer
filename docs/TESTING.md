# Testing

All live runtime tests are pending. Use dedicated disposable Linux VMs for Debian 13 and Ubuntu 24.04, and a dedicated disposable WSL2 distribution on a test Windows system. Use purpose-built trusted fixtures and sentinel data until the applicable isolation checks pass; do not use untrusted project code or production hosts.

## Runtime adapter unit tests

Run `bash tests/runtime_test.sh` (Bash and standard Linux utilities). The suite restricts `PATH` to the [Docker fixture](../tests/fixtures/docker) or an empty scratch location. It verifies both candidates with a trusted Bash capability stub and checks read-only Docker calls, exact matching, failure diagnostics, missing capabilities and no fallback. It never uses an engine, runtime, network, or workload. For dependency-free syntax checks:

```bash
for script in lib/runtimes/runtime.sh tests/runtime_test.sh tests/fixtures/docker; do
    bash -n "$script" || exit
done
```

## Required PoC matrix (amd64)

| Check and expected result | Requirements | Debian 13 | Ubuntu 24.04 | WSL2 |
|---|---|---|---|---|
| Clean and pre-existing Docker installs; install/uninstall twice; preserve default runtime, existing workloads/networks and unrelated resources, including through failure/rollback | OPS-001, OPS-002, OPS-003, PLAT-002 | Required | Required | Required |
| System and checkout CLI; doctor identifies missing controls; create/start/stop/shell/list/remove/test, configurable workspace and inner storage, timed cleanup and prune preserve persistent and unrelated data | OPS-002, OPS-004, OPS-006, SEC-011, SEC-012, SEC-013 | Required | Required | Required |
| Trusted Debian 13 image boots systemd; normal user can sudo inside; nested daemon works without host Docker | RUN-001, RUN-002, RUN-003, SEC-001, SEC-002 | Required | Required | Required |
| Ordinary and privileged nested workloads cannot reach host sockets, namespaces, unauthorized mounts, credential sentinels or management endpoints; no untrusted hook executes on host | SEC-001, SEC-002, SEC-003, SEC-004, SEC-005, SEC-009, SEC-010, SEC-011, SEC-012 | Required | Required | Required |
| CPU, RAM and PID ceilings enforced with nested descendants; project settings and sandbox root cannot raise limits | SEC-008, SEC-012 | Required | Required | Required |
| Controlled DNS over UDP/TCP and allowlisted HTTP and HTTPS succeed; no TLS interception or proxy authentication; DNS exfiltration filtering is not required | NET-002, NET-003, NET-016, NET-017, NET-018 | Required | Required | Required |
| Deny public direct traffic, other DNS, nonallowlisted names, IP literals and protected proxy destinations (including changed DNS answers); block host, LAN, peers and management endpoints | SEC-006, SEC-007, SEC-010, NET-001, NET-002, NET-003 | Required | Required | Required |
| Same denial from sandbox root and nested workloads including privileged and inner host-network modes; include IPv6 (filtered or proven disabled), unset proxy variables and changed inner firewall | SEC-006, SEC-007, NET-012 | Required | Required | Required |
| Missing/unsupported controls prevent launch; no exposure during firewall/engine/policy-service start, restart, reload or failure | SEC-013, PLAT-002 | Required | Required | Required |
| Forwarding stays disabled until disposition is approved; if in release, explicit loopback access works and LAN/peer or wildcard bindings are denied | OPS-005, NET-001 | Required | Required | Required |
| No Windows filesystem/interop, Windows-side management or protected resources from other WSL distributions; assess actual Windows-side reachability in the chosen networking mode | PLAT-001, SEC-003, SEC-004, SEC-005, SEC-010, NET-001 | N/A | N/A | Required |

## Comparative runtime checks

Under [ADR-0008](adr/0008-comparative-runtime-poc.md), run the same matrix for Sysbox and gVisor on each target where the candidate can run; record a failing prerequisite and evidence wherever it blocks a case. Run trusted Compose and representative Java/Testcontainers smoke fixtures, and compare persistent inner Docker storage, port mapping, filesystem/build performance, required flags and security implications. These are comparison checks, not authorization for Layer 2 or inbound forwarding. Keep forwarding disabled pending [OQ-05](OPEN-QUESTIONS.md#oq-05-port-forwarding-scope); an in-sandbox port mapping fixture does not test or enable host ingress.

## Evidence and gate

For each run, record the guest/host release and architecture, kernel, engine and runtime versions, firewall backend, network mode, fixture revision, commands, expected/actual results and evidence. For WSL2 also record Windows and WSL versions, guest distribution and enabled integrations. Exercise allowed paths as well as denied paths to distinguish policy enforcement from a broken fixture. Record failures and gaps; a skipped mandatory test is not a pass.

[Cross-platform tests](tasks/TASK-0027-cross-platform-tests.md) provide integrated evidence for the [release review](tasks/TASK-0021-poc-release.md), which also verifies the trusted-fixture and release-cache rules (SEC-014–015) and tracks every accepted requirement. A candidate may be rejected with evidence; at least one runtime must pass every mandatory check on each target before release. Passing native Ubuntu is not a WSL2 result; feasibility alone does not pass the matrix. Proposed ShellCheck, shfmt, Bats and GitHub Actions checks do not establish runtime isolation.

## Mandatory nested workload matrix (RUN-004)

Mandatory workload gate: MariaDB 10.4, 11.8 LTS and 12.3 LTS, Microsoft SQL Server 2022 and 2025, IBM Db2 LUW 12.1, Microsoft Edge Stable and Google Chrome Stable must each run successfully as nested Docker containers inside the candidate sandbox on every mandatory platform. Verify database readiness and SQL read/write, and browser headless WebDriver navigation against a local fixture. A reproducible incompatibility in any workload disqualifies the candidate; no bypass of outer isolation or host Docker socket. Pin image versions/digests and record configuration, logs and results. Pin exact patch versions and image digests for each run; browser Stable channels are proposed pending operator confirmation. MariaDB 10.4 is a mandatory legacy compatibility target, not a supported production recommendation. Eight workload variants across two runtimes and three mandatory platforms yield 48 matrix entries for a full comparison; a disqualified runtime need not complete remaining entries if the failure is reproducible and documented. No workload compatibility verified yet.

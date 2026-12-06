# Project handover

Last updated: 2026-12-05.

## Current state

- Canonical SSH remote: `git@github.com:praml-dev/devcontainer.git`.
- TASK-0001: merged PR #1, documentation checks complete and operator confirmed merge.
- TASK-0002: implementation present on main; operator confirms merge. PR #2 metadata still shows open against the old documentation branch; reconcile administratively, do not merge again. Pi reports 32/32 stub tests; static review found no blocking issue, tests not independently rerun. Production evidence remains OQ-01.
- Available test environments (operator report): Debian 13.8 and Ubuntu 24.04 under WSL. Verify actual OS/kernel, architecture, WSL version and Docker installation before experiments. Native Ubuntu 24.04 remains a separate release gate.
- Next: TASK-0026 ownership design and TASK-0022 WSL feasibility, then TASK-0003 native Linux runtime installation. Use disposable environments only.
- Sysbox and gVisor are equal PoC candidates (ADR-0008). No runtime or isolation tests have been verified.
- Debian 13, Ubuntu 24.04 and WSL2 amd64 are mandatory targets.
- Open questions remain in OPEN-QUESTIONS.md. Proposed defaults of 4 vCPU, 8 GB RAM, 4096 PIDs, no aggregate limit and deferred port forwarding are not approved decisions.

## Initial host inventory (operator supplied, 2026-12-05)

| Property | Native Debian | Ubuntu WSL2 |
|---|---|---|
| OS | Debian 13.8 | Ubuntu 24.04.5 |
| Kernel | 6.12.113+deb13-amd64 | 6.6.87.2-microsoft-standard-WSL2 |
| Architecture / PID 1 | amd64 / systemd | amd64 / systemd |
| CPU / RAM | 4 / 7.6 GiB | 22 / 31.1 GiB |
| Available RAM / disk | 4.2 GiB / 277 GiB | 27 GiB / 757 GiB |
| Docker | CE 29.10.0 | Ubuntu 29.1.3 |
| Storage / cgroups | overlay2 / v2 systemd | overlay2 / v2 systemd |
| Docker firewall backend | iptables | iptables |
| Running / stopped containers | 8 / 2 | 0 / 2 |
| Runtime registration | runc only (including containerd runc key) | runc only (including containerd runc key) |
| AppArmor reported by Docker | yes | not listed |

Debian live restore is disabled. Neither host is confirmed disposable; do not install runtimes, restart Docker or change firewall settings until an isolated test environment and operator approval are established. Native Ubuntu remains untested. Determine iptables frontend, kernel prerequisites and WSL networking mode read-only first. Proposed small test limits: 2 CPUs, 2 GiB RAM, 4096 PIDs; not a global policy decision. Inventory is not runtime qualification. Do not publish host identifiers or raw Docker output.

## Additional read-only preflight (operator supplied, 2026-12-05)

- Debian kernel config enables user, PID and network namespaces, cgroups/PIDs and seccomp; KVM and overlayfs are modules. iptables, nft and sysctl were not found in the user's PATH; check /usr/sbin before concluding absence.
- Both hosts expose /dev/fuse and /dev/kvm; actual KVM access and runtime compatibility are unverified. Both have writable cgroup2 mounts with nsdelegate; Debian additionally reports memory_recursiveprot.
- WSL2: WSL 2.6.3.0, kernel 6.6.87.2-1, Windows build 26300.9974, iptables 1.8.10 nf_tables, nftables 1.0.9, user.max_user_namespaces=127339. kernel.unprivileged_userns_clone sysctl absent (not proof of disabled namespaces). Kernel config unavailable from the queried boot path. Networking mode pending: run wslinfo inside Linux, not Windows cmd.
- Next read-only checks: Debian /usr/sbin tools, WSL networking mode, unprivileged user/mount/PID/network namespace smoke tests. No runtime qualification yet. Disposable environment confirmation remains pending; Debian has active workloads.

## gVisor initial smoke test

Operator-reported 2026-12-05: gVisor release-20261130.0 (OCI spec 1.2.1), archive SHA512 check passed, standalone `runsc --rootless --network=none do` echo, uname and dmesg succeeded on Debian 13.8 and Ubuntu 24.04 WSL2. Both reported 4.19.0-gvisor and Ready. WSL Bash emitted a compdef startup configuration error. No Docker registration, systemd, nested Docker, resource enforcement or isolation verification. Standalone do is not the intended production boundary; use trusted fixtures only.

## Mandatory workload gate (operator decision, 2026-12-05)

Mandatory workload gate: MariaDB 11.4 LTS, 11.8 LTS and 12.3 LTS, Microsoft SQL Server 2022 and 2025, IBM Db2 LUW 12.1, Microsoft Edge Stable and Google Chrome Stable must each run successfully as nested Docker containers inside the candidate sandbox on every mandatory platform. Verify database readiness and SQL read/write, and browser headless WebDriver navigation against a local fixture. A reproducible incompatibility in any workload disqualifies the candidate; no bypass of outer isolation or host Docker socket. Pin image versions/digests and record configuration, logs and results. Pin exact patch versions and image digests for each run; browser Stable channels are proposed pending operator confirmation. Eight workload variants across two runtimes and three mandatory platforms yield 48 matrix entries for a full comparison; a disqualified runtime need not complete remaining entries if the failure is reproducible and documented. No workload compatibility verified yet.

## Db2 direct gVisor experiment (operator reported, 2026-12-05)

WSL2, Db2 Community 12.1.0.0 image digest sha256:feaf79431bedf185b1fc8fcf2ac2ae020be54eb78e774d44bf467da55e63e1e2. Direct gVisor test (not nested Docker), requested unprivileged outer container, no network, 8 GiB memory, 4 CPUs, 2 GiB shm. Instance creation db2icrt succeeded; container running, not OOM-killed. Database manager startup failed: SQL1641N (root privilege execution prevented by mount settings), SQL1032N, db2syscr monitor initialization skipped (possible nosuid), sqloGetKernelParameter SQLO_NOTAVAIL. Actual mount flags, setuid bits, no_new_privs and runtime support remain to be diagnosed; compare native runc baseline. No SQL success, no qualification or final disqualification. Do not weaken outer isolation to make Db2 pass. No raw logs or host identifiers published.

## Db2 setuid diagnosis

Operator reproduced ignored setuid bits in a Debian 13 runsc container and on both overlay and 9p paths in the Db2 container. Upstream gVisor config/flags.go defines --allow-suid (default false); OCI no-new-privileges still prevents elevation. Next experiment: separate runsc-suid registration with --allow-suid, repeat trusted setuid smoke test and fresh Db2 startup on WSL2. This is a proposed test configuration, not approved production policy or verified isolation. Kernel parameter error remains unresolved. Upstream reference: https://github.com/google/gvisor/blob/master/runsc/config/flags.go .

## Resume in a new chat

Read this file, AGENTS.md, docs/README.md, ARCHITECTURE.md, REQUIREMENTS.md, THREAT-MODEL.md, ROADMAP.md, OPEN-QUESTIONS.md, accepted ADRs and relevant task files. Inspect current branches, commits and open PRs; reconcile this snapshot with newer evidence. Summarize progress, blockers and next action before proceeding. Do not rely on previous chat history.

## Collaboration

ChatGPT handles planning, decisions, documentation and review. Pi handles local implementation and tests. The operator approves decisions and merges. For local work provide shell commands, a copy-ready Pi prompt and recommended model/thinking/subagent configuration. Default Pi: gpt-6.2-sol / medium, pi-plugins/subagent. Recommend changes when useful.

## Updating the handover

Update this file in Git after material progress, decisions, task transitions, test results or blockers. Link relevant tasks, PRs and commits. Record decisions in ADRs and verification in task files; do not duplicate detailed evidence here. Distinguish reported progress from independently verified results. Keep open questions current. Never claim completion without evidence. Coordinate with active branches to avoid overwriting concurrent changes.


### Db2 startup follow-up (2026-12-05)
Operator reports Db2 started after the proposed setuid-enabled gVisor experiment. Exact effective runtime configuration and startup logs have not been independently verified. Local SQL CRUD and TCP loopback authentication tests requested; results pending. Nested Docker and isolation qualification remain outstanding.


### Db2 startup correction (2026-12-05)
Subsequent operator logs contradict the earlier apparent startup success: image setup prints success despite repeated SQL1042C/SQL1032N and failed TESTDB creation. Remount /database with suid denied; db2cfexp EACCES on /database/config/dbdbmcfg (root-owned 0755 parent), nonfatal assertions, memory limit detection warning. SQL1641N absent in supplied excerpt, but effective setuid/runtime configuration not yet verified. Direct test failed, root cause unresolved; compare runc with identical settings before attributing failure to gVisor. Nested Docker gate remains untested. No host privilege relaxation approved.


### Db2 saved-UID investigation (2026-12-05)
Operator verified runsc-suid registration with runtimeArgs --allow-suid and successful Debian setuid smoke test (EUID 0). Db2 still fails SQL1042C/SQL1032N, with diagnostic SQL1641N and ossSetAnyEUID warning restoring saved UID after EUID 0 -> 1000. Saved UID handling is a hypothesis, not a proven gVisor defect. Db2 diagnostic and emulated cgroup v1 memory.limit_in_bytes both report 8 GiB; kernel.msgmnb change reported successful. Next: identical runc control and minimal setuid C getresuid/seteuid roundtrip. Direct Db2 test remains failed; nested gate untested.


### Saved UID smoke test follow-up
Operator supplied successful getresuid/seteuid roundtrip (65534/0/0 -> 65534/65534/0 -> 65534/0/0); runtime not explicitly identified in output. If runsc-suid, simple saved UID hypothesis is refuted. Db2-specific credential transitions and kernel parameter errors remain unresolved. Next: runc Db2 baseline and targeted syscall tracing.


### Db2 syscall trace
Operator trace shows repeated db2syscr setreuid(-1,1000) success followed by setreuid(-1,0) EPERM in both threads. Initial saved UID not shown. Prior seteuid test does not exercise setreuid. Next compare minimal setuid-root setreuid roundtrip and getresuid on runsc-suid versus runc; only then classify runtime defect. prctl PR_CAPBSET_READ EINVAL for out-of-range capabilities is likely normal probing. No nested qualification yet.


### Confirmed gVisor setreuid compatibility defect (2026-12-05)
Operator ran identical minimal setuid-root C reproducer on runsc-suid (release-20261130.0) and runc. Both start RUID/EUID/SUID=65534/0/0. setreuid(-1,65534) incorrectly changes saved UID to 65534 under gVisor, whereas runc preserves 0. Subsequent setreuid(-1,0) fails EPERM under gVisor and succeeds under runc. This reproduces the Db2 syscall failure independently of IBM software. Linux setreuid semantics require preserving saved UID when real UID is unchanged and requested effective UID equals previous real UID. Investigate upstream implementation/tests and report minimal reproducer; no patch or upstream issue yet. Db2 may have additional blockers; nested qualification remains outstanding.


### gVisor source-level root cause
Operator supplied SetREUID implementation in pkg/sentry/kernel/task_identity.go. The comment correctly specifies previous real UID, but the condition compares newE != creds.EffectiveKUID. Proposed one-line fix: compare newE != creds.RealKUID instead. Check SetREGID for analogous defect and add regression coverage for both preservation and update of saved IDs. Patch not yet applied, built, tested or submitted upstream.


### Local patch and existing upstream PR (2026-12-06)
Operator reports Pi local commit 78bf852cf2610e6c3f6677243a7cbb8782cf12ee on fix/setreuid-setregid-saved-ids fixes both setters; four new regression tests fail before and pass after, 30 native identity tests and 93 patched gVisor syscall tests pass, kernel/auth Go tests pass. Optimized runsc version release-20261130.0-91-g78bf852cf261, SHA256 cf5d2477f6c663925a109e4b7aba6f302f08874bf38c95a6795b2e5a86b18326. Local diff not yet independently reviewed here. Existing upstream https://github.com/gvisor/gvisor/pull/13510 is open and contains identical two-line fix without tests (verified via GitHub). Prefer coordination with existing PR over duplicate submission. No runtime registration or Db2 retest yet; no upstream submission. Full CI and nested workload qualification remain outstanding.


### Patched Db2 direct startup retest (2026-12-06)
Operator supplied local commit diff: two setter comparisons corrected, four regression tests in uidgid.cc cover saved ID selection, restoration, permissions and capabilities. Static review found no obvious issue; tests not independently rerun here. Operator reports patched Db2 direct startup still fails SQL1042C/SQL1032N, with /database remount permission denied and missing fencedid. Fresh db2diag and mount evidence needed to determine whether original saved-ID failure is gone. Matched unprivileged runc Db2 control still pending. No successful SQL or nested qualification; do not conclude patch ineffective or runtime disqualified from generic startup errors alone.


### Matched runc control (2026-12-06)
Operator reports direct unprivileged runc Db2 control with same image and resource/network settings fails with same visible startup errors as patched gVisor: missing fencedid, failed /database remount, SQL1042C/SQL1032N. Generic startup failure is therefore not exclusive to gVisor. Next establish privileged runc reference only on dedicated disposable WSL test environment with trusted fixture, then pursue nested Docker where inner privileged is allowed but outer privileged remains forbidden. No SQL success or nested qualification yet. Older containers removed; prior diagnostics retained in conversation.


### Db2 12.1.6.0 reference (2026-12-06)
Privileged runc with old 12.1.0.0 started manager but TESTDB creation failed (SQL0204N SYSIBMADM.DBMS_JOB). Switched to latest image digest sha256:8819c196d520b02669422122e60c80c39f83cc9b82e4e36c9a233eb8d634cc8e and PERSISTENT_HOME=true, privileged runc, network none, 8 GiB, 4 CPUs, 2 GiB shm. Operator confirms db2level 12.1.6.0 SQL12016 build s2610161644 and successful TESTDB connection. SQL write/read pending. Both image and persistent-home setting changed, so cannot isolate cause of earlier creation failure. Next matched direct patched gVisor exploratory test with trusted fixture on dedicated disposable WSL only; privileged outer remains forbidden for actual qualification. Nested gate still pending.


### Patched gVisor Db2 12.1.6 partial success (2026-12-06)
Operator reports direct privileged runsc-patched with pinned 12.1.6.0 image and PERSISTENT_HOME=true: prebuilt instance copied, database renamed/cataloged, remount no visible error, SQL1063N manager startup successful and TESTDB connection successful. db2updv121 fails, subsequent autoconfiguration SQL1224N followed by SQL0900N/SQL1024N/SQL1032N indicates manager unavailable. No SQL read/write success yet. Original SQL1641N absent from supplied startup output, not proof absent from full diagnostics. Next collect full db2diag, manually restart and run minimal SQL, then isolate startup automation if appropriate. Multiple settings changed versus original tests; matched unpatched 12.1.6 control not yet performed. Direct privileged test not qualification; nested outer must remain unprivileged.


### Db2 shared-memory restart failure (2026-12-06)
Manual db2start after partial startup under patched gVisor 12.1.6 fails SQL1220N (failed to allocate shared memory); connect and VALUES fail subsequently. Filtered db2diag output had no matches; actual diagnostic file and completeness not established. Investigate SysV IPC segments/limits, /dev/shm, DBM memory configuration, cgroup memory reporting and process termination before changing settings. Stale IPC, memory sizing and syscall incompatibility are hypotheses only. No SQL success or nested qualification.


### Db2 IPC and memory observations (2026-12-06)
Patched direct container: ipcs -m/-s empty as instance user but ipcs -mu reports 8 segments, 300877 allocated/resident pages. cgroup v1 memory.limit_in_bytes=8589934592, memory.max absent; MemAvailable=7479224 kB; /dev/shm 2 GiB almost empty; OOMKilled=false; INSTANCE_MEMORY=AUTOMATIC(1744455) in 4 KiB units (~6.65 GiB). Actual diagnostic file /database/config/db2inst1/sqllib/db2dump/DIAG0000/db2diag.log found. Next inspect raw log and root IPC/process listing, then optionally test fixed INSTANCE_MEMORY=524288 (2 GiB). No causal conclusion yet; SysV IPC accounting and sizing hypotheses remain unverified.


### Db2 raw diagnostic evidence (2026-12-06)
Watchdog ADM0503C shuts down instance after unexpected process termination, then attempts POSIX and SysV IPC cleanup. Restart db2star2 sqloMemCreateSingleSegment calls shmget twice with EACCES (13), key 4126646625, size 180158464, flags 0x781 (IPC_CREAT|IPC_EXCL|0601), followed by SQL1220N. Restart failure is permission-related rather than demonstrated memory exhaustion. Initial termination cause remains unknown. Investigate root IPC listing and gVisor existing-key exclusive-create vs permission-check ordering; compare native Linux with minimal reproducer before claiming bug. Collect diagnostics preceding watchdog event. No qualification.


### Db2 watchdog and IPC follow-up (2026-12-06)
Root ipcs listings also empty; /proc/sysvipc/shm absent, potentially explaining enumeration discrepancy. db2sysc absent, db2ckpwd and db2fmcd remain. Raw log shows first connection, STMM startup, event monitor SQLM_RC_EVPATH path in use, log writing services initialization, then ADM0503C watchdog. Watchdog PID payload contains 0101 0000 0B00 0000; SIGSEGV interpretation unconfirmed. Crash event log exists (6 MiB), no trap file in listed DIAG0000 directory. Next inspect pkg/sentry/kernel/shm/shm.go FindOrCreate, syscalls/linux/sys_shm.go Shmget and shared IPC permissions; compare Linux semantics. Trace signals, IPC, memory and AIO on fresh reproduction; no proven initial crash cause. Correct hex key 0xf5f7a161.


### Independent Pi subagent analysis (2026-12-06)
Operator supplied consolidated three-agent report. Black-box native runc vs patched gVisor confirms exact Db2 shmget request (key 0xf5f7a161, size 180158464, flags 0x781) returns EEXIST on existing inaccessible key in Linux but EACCES in gVisor; same ordering discrepancy in semget/msgget, shared registry.go:70–95. Separate requested-mode lookup discrepancy (low three bits only; non-owner 0400 lookup returns ID but IPC_STAT denied), enumeration discrepancies (missing /proc/sysvipc, SHM_STAT index/return, SHM_STAT_ANY), accounting differences; IPC_RMID lifetime probe matched Linux. Some collisions precede crash. Watchdog payload strongly suggests SIGSEGV, fault cause unknown; native control has same event-monitor and log-writer messages without crash. Earlier shmat EACCES not causally established. Host cgroup OOM counters zero. Pi reports no source/config/runtime changes; artifacts /tmp/db2-initial.u3xGE8sE and /tmp/db2-sysvipc.vPW8gdlZ (temporary, preserve outside repo). Baseline artifact dirty; clean baseline 24d414c719b4 vs saved-ID 78bf852cf261 needed. Recommended separate minimal exclusive-create ordering patch with regressions for all three IPC types; requested-mode security review separately; trace initial engine exit/fault independently. No SQL read/write or nested qualification. Pi results reported by operator, not independently rerun.


### IPC ordering patch and validated tracing plan (2026-12-06)
Pi reports local commit 8865fbdc88ea directly atop unchanged 78bf852cf261. Shared registry returns EEXIST before access checks for existing key with CREAT|EXCL; no handle granted. Three regressions pass native and new optimized runtime, fail saved-ID-only as expected. Full SHM/msg suites pass; 31 semaphore assertions pass on retry but runner rejects CalibratedClock(Realtime) warning. Release and make lint pass; lint-cc unresolved dependency headers. Independent reviews report no remaining findings in patch. Separate size=0 validation discrepancy excluded. No statistically significant benchmark regression reported. Artifacts /home/roland/gvisor-test/artifacts/db2-ipc-order.BK83Fep2/ include complete release-opt/gvisor.tar.bz2, checksums, preserved evidence, runtime-registration.md, crash-trace-plan.md, ipc-permission-assessment.md. Proposed root-owned /opt/gvisor/db2-ipc-8865fbdc88ea and runtime runsc-db2-ipc-8865fbdc not installed/registered. Synthetic tracing validates raw exit status 0xb for self-sent SIGSEGV and real read fault; only latter logs unhandled fault IP/address/access, former tgkill. Actual Db2 fault not captured yet. Requested-mode finding demonstrates namespace-local object existence/ID disclosure, not contents access; keep separate/private. Next review exact trace plan and patch, capture fresh saved-ID-only Db2 failure then matched IPC-ordering arm, score query/survival/restart independently. No qualification. All results operator-reported, not independently rerun.


### 2026-12-06 — Db2 application compatibility milestone

Operator registered separate complete gVisor runtime filesets on WSL2 and reloaded Docker without restarting existing containers. Default remains runc. Saved-ID-only release `release-20261130.0-91-g78bf852cf261` reproduced Db2 engine failure; standard debug logs confirmed a fatal SIGSEGV from a read fault. Combined release `release-20261130.0-92-g8865fbdc88ea` registered as `runsc-ipc-debug` passed Debian smoke test and Db2 12.1.6.0 connection, VALUES 42, CREATE TABLE, INSERT, SELECT, UPDATE, DROP TABLE and TERMINATE. Docker reported healthy after three minutes; logs show consistent database and completed log archive. Same pinned Db2 image and launch settings as previous direct fixture (8 GiB, 4 CPUs, 2 GiB shm, network none). Native runc reference healthy; earlier gVisor fixtures not healthy. Snapshot memory: combined 366.9 MiB, native 223 MiB, saved-only 412.3 MiB. Not a benchmark or proof of exact crash causality. Restart and persistent-data test pending. Direct privileged trusted application fixture only; nested unprivileged outer sandbox and RUN-004 qualification remain unverified. Local coding agent diagnostic workflow was blocked; operator performed ordinary application tests manually.

Operator subsequently confirmed successful container restart and persistent-data test. Raw restart output was not supplied. GitHub branch `rPraml/gvisor:fix/setreuid-setregid-saved-ids` verified at `8865fbdc88ea4370b9e8c8344341b71a984c88ae`. Direct Db2 application smoke/read-write/restart milestone complete; nested sandbox qualification remains open. Upstream submissions not yet made.


### 2026-12-06 — Offline nested Docker smoke test (WSL2)

Docker 29.9.3 from gVisor's images/basic/docker fixture successfully imported Debian 13 and executed uname and a temporary file write/read inside nested runc. Outer runtime runsc-ipc-debug, combined build 8865fbdc88ea, 8 GiB RAM, 4 CPUs, network none, no host socket, Privileged=false. Used upstream documented guest capability configuration (default Docker capabilities plus SYS_ADMIN, NET_ADMIN, SYS_PTRACE), guest seccomp unconfined, tmpfs /var/lib/docker:rw,exec,size=4g (nosuid remains), direct dockerd with iptables/ip6tables/bridge/IP forwarding disabled. Initial failures: tmpfs mount denied, NAT setup failed, bind mount denied during image import, then execution denied on noexec tmpfs; final smoke test passed after explicit exec. Inner cgroup v1 and missing memory.oom_control warning remain. Upstream documentation distinguishes guest capabilities from host privileges; independent isolation qualification remains pending. Network, persistent storage, systemd, descendant limits and nested mandatory workloads including Db2 remain open. No runtime configuration change or existing workload restart in this series. Next: assess Db2 image size and memory before nested workload test. Trusted fixtures only; not RUN-004 completion.


### 2026-12-06 — WSL2 Sysbox compatibility milestone

- gVisor nested Db2 12.1.6.0 failed with SQL1042C/SQL1032N despite the combined compatibility patches; controller startup timed out. Root cause remains unresolved. Further gVisor debugging deferred.
- Sysbox CE 0.7.2 installed on Ubuntu 24.04 WSL2 kernel 6.6.87.2, Ubuntu Docker 29.1.3, overlay2/ext4. No WSL update required. Installer initially refused missing network configuration; operator authorized stopping all running containers and changing Docker configuration. Existing container deletion was not requested. Volatile gVisor DinD state may have been lost.
- Operator confirmed successful Sysbox Debian 13 smoke test, nested Docker and nested Debian 13 execution, followed by nested Db2 12.1.6.0 startup and SQL VALUES 42 test. Raw output not supplied. Outer runtime sysbox-runc, network none, 16 GiB RAM, 4 CPUs, 4096 PID limit, no explicit extra capabilities, privileged flag, seccomp override or tmpfs. Inner Db2 privileged, network none, 6 GiB RAM, 4 CPUs, 2 GiB shm. Same exported Db2 image as gVisor test.
- Sysbox is the current compatibility favorite, not yet a qualified or selected production runtime. Next: SQL write/read and restart persistence, remaining mandatory workloads, systemd/sudo, resource limits, network and isolation gates on all mandatory platforms. Upstream gVisor communication status unconfirmed.

- Follow-up: operator reports Db2 appears to work after the proposed SQL write/read and inner-container restart persistence checks. No raw output supplied; provisional compatibility pass, not formal qualification. Next proposed workload: SQL Server 2025 nested in Sysbox, without inner privileged mode.

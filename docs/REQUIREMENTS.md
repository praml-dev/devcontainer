# Requirements

All requirements below are accepted targets, not verified claims.

| ID | Requirement |
|---|---|
| SEC-001 | No physical host Docker socket |
| SEC-002 | No privileged outer container |
| SEC-003 | No host namespaces |
| SEC-004 | No arbitrary host bind mounts |
| SEC-005 | No provider credentials in sandbox |
| SEC-006 | Network policy enforced outside sandbox |
| SEC-007 | No direct Internet access |
| SEC-008 | Global CPU, RAM and PID limits including nested workloads |
| SEC-009 | No untrusted scripts on physical host |
| SEC-010 | No management interface access |
| SEC-011 | Shared data explicitly untrusted |
| SEC-012 | Security policy operator-only |
| SEC-013 | Fail closed if mandatory controls unavailable |
| NET-001 | Default deny including host, LAN and peer sandboxes |
| NET-002 | Controlled DNS only |
| NET-003 | HTTP(S) only via Squid allowlist |
| NET-012 | Same policy for nested containers and IPv6 |
| NET-016 | No TLS interception |
| NET-017 | No proxy authentication |
| NET-018 | DNS exfiltration filtering not required |
| PLAT-001 | Debian 13, Ubuntu 24.04 and WSL2 amd64 |
| PLAT-002 | Existing Docker workloads unaffected |
| OPS-001 | Existing or automatic Docker and selected runtime installation (Sysbox/gVisor candidates) |
| OPS-002 | CLI system-wide or from checkout; Docker group trusted |
| OPS-003 | Idempotent install and uninstall; preserve unrelated resources |
| OPS-004 | Temporary and persistent sandboxes; configurable storage |
| OPS-005 | Localhost-only explicit port forwarding |
| OPS-006 | Timed cleanup and prune |
| RUN-001 | Debian 13 base, systemd, normal user with passwordless sudo |
| RUN-002 | Nested Docker without host socket |
| RUN-003 | Replaceable runtime |

Storage quotas optional; disk exhaustion accepted. No project override may weaken global security or resource limits. Deferred requirements are in concepts/.

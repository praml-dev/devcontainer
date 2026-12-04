# Testing

Dedicated disposable Linux VMs and WSL2 test distribution. Record versions, commands, expected/actual results and evidence per platform. All tests pending.

| Test | Debian 13 | Ubuntu 24.04 | WSL2 |
|---|---|---|---|
| Install/uninstall and existing Docker coexistence | required | required | required |
| systemd, sudo, nested Docker | required | required | required |
| Allowed DNS and HTTP(S) | required | required | required |
| Denied domains/direct IP/host/LAN/peer | required | required | required |
| IPv6, nested privileged and host-network workloads | required | required | required |
| Host socket, filesystem, process isolation | required | required | required |
| Resource limits including nested workloads | required | required | required |
| Fail closed on missing rules, restart/reload | required | required | required |
| Windows filesystem and interop isolation | n/a | n/a | required |

Test proxy bypass with unset proxy variables and direct connections; test sandbox root changing inner firewall. Verify explicit localhost forwarding and cleanup. ShellCheck, shfmt, Bats and GitHub Actions proposed; CI alone does not establish runtime isolation.

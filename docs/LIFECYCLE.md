# Lifecycle

The PoC CLI plan covers `devc doctor/create/start/stop/shell/list/remove/test` plus the required timed cleanup and `prune` (`OPS-006`). `inspect`, `logs`, `exec`, `rebuild`, `profiles` and `version` are later proposals, not PoC acceptance criteria. Support multiple named sandboxes and temporary or persistent storage. Stop preserves data; remove/prune preserve persistent user data unless explicitly requested. A rebuild, if added, retains the workspace and may retain inner Docker storage. A systemd timer is a proposed cleanup mechanism.

Install and uninstall must be idempotent, support existing or automatic Docker and candidate runtime installation and work with a system-wide or checkout CLI. Track ownership outside the workload. Preserve pre-existing dependency installations, default runtime and unrelated resources. Announce necessary Docker restarts in advance; notification does not waive coexistence. See [OQ-06](OPEN-QUESTIONS.md#oq-06-installation-and-host-privilege).

Before every start or restart, check the explicitly configured runtime, storage mapping, limits and host policy. Do not start a workload if a mandatory control is missing. Trusted fixtures in disposable environments are allowed for feasibility and verification; no untrusted work before the applicable isolation checks pass.

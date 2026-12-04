# Configuration

The global operator policy sets the ceiling. Treat project settings and other workload-controlled input as data; they cannot authorize mounts, grant network exceptions, raise limits, or set host-side ownership/cleanup metadata. A profile or CLI override does not become trusted merely because it has higher settings precedence. Refuse invalid or unavailable mandatory policy; do not silently substitute permissive defaults. Do not mount operator secrets into the sandbox.

Proposed: operator YAML, profiles, project settings and CLI overrides; `jq`/`yq`; paths `/etc/devc/config.yaml`, `/etc/devc/profiles`, `/etc/devc/secrets`, `/var/lib/devc/{workspaces,docker,cache}` and `/usr/local/bin/devc`. Workspace storage may be an authorized bind or a named volume; inner Docker storage is separate per sandbox. Shared caches and a registry mirror are deferred. Exact schema, trusted path validation, precedence and resource defaults remain [open](OPEN-QUESTIONS.md).

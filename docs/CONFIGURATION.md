# Configuration

Global operator YAML, profiles, project settings and CLI overrides; lower layers cannot weaken security. Proposed paths /etc/devc/config.yaml, /etc/devc/profiles, /etc/devc/secrets, /var/lib/devc/{workspaces,docker,cache}, /usr/local/bin/devc. No secrets mounted into sandbox. Fixed global CPU/RAM/PID limits, values TBD. Workspace bind or named volume and inner Docker storage configurable. Separate inner image caches; optional registry mirror later. jq/yq proposed; no database, use labels and metadata. Exact schema and defaults pending implementation.

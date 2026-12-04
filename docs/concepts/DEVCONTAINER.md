# Optional Layer 2

Deferred. A custom subset CLI was an earlier idea; using the official Dev Container CLI inside Layer 1, with its nested daemon, is also only a proposal. If adopted, all Features, Dockerfiles, Compose and `initializeCommand` execution must stay inside the boundary; mounts and `runArgs` must not confer access to the trusted host. Inner devcontainer and Testcontainers can be siblings using sandbox Docker socket. Verify compatibility, mounts, ports and nested privileges. Any coding agent or interactive shell may instead run directly in Layer 1. Pi Bridge is out of scope.

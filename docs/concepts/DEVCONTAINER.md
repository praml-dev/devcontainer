# Optional Layer 2

Deferred. Earlier own subset CLI proposal was replaced by a proposal to run official Dev Container CLI inside the outer sandbox, using its Docker daemon. Neither is required now. If adopted, all Features, Dockerfiles, Compose, initializeCommand, mounts and runArgs execute inside the isolation boundary; never on physical host. Inner devcontainer and Testcontainers can be siblings using sandbox Docker socket. Verify compatibility, mounts, ports and nested privileges. Any coding agent or interactive shell may instead run directly in Layer 1. Pi Bridge is out of scope.

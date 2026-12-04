# Tasks

Markdown tasks with YAML frontmatter are the source of truth. Status: `backlog`, `ready`, `in-progress`, `blocked`, `review`, `done`, `cancelled`. Keep completed files in place. GitHub issues may be communication channels, not a second task database.

- `depends_on` lists prerequisites needed to complete the task. Refer to existing IDs; avoid self-dependencies and cycles. Feasibility can finish with a negative finding; it does not pass a release gate. If runtime evaluation requires an alternative, add the approved implementation and evidence as explicit prerequisites of the integrated tests.
- `requirements` lists [defined IDs](../REQUIREMENTS.md) the task implements, verifies or must preserve. Deferred tasks reference existing guardrails and link their concepts; they do not add mandatory features. `milestone` is a proposed release bucket, not proof of completion or authorization to implement deferred work.
- Use task-specific, observable acceptance criteria. Record environment, commands or review procedure, expected/actual results, evidence, and limitations; no `done` until verified and reviewed. Keep unverified criteria unchecked.

- [TASK-0001 project-documentation](TASK-0001-project-documentation.md)
- [TASK-0002 runtime-abstraction](TASK-0002-runtime-abstraction.md)
- [TASK-0003 sysbox-installation](TASK-0003-sysbox-installation.md)
- [TASK-0004 base-image](TASK-0004-base-image.md)
- [TASK-0005 sandbox-lifecycle](TASK-0005-sandbox-lifecycle.md)
- [TASK-0006 nested-docker](TASK-0006-nested-docker.md)
- [TASK-0007 resource-limits](TASK-0007-resource-limits.md)
- [TASK-0008 network-architecture](TASK-0008-network-architecture.md)
- [TASK-0009 host-firewall](TASK-0009-host-firewall.md)
- [TASK-0010 dns](TASK-0010-dns.md)
- [TASK-0011 squid](TASK-0011-squid.md)
- [TASK-0012 nested-proxy](TASK-0012-nested-proxy.md)
- [TASK-0013 network-tests](TASK-0013-network-tests.md)
- [TASK-0014 host-isolation-tests](TASK-0014-host-isolation-tests.md)
- [TASK-0015 configuration](TASK-0015-configuration.md)
- [TASK-0016 cli](TASK-0016-cli.md)
- [TASK-0017 install-uninstall](TASK-0017-install-uninstall.md)
- [TASK-0018 cleanup](TASK-0018-cleanup.md)
- [TASK-0019 docker-coexistence](TASK-0019-docker-coexistence.md)
- [TASK-0020 ci](TASK-0020-ci.md)
- [TASK-0021 poc-release](TASK-0021-poc-release.md)
- [TASK-0022 wsl-feasibility](TASK-0022-wsl-feasibility.md)
- [TASK-0023 wsl-isolation](TASK-0023-wsl-isolation.md)
- [TASK-0024 firewall-detection](TASK-0024-firewall-detection.md)
- [TASK-0025 alternative-runtime](TASK-0025-alternative-runtime.md)
- [TASK-0026 installation-ownership](TASK-0026-installation-ownership.md)
- [TASK-0027 cross-platform-tests](TASK-0027-cross-platform-tests.md)
- [TASK-0028 shared-caches](TASK-0028-shared-caches.md)
- [TASK-0029 git-gateway](TASK-0029-git-gateway.md)
- [TASK-0030 nexus-gateway](TASK-0030-nexus-gateway.md)
- [TASK-0031 git-ref-filter](TASK-0031-git-ref-filter.md)
- [TASK-0032 layer2](TASK-0032-layer2.md)
- [TASK-0033 llm-gateway](TASK-0033-llm-gateway.md)
- [TASK-0034 mcp-websearch](TASK-0034-mcp-websearch.md)
- [TASK-0035 arm64](TASK-0035-arm64.md)
- [TASK-0036 port-forwarding-scope](TASK-0036-port-forwarding-scope.md)

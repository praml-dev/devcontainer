# Architecture decisions

One Markdown ADR per decision. Status: Proposed, Accepted, Rejected, Superseded or Deferred. Include context, decision, rationale, alternatives, consequences and verification. Change an accepted decision only with approval and a superseding ADR; preserve the historical record.

| ADR | Status |
|---|---|
| [0001: Layered architecture](0001-layered-architecture.md) | Accepted |
| [0002: Sysbox first runtime](0002-sysbox-first-runtime.md) | Superseded by ADR-0008 |
| [0003: Trust model](0003-trust-model.md) | Accepted |
| [0004: Network default deny](0004-network-default-deny.md) | Accepted |
| [0005: Platforms](0005-platforms.md) | Accepted |
| [0006: Installation](0006-installation.md) | Accepted |
| [0007: Layer 2 deferred](0007-layer2-deferred.md) | Accepted deferral |
| [0008: Comparative runtime PoC](0008-comparative-runtime-poc.md) | Accepted |

An accepted ADR can mention proposals without accepting them. In particular, a native Docker setup in WSL2 is a proposal, and the official Dev Container CLI is a deferred proposal, not a selected implementation. ADR-0008 supersedes the earlier Sysbox-first approach mentioned in ADR-0005; all three platform requirements remain unchanged. Runtime verification for these decisions is pending.

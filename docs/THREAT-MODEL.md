# Threat model

- **Trusted:** operator, Docker-group members (effectively host root), trusted host tooling and infrastructure. Operator intent is not a security control: prompts may include untrusted content.
- **Untrusted:** source, dependencies, builds, project configuration and metadata, agent actions, sandbox root and all nested containers. A compromised sandbox may try to change its in-guest policy, reach host sockets, redirect trusted services to protected destinations or trick cleanup into touching unrelated resources.
- **Protected:** engine host, LAN, management services, provider and other infrastructure credentials, peer sandboxes and unrelated Docker workloads. For WSL2 this includes Windows filesystem and interop, Windows-side services and resources of other distributions. Only explicitly authorized storage and policy services cross the boundary.

Accepted residual risks under [ADR-0003](adr/0003-trust-model.md): exfiltration of public source (including DNS tunneling), malicious dependencies, prompt injection, manipulated tests/builds, cross-build poisoning if deferred writable caches are enabled, and disk exhaustion. Shared-kernel isolation is not VM-grade; kernel vulnerabilities remain a risk. Do not put secrets in workloads on the assumption that DNS or the proxy provides DLP. No DLP, mandatory disk quotas, TLS interception or cache poisoning detection is promised.

Human review of changes/PRs is required but cannot prove build integrity. Trusted release builds never use writable untrusted caches. No untrusted workloads until mandatory isolation checks pass for the target configuration.

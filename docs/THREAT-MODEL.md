# Threat model

Trusted: operator, Docker-group members (effectively host root), infrastructure, normally legitimate prompts. Untrusted: source, dependencies, builds, agent actions, sandbox root and all nested containers. Protect host, LAN, infrastructure credentials and management services. Block direct peer networking. Shared kernel isolation is not a VM-grade guarantee; kernel vulnerabilities remain a risk.

Accepted: public source exfiltration including DNS tunneling, malicious dependencies, prompt injection in source, manipulated tests and builds, cross-build cache poisoning when shared caches are enabled, disk exhaustion. Human review of changes/PRs is required but cannot prove build integrity. Trusted release builds must never use writable untrusted caches. No DLP, mandatory disk quotas, TLS interception or cache poisoning detection. No untrusted workloads until mandatory isolation tests pass.

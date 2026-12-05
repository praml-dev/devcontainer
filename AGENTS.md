# Agent instructions

Read docs/README.md, REQUIREMENTS.md, THREAT-MODEL.md, ARCHITECTURE.md and the relevant task before coding. Work on a branch; keep documentation and implementation in the same PR. Update task status, dependencies, acceptance criteria and actual verification evidence. Never mark done without verification. Record new decisions as ADRs; do not silently weaken security or expand scope. Never run untrusted project code on the host. Use dedicated disposable test VMs; do not modify production hosts. Bash, ShellCheck, shfmt, Bats, GitHub Actions, conventional commits and SemVer are proposed engineering defaults. No Layer 2 implementation until the isolation PoC is verified. Do not merge without human review.

## Handover

Read docs/HANDOVER.md when resuming work. Update it after material progress, decisions, test results or blockers, with links to tasks and PRs. Keep Git sufficient to resume without chat history. Coordinate concurrent branches.

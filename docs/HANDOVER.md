# Project handover

Last updated: 2026-12-04.

## Current state

- Documentation PR #1: https://github.com/rPraml/devcontainer/pull/1. Pi reviewed the documentation in commit b714974; human approval and merge still pending as of this update.
- TASK-0001: review.
- TASK-0002: user reports Pi is working on the runtime abstraction. Implementation branch, commit and results not yet confirmed.
- Sysbox and gVisor are equal PoC candidates (ADR-0008). No runtime or isolation tests have been verified.
- Debian 13, Ubuntu 24.04 and WSL2 amd64 are mandatory targets.
- Open questions remain in OPEN-QUESTIONS.md. Proposed defaults of 4 vCPU, 8 GB RAM, 4096 PIDs, no aggregate limit and deferred port forwarding are not approved decisions.

## Resume in a new chat

Read this file, AGENTS.md, docs/README.md, ARCHITECTURE.md, REQUIREMENTS.md, THREAT-MODEL.md, ROADMAP.md, OPEN-QUESTIONS.md, accepted ADRs and relevant task files. Inspect current branches, commits and open PRs; reconcile this snapshot with newer evidence. Summarize progress, blockers and next action before proceeding. Do not rely on previous chat history.

## Collaboration

ChatGPT handles planning, decisions, documentation and review. Pi handles local implementation and tests. The operator approves decisions and merges. For local work provide shell commands, a copy-ready Pi prompt and recommended model/thinking/subagent configuration. Default Pi: gpt-6.2-sol / medium, pi-plugins/subagent. Recommend changes when useful.

## Updating the handover

Update this file in Git after material progress, decisions, task transitions, test results or blockers. Link relevant tasks, PRs and commits. Record decisions in ADRs and verification in task files; do not duplicate detailed evidence here. Distinguish reported progress from independently verified results. Keep open questions current. Never claim completion without evidence. Coordinate with active branches to avoid overwriting concurrent changes.

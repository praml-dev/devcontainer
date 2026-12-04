# ADR-0008: Comparative runtime PoC

- Status: Accepted
- Date: 2026-12-04
- Supersedes: ADR-0002

## Context
WSL2 is mandatory; both runtimes remain unverified. gVisor offers a different isolation architecture and documents nested Docker.

## Decision
Evaluate Sysbox and gVisor as first-class candidates during the initial PoC with a common runtime abstraction and equivalent tests. Select a default only after verification.

## Alternatives
Sysbox only; defer gVisor; evaluate other runtimes if neither qualifies.

## Consequences
Additional early testing; no relaxation of security or platform requirements. Candidate rejection is acceptable with evidence. Every supported platform needs a verified runtime.

## Verification
TASK-0022, TASK-0025 and common integration tests. Pending.

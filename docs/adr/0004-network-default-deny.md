# ADR-0004: network default deny

- Status: Accepted
- Date: 2026-12-04

## Context
Generic isolated development workloads require a verifiable infrastructure boundary.

## Decision
Enforce DNS and Squid-only egress outside sandbox.

## Rationale and consequences
Block direct Internet, LAN, host and peers; verify IPv6 and nested Docker.

## Verification
Pending PoC.

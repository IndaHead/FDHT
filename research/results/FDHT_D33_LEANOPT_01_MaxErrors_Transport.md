# FDHT D33-LEANOPT-01 — Lean maxErrors Option Transport

## Classification
A — LEAN maxErrors OPTION TRANSPORT ESTABLISHED

## Toolchain
- Lean: 4.35.0
- Path: /root/.elan/bin/lean
- Lake: 5.0.0-src+eb6cafb
- Toolchain: leanprover/lean4:v4.35.0

## Fixture
- Path: /tmp/leanopt_probe/probe.lean
- SHA-256: f3672a44881d0c48e81964066d481b24e07e9065dfe161a908030a9e50cd1afb
- Intended errors: 150

## Default
- Invocation: lean probe.lean
- Substantive errors: 100
- MAX_ERRORS_LIMIT: 100

## Established mechanism
CLI: `lean -DmaxErrors=10000 probe.lean`

## High run
- Substantive errors: 150
- MAX_ERRORS_LIMIT: absent
- Deterministic: YES

## Low control
- Configured: 10
- Observed limit: 10

## Firewalls
- FDHT source changed: NO
- B0 changed: NO
- D33 constructed: NO
- CP3 mapping performed: NO

## STOP

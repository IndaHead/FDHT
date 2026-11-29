# FDHT E5A F₂ RotationCore Dependency Graph

## DEPENDENCY GRAPH ≠ REPAIR

## 100 REPORTED ERRORS ≠ 100 ESTABLISHED DEFECTS

## 1. Start Commit

e0a6bf0f0554e531e67b4324261afbb9bd493009

## 2. Active Options

```
[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false
```

## 3. F₂ Reproduction

First error: FDHTRotationCore.lean:5:23: unknown universe level `u`

Failing targets:
- FDHTRotationCore
- ThreadFamilyWitness
- ThreadPairR
- ThreadPairTests
- ThreadPair
- ThreadPairWitness

Observed error ceiling: 100 (maxErrors)

## 4. Direct Import Graph

| Module | Direct Imports |
|--------|----------------|
| FDHTRotationCore | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadFamilyWitness | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPairR | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPairTests | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPair | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPairWitness | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |

**Critical finding:** None of the six failing targets imports FDHTRotationCore.

Modules that import FDHTRotationCore:
- ChiralitySpec
- FamilyRotation
- FamilyRotationObs
- FamilyRotationPositive
- FamilyRotationRelation
- RotationDescent

## 5. Reverse Dependency from RotationCore

The six failing targets do NOT depend on FDHTRotationCore.

They share a common import pattern:
- FDHT_Audit_ArbitraryCollision
- FDHTThreadCore

## 6. RotationCore Error Ledger

First error: unknown universe level `u` at line 5

Error categories:
- unknown universe level u/v
- tactic failures
- unknown identifiers
- type mismatches

## 7. First Failed Declaration

variable {Store : Sort u} {Location : Sort v}

Error: unknown universe level `u`, unknown universe level `v`

Upstream requirements: universe u v declaration

## 8. RotationCore Counterfactual

Temporary change: added `universe u v` after `open KernelExprContext`

Result: module compiles cleanly (exit 0, no errors)

Classification: PRIMARY_UNIVERSE_BINDING

## 9. Downstream Target Analysis

| Target | RotationCore Dependency | First Local Error | Classification |
|--------|------------------------|-------------------|----------------|
| ThreadFamilyWitness | NO | unknown universe level u/v | LOCAL_PRIMARY_FAILURE |
| ThreadPair | NO | unknown universe level u/v | LOCAL_PRIMARY_FAILURE |
| ThreadPairR | NO | unknown universe level u/v | LOCAL_PRIMARY_FAILURE |
| ThreadPairTests | NO | unknown universe level u/v | LOCAL_PRIMARY_FAILURE |
| ThreadPairWitness | NO | unknown universe level u/v | LOCAL_PRIMARY_FAILURE |

## 10. Root-Cause Groups

| ID | Module | Category | Confidence |
|----|--------|----------|------------|
| RC1 | FDHTRotationCore | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC2 | ThreadFamilyWitness | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC3 | ThreadPair | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC4 | ThreadPairR | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC5 | ThreadPairTests | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC6 | ThreadPairWitness | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |

## 11. Error Accounting

OBSERVED FRONTIER CAPPED AT 100
GLOBAL ERROR COUNT NOT ESTABLISHED

All six targets have independent primary causes (missing universe u v).

## 12. Proposed Repair Order

Repair Unit 1: FDHTRotationCore explicit universe binding
Remeasure.

Repair Unit 2-6: Each downstream file explicit universe binding
Remeasure after each.

## 13. Source Immutability

SOURCE IMMUTABLE

Temporary specimens removed.

## 14. Boundary

F₂ dependency and causality were mapped. No tracked repair was performed.
100 diagnostics are ceiling-capped observations. Direct imports and declaration
dependencies are distinct. Proposed repair units require separate authorisation.
No new mathematics is claimed.

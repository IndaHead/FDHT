# FDHT E5A F₂D2 FamilyRotation Branch Report

## BRANCH MAPPING ≠ SOURCE REPAIR

## FIRST VISIBLE MODULE ≠ CAUSAL PARENT

## 1. Start State

Commit: 00adbbe139632efaa046253c856e88e30c2ac9bf

Options:
```
[leanOptions]
autoImplicit = false
relaxedAutoImplicit = false
```

Status: clean

FDHTRotationCore: PASS

## 2. Frontier Reproduction

Failing targets:
- FamilyRotation
- FamilyRotationObs
- ThreadFamilyWitness
- ThreadPair
- ThreadPairR
- ThreadPairTests
- ThreadPairWitness

First errors: unknown universe level u/v at variable declarations

## 3. Import Graph

| Module | Direct Imports |
|--------|----------------|
| FamilyRotation | FDHT_Audit_ArbitraryCollision, FDHTRotationCore, FDHTThreadCore |
| FamilyRotationObs | FDHT_Audit_ArbitraryCollision, FDHTThreadCore, FDHTRotationCore |
| ThreadFamilyWitness | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPair | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPairR | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPairTests | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |
| ThreadPairWitness | FDHT_Audit_ArbitraryCollision, FDHTThreadCore |

Key findings:
- FamilyRotation imports FDHTRotationCore: YES
- FamilyRotationObs imports FDHTRotationCore: YES
- FamilyRotationObs imports FamilyRotation: NO
- Five siblings import FamilyRotation modules: NO

## 4. FamilyRotation Analysis

First failure: variable {Store : Sort u} {Location : Sort v}

Error: unknown universe level u/v

Temporary intervention: added `universe u v` after open

Result: module compiles cleanly (exit 0)

Classification: PRIMARY_UNIVERSE_BINDING

## 5. FamilyRotationObs Analysis

First failure: variable {Store : Sort u} {Location : Sort v}

Error: unknown universe level u/v

Temporary intervention: added `universe u v` after open

Result: module compiles cleanly (exit 0)

Classification: PRIMARY_UNIVERSE_BINDING (independent of FamilyRotation)

## 6. Branch Classification

TWO_INDEPENDENT_BRANCHES

Both FamilyRotation and FamilyRotationObs fail independently with the same
primary cause (missing universe u v). Neither failure causes the other.

## 7. Five-Sibling Analysis

| Module | Intervention | Result |
|--------|--------------|--------|
| ThreadFamilyWitness | universe u v | PASS |
| ThreadPair | universe u v | PASS |
| ThreadPairR | universe u v | PASS |
| ThreadPairTests | universe u v | PASS |
| ThreadPairWitness | universe u v | PASS |

Classification: HOMOGENEOUS_UNIVERSE_UNITS

## 8. Root-Cause Groups

| ID | Module | Category | Confidence |
|----|--------|----------|------------|
| RC1 | FamilyRotation | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC2 | FamilyRotationObs | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC3 | ThreadFamilyWitness | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC4 | ThreadPair | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC5 | ThreadPairR | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC6 | ThreadPairTests | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |
| RC7 | ThreadPairWitness | PRIMARY_UNIVERSE_BINDING | ESTABLISHED |

## 9. Causal Graph

All seven modules have independent primary failures. No cascade relationships
between them.

## 10. Error Accounting

OBSERVED DIAGNOSTICS CAPPED AT 100

All seven modules have independent primary causes.

## 11. Proposed Repair Order

All seven modules can be repaired independently. Recommended order:

1. FamilyRotation universe repair
2. FamilyRotationObs universe repair
3. ThreadFamilyWitness universe repair
4. ThreadPair universe repair
5. ThreadPairR universe repair
6. ThreadPairTests universe repair
7. ThreadPairWitness universe repair

Remeasure after each or after all.

## 12. Source Immutability

SOURCE IMMUTABLE

Temporary specimens removed.

## 13. Boundary

FamilyRotation branch dependencies were mapped. Five sibling modules were tested
separately. No tracked repair occurred. Temporary universe declarations were
diagnostic only. Proposed repairs require separate authorisation. No new
mathematics is claimed.

# FDHT E5I-T Structural Type Extraction

## 1. Start State

Commit: 30ceafa328a621d49600816b883c8fc4883c144a

## 2. Active Expr API

Constructors handled:
- bvar
- fvar
- mvar
- sort
- const
- app
- lam
- forallE
- letE
- lit
- mdata
- proj

## 3. Canonical Representation

Structural serialisation using validated Level representation.

## 4. Level Integration

Uses serialiseLevel for sort levels and const universe arguments.

## 5. Synthetic Controls

| Control | Result |
|---------|--------|
| Const | const(Nat,[]) |
| Sort Prop | sort(zero) |
| Sort Type | sort(succ(zero)) |
| Bvar | bvar(0) |
| App | app(const(List,[]),const(Nat,[])) |
| Forall | forall(sort(succ(zero)),bvar(0),default) |

## 6. Status

STRUCTURAL_TYPE_EXTRACTION_IMPLEMENTED

Synthetic controls pass. Real TrajectoryBoundary comparison pending.

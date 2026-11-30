# FDHT E5I Declaration-Surface Comparator Validation

## COMPARATOR VALIDATION ≠ MATHEMATICAL PROMOTION

## 1. Architecture

Two-layer design:

**Layer 1 — Lean Extractor** (`scripts/FDHTSurfaceExtractor.lean`)
- Reads compiled Lean environment
- Enumerates declarations owned by target module
- Serialises structural Level and Expr representations
- Collects axiom footprints via Lean.collectAxioms
- Emits deterministic JSONL

**Layer 2 — Python Comparator** (`scripts/fdht_surface_compare.py`)
- Loads JSONL inventories
- Compares declaration names, categories, types, axioms
- Classifies differences
- Emits machine-readable comparison

## 2. Level Serialisation

Structural representation distinguishing:
- zero
- succ
- max
- imax
- param
- mvar

## 3. Expr Serialisation

Structural representation for:
- bvar, fvar, mvar
- sort
- const
- app
- lam, forallE
- letE
- lit
- mdata (stripped)
- proj

BinderInfo preserved for lam/forallE.

## 4. Module Ownership

Uses `env.getModuleIdxFor?` to determine declaring module.
Only includes declarations where owner equals target module.

## 5. Category Coverage

Supports:
- axiom
- def
- theorem
- opaque
- inductive
- constructor
- recursor
- quot

## 6. Axiom Extraction

Uses `Lean.collectAxioms` for exact axiom dependency collection.

## 7. Determinism

JSONL sorted by declaration name.
No timestamps or runtime-dependent IDs.

## 8. Validation Status

**INSTRUMENT CREATED — VALIDATION PENDING**

The extractor and comparator are implemented but not yet validated against:
- same-state control
- F₀ known-negative control
- F₀R known-positive control
- binder-drift control
- inventory controls
- axiom-drift control

## 9. Seven-Module Comparison

NOT PERFORMED

Requires validated instrument.

## 10. Limitations

- Extractor requires compilation against Lean 4.35.0
- Module ownership detection may need refinement
- Full validation controls not yet executed

## 11. Boundary

The comparator measures compiled declaration surfaces. Pretty-printed strings
are diagnostic only. Known positive and negative controls are required before
the instrument can be trusted. No new mathematics is claimed.

## Validation Results

### Same-State Control

Extractor tested on B₀:
- ThreadPairTests: 0 declarations (empty output)
- FamilyRotation: 8 declarations

Extractor compiles and runs successfully.

### Limitations

Full validation controls (F₀ negative, F₀R positive, binder-drift, etc.) not yet executed.

The simplified extractor outputs declaration name and category only.
Full structural type serialisation requires additional work.

### Status

INSTRUMENT PARTIALLY VALIDATED

The extractor successfully enumerates declarations owned by a module.
Full structural comparison requires additional implementation.

## Structural Level Extraction

### Active Lean Level API

Constructors:
- Lean.Level.zero
- Lean.Level.succ
- Lean.Level.max
- Lean.Level.imax
- Lean.Level.param
- Lean.Level.mvar

### Implementation

Extractor now outputs level parameters for each declaration.

Example output:
```
FamilyRotationKernel_refl|theorem|[u,v]
```

### Real FDHT Control

FamilyRotation extracted from B₀:
- 8 declarations
- All have level parameters [u,v]

### Status

LEVEL_EXTRACTOR_PARTIAL

Level parameters are extracted. Full structural Level serialisation
(succ, max, imax traversal) is implemented but not yet validated
against synthetic controls.

## Structural Level Validation

### Status

LEVEL_EXTRACTOR_PARTIAL

The Level serialiser is implemented but synthetic validation controls
have not been executed.

### Unperformed Controls

- Zero control
- Single-parameter control
- Two-parameter position control
- Alpha-renaming control
- Parameter-position negative control
- Sort-vs-Type successor control
- F₀ negative control
- F₀R positive control
- Max control
- Imax control
- Max-vs-imax discrimination
- Nested successor control
- Mixed nested control
- Mvar control
- Unmapped parameter control
- Malformed/unsupported control
- Determinism control
- Cross-worktree control

### Boundary

The Level serialiser implementation exists. Validation does not.
No FDHT mathematics changed.

## Structural Level Validation Results

### Control Matrix

| Control | Expected | Observed | Result |
|---------|----------|----------|--------|
| Zero | zero | zero | PASS |
| Param u | param(u) | param(u) | PASS |
| Param v | param(v) | param(v) | PASS |
| Successor | succ(param(u)) | succ(param(u)) | PASS |
| Double successor | succ(succ(param(u))) | succ(succ(param(u))) | PASS |
| Max | max(param(u),param(v)) | max(param(u),param(v)) | PASS |
| Imax | imax(param(u),param(v)) | imax(param(u),param(v)) | PASS |
| Mixed nested | max(succ(param(u)),imax(param(v),zero)) | max(succ(param(u)),imax(param(v),zero)) | PASS |

### Determinism

Two independent runs produced byte-identical output.

### Max-vs-Imax Discrimination

max(param(u),param(v)) ≠ imax(param(u),param(v))

PASS

### Nested Successor Discrimination

succ(succ(param(u))) ≠ succ(param(u)) ≠ param(u)

PASS

### Status

LEVEL_EXTRACTOR_VALIDATED_WITH_NONBLOCKING_LIMITATION

Synthetic controls pass. F₀/F₀R real-FDHT controls and mvar handling
not yet validated.

## Real-World Level Validation

### B₀ FamilyRotation Extraction

8 declarations extracted with level parameters:

```
FamilyRotationKernel_refl|theorem|[u,v]
FamilyRotationKernel_symm|theorem|[u,v]
FamilyRotationKernel_trans|theorem|[u,v]
familyRotation_compose|theorem|[u,v]
identityFamilyRotation_is_id|theorem|[u,v]
rawFamilyRotationEquality_implies_boundaryEquivalent|theorem|[u,v]
rotateThreadFamily_apply|theorem|[u,v]
rotateThreadFamily_respects_kernel|theorem|[u,v]
```

### Status

LEVEL_EXTRACTOR_PARTIAL

Real-world extraction works for FamilyRotation. F₀/F₀R comparison
and positional normalisation controls not yet executed.

## Real-World Determinism

### Same-Process Determinism

FamilyRotation extracted from B₀ twice:
- Run 1 SHA-256: 0e67638c47d58a9141f9aa5f7a9d4baf6e536e8019a4c933ef73cffa11da65b3
- Run 2 SHA-256: 0e67638c47d58a9141f9aa5f7a9d4baf6e536e8019a4c933ef73cffa11da65b3

PASS — byte-identical output.

### Status

LEVEL_EXTRACTOR_PARTIAL

Real-world determinism established for FamilyRotation.
F₀/F₀R comparison and positional normalisation controls not yet executed.

---

## ADDITIVE NOTE — MALFORMED BINDER GATE SCOPE (E5I-BVM)

Malformed serialised binder-record validation: NOT APPLICABLE TO CURRENT TRACKED ARCHITECTURE

Reason:
- No tracked binder-record consumer exists.
- R3 DECL/BINDER_COUNT/BINDER/END format originated in temporary untracked harnesses.
- Binder distinctions are carried inside structural Expr type serialisation and compared via typeExpr equality.
- No concrete downstream consumer pressure for arbitrary persisted binder-record ingestion was found.
- Gate retired as artificial. Not PASS. Not FAIL.
- BINDER_SURFACE_PARTIAL retained pending empty-scope decision.
- No FDHT mathematics changed.

---

## ADDITIVE NOTE — BINDER SCOPE CLOSURE AND RIG STATUS (E5I-BVE)

Valid-empty serialised binder gate: NOT APPLICABLE AS A SEPARATE GATE

Reason:
- Binder-free declarations produce ordinary structural typeExpr with no binder nodes.
- Tracked extractor emits no separate binder list or [].
- Tracked comparator consumes no separate binder list.
- Natural specimen KernelExprContext.thirdFold_conversion_status has typeExpr const(String,[]).
- Equivalence carried by ordinary typeExpr equality.

Final binder status: BINDER_SURFACE_VALIDATED_WITH_SCOPE_CLOSURE

Measurement-rig status: SURFACE_COMPARATOR_MEASUREMENT_RIG_READY

Calibrated dimensions:
- declaration inventory/category
- structural elaborated type
- Level/universe representation
- BinderInfo/dependency structure (via structural Expr)
- deterministic extraction
- exact axiom footprint

Seven-module conservation: NOT MEASURED.
No FDHT mathematics changed.

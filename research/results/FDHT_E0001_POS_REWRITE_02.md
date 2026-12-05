# FDHT E0001-POS-REWRITE-02

## Classification
A — PROSPECTIVE τAB AUTHORITY CONTRACT FROZEN;
    SEPARATE EXECUTION AUTHORISED

## Contract class
PROSPECTIVE_EXPERIMENTAL_AUTHORITY

## τAB
FORM A → FORM B representation rewrite

## Source before (FORM A)
universe w x
variable {Store : Type w}
variable {Location : Type x}

## Source after (FORM B)
universe w x
variable {Store : Sort (w + 1)}
variable {Location : Sort (x + 1)}

## Target
fdht/FDHT_Audit_ArbitraryCollision.lean:469-471

## Authority
execution_authorised: true
patch_generation_authorised: true
patch_application_authorised: true
execution_count: exactly one bounded treatment
downstream_repairs_authorised: false
promotion_authorised: false
d33_establishment_authorised: false

## Preservation consumers
C1–C8 frozen (declaration identity, elaborated type structure, universe
structure with u = w / v = x, typed dependencies, trust/axiom footprint,
build, structural conservation, provenance).

## Controls
Historical Γ₀ (E0001 STOP) remains unchanged.
R0001 authority is not transferred.
No patch generated or applied in Phase 1.
No source mutation in Phase 1.

## Phase 2
Requires a separate execution contract starting from this commit.

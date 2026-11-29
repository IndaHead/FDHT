# FDHT E5A AutoImplicit Disablement Baseline

## Verdict

D — MEASUREMENT INCOMPLETE

The first 100 unique exposed compiler sites are exclusively Store/Location
explicit-binding failures in FDHT_Audit_ArbitraryCollision.lean. Lean
stopped at maxErrors = 100, so additional failures may remain hidden in that
module or downstream modules. Only one measurement run was completed, so
repeatability and the complete repair surface are not established.

## 1. Frozen Starting Commit

0211411fa1df5a798daa576136918372bed709f9

Parent: e095f8933e828164110b66cd892240f13d4dc370

## 2. Exact Option Diff

```diff
+[leanOptions]
+autoImplicit = false
+relaxedAutoImplicit = false
```

No other lakefile changes.

## 3. Option Activation Control

setup.json confirms: `"options": {"relaxedAutoImplicit": false, "autoImplicit": false}`

Verbose build produces notes: "It is not possible to treat `Store` as an implicitly bound variable here because the `autoImplicit` option is set to `false`."

OPTIONS ACTIVE.

## 4. Ordinary Build Result

Command: `lake build`
Exit: non-zero
First error: FDHT_Audit_ArbitraryCollision.lean:1010:28 Unknown identifier `Store`
Stopping behaviour: stops after maxErrors (100) on first failing module.

## 5. Root-by-Root Matrix

Roots attempted: 49
PASS: 1 (FDHTFinPigeonhole)
FAIL: 48

All failures cascade from FDHT_Audit_ArbitraryCollision.

## 6. Unique Source Sites

Root observation count: 4800 observations from 48 roots reaching the first 100 reported sites
Exposed unique site count: 100, capped by Lean maxErrors = 100
Deduplication method: file + line + column + identifier

All 100 exposed sites in: fdht/FDHT_Audit_ArbitraryCollision.lean

Note: These 100 sites represent the first exposed frontier, not the complete
repair surface. Additional failures may remain hidden beyond the compiler ceiling.

## 7. Identifier Classification

| Identifier | Unique sites | Root observations |
|------------|--------------|-------------------|
| Store      | 50           | 2400              |
| Location   | 50           | 2400              |

No universe identifiers. No type parameters. No value parameters. No namespace/declaration resolution issues.

## 8. Affected Files / Declarations

| File | Site count | Identifiers |
|------|------------|-------------|
| fdht/FDHT_Audit_ArbitraryCollision.lean | 100 | Store, Location |

## 9. All-Roots Measurement

Not separately measured. Root-by-root scan covers all 49 roots.

## 10. Audit Measurement

Not run. Build failure prevents complete audit. Previous artefacts preserved.

## 11. Source Immutability

No Lean source modified. Only lakefile.toml changed.

SOURCE IMMUTABLE.

## 12. Repeatability

NOT ESTABLISHED — one measurement run

The reported diagnostics were internally consistent across the 48 importing
roots, but only one measurement run was completed. Full repeatability is not
established.

## 13. Permanent / Research Boundary

All failures in permanent source (FDHT_Audit_ArbitraryCollision.lean).
No research probe failures included.

## 14. Repair-Surface Classification

FIRST EXPOSED FRONTIER CONSISTENT WITH EXPLICIT-BINDER PRESSURE

All currently exposed sites concern Store or Location. No non-explicitness
issue was observed within the first 100 reported sites. Additional errors may
be hidden beyond the compiler ceiling. Downstream surfaces have not yet been
exposed. Complete explicit-binder-only classification remains unestablished.

## 15. E5A Boundary

E5A establishes:

- the two options are active;
- the option-enabled build fails;
- the first exposed 100 sites are Store/Location identifier failures;
- those sites reside in FDHT_Audit_ArbitraryCollision.lean;
- the first exposed frontier is consistent with explicit-binding pressure;
- source remained unchanged.

E5A does not establish:

- the complete failure count;
- the complete affected-file set;
- complete explicit-binder-only repairability;
- downstream cleanliness;
- repeatability;
- successful E5 repair;
- unchanged final axiom footprints;
- promotion readiness.

## 16. Next Permitted Transition

The staged route for subsequent work:

1. Repair only the measured Store/Location sites in FDHT_Audit_ArbitraryCollision.lean.
2. Preserve declaration names and mathematical statements.
3. Use only explicit universe, variable or binder declarations justified by compiler diagnostics.
4. Rebuild under disabled autoImplicit.
5. Measure the newly exposed frontier.
6. Repeat layer by layer until the build passes or a non-explicitness problem appears.
7. After a clean build: run the full declaration audit, compare declaration names and axiom footprints with the pre-E5 boundary, run all-roots import, and perform a separate promotion-readiness decision.

This report does not authorise E5B source repair.

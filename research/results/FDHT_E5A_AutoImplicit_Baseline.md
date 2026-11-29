# FDHT E5A AutoImplicit Disablement Baseline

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

Root observation count: 4800 (48 roots × 100 sites)
Unique site count: 100
Deduplication method: file + line + column + identifier

All 100 sites in: fdht/FDHT_Audit_ArbitraryCollision.lean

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

Single measurement run. Failure surface deterministic: all sites are Store/Location unknown identifiers at fixed locations.

## 13. Permanent / Research Boundary

All failures in permanent source (FDHT_Audit_ArbitraryCollision.lean).
No research probe failures included.

## 14. Repair-Surface Classification

EXPLICIT-BINDER-ONLY SURFACE

All 100 unique permanent failures are attributable to Store and Location identifiers that can be made explicit without theorem/definition semantic change.

Likely repair form: explicit variable declarations or explicit binders for Store and Location.

## 15. E5A Boundary

E5A measures the effect of disabling autoImplicit.
E5A changes no Lean source.
E5A performs no repair.
Compiler errors are evidence, not regressions to hide.
The option-enabled baseline is not yet a promoted permanent state.
E5A does not begin E5B.
E5A establishes no new mathematics.

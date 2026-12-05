# E0001-RESEARCH-MODULE-PACKAGING-01

Research-local Lean module resolution for the d33 research probe set.

## Module inventory

| File | Imports | Notes |
|------|---------|-------|
| SourceLayer.lean | none | generic SufficientFor / ObservableLoss |
| SourceProvenanceLayer.lean | none (open SourceLayer) | historical missing import |
| SourceAuthorityLayer.lean | none | |
| E0001RewriteAuthorityWitness.lean | none | |
| E0001TauABAuthorityWitness.lean | none | |
| AuthorityErase01R2.lean | none | self-contained |
| E0001TwoChannelSeparation.lean | SourceLayer, SourceProvenanceLayer, AuthorityErase01R2 | |
| E0001CommonSufficiencyIntegration.lean | SourceLayer, SourceProvenanceLayer, AuthorityErase01R2 | |
| E0001FourLayerSeparation.lean | none | |
| PositiveAuthority01.lean | none | |

## Direct failure (reproduced)

```
cd research/d33/lean
lean E0001CommonSufficiencyIntegration.lean
# unknown module prefix 'SourceLayer'
```

## Temporary package success (reproduced)

Requires temporary `import SourceLayer` at top of SourceProvenanceLayer.lean (not committed). With the research-local lakefile below, the full graph builds.

## Root cause

MODULE_SEARCH_PATH_ONLY for files that declare imports.
IMPORT_GRAPH_DEFECT in SourceProvenanceLayer.lean (uses `open FDHTResearch.SourceLayer` without `import SourceLayer`).

## Minimal packaging

- `research/d33/lakefile.toml` (srcDir = "lean")
- `research/d33/lean-toolchain` (v4.35.0)

Historical Lean files unchanged.
Permanent project configuration unchanged.

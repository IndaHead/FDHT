# E0001-IMPORT-CLOSURE-ADAPTER-01

## Historical hashes (frozen)

- SourceLayer.lean: 2eaeba7973b888c46e10c2273089df8691c0d7ee7deb141334e791eb2ec651cc
- SourceProvenanceLayer.lean: caa05cd3d0bec76f66b66e4244efe857bc762945cc6dec1b1036436481909716
- AuthorityErase01R2.lean: ea3c1499482fc0cfcf57ebed6950bdbda5b2ef6706bad9fc20d7536111f977d8
- E0001TwoChannelSeparation.lean: bbc35dbb5c2e2989a57d09c54550f6f496e0340d235496bd5025a08e6aa7bc6d
- E0001CommonSufficiencyIntegration.lean: 4ea9821692bb0bdefbfcb90826e4a11145f32bed12eaecfe2367bcca630b852c

## Defect reproduction

Command: `cd research/d33 && lake build SourceProvenanceLayer`

First failing module: SourceProvenanceLayer

Exact diagnostic (first error):
```
error: lean/SourceProvenanceLayer.lean:12:5: unknown namespace `FDHTResearch.SourceLayer`
```
Exit status: 1

## Temporary adapter test

Adapter source (uncommitted):
```
import SourceLayer
import SourceProvenanceLayer
```

Result: FAIL. Lake elaborates SourceProvenanceLayer independently; the adapter's import of SourceLayer does not inject the namespace into SourceProvenanceLayer. Same unknown-namespace diagnostic occurs during adapter build.

## Classification

MODULE_REQUIRES_LOCAL_IMPORT_DECLARATION

HISTORICAL IMPORT DEFECT CANNOT BE CLOSED BY EXTERNAL ADAPTER

## Smallest future repair (not authorised)

Add `import SourceLayer` as the first line of SourceProvenanceLayer.lean.

REPAIR NOT AUTHORISED BY THIS CONTRACT.

## Seams

- Search-path seam: ESTABLISHED (research-local package)
- Historical import declaration: ESTABLISHED DEFECT / NOT CLOSED BY ADAPTER

Historical files unchanged.

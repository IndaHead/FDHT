# FDHT D33-SCHEMA-R1 — Instance-Schema Repair (C1 + C4)

## Classification
A — C1/C4 INSTANCE-SCHEMA REPAIR ESTABLISHED

## Why C1 and C4 only
D33-SCHEMA-OWN-01 established these two controls as sole INSTANCE_SCHEMA owners.
The other seven remain assigned to SEMANTIC_VALIDATOR or BOTH and are out of scope.

## Conditional semantics added

### C1 — D33_DECLARATION_INVENTORY_RECORD
```
if disposition == "COMMON"
then baseline_present == true AND candidate_present == true
```
Implemented via Draft 2020-12 allOf/if/then.

### C4 — D33_DRIFT_LEDGER_RECORD
```
if classification == "NOT_ESTABLISHED"
then resolved == false
```
Implemented via Draft 2020-12 allOf/if/then.

## Fixture results
| Control | Valid baseline | Invalid baseline | Valid post | Invalid post |
|---|---|---|---|---|
| C1 | PASS | ACCEPTED | PASS | REJECTED |
| C4 | PASS | ACCEPTED | PASS | REJECTED |

## Regression
17/17 valid fixtures still PASS.

## Non-action
C2, C3, C5, C6, C7, C8, C9 were not repaired.
Validator was not modified.
No other schemas were modified.

## Firewalls
- Validator modified: NO
- Other frozen schemas modified: NO
- fdht/ changed: NO
- Lean mathematics changed: NO
- D32 reconstructed: NO
- D33 constructed: NO
- D33 authorised: NO
- Promotion authorised: NO

## STOP

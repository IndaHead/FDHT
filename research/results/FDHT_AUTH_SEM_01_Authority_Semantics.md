# FDHT AUTH-SEM-01 — Missing Authority Semantics Mapping

## Classification
B — AUTHORITY DISTINCTIONS PARTIALLY RECOVERED;
    POSITIVE REWRITE SEMANTICS REMAIN OPEN

## Recovered atomic distinctions
- R0001 operation authority: ADD_EXPLICIT_BINDER on Store_Location_PAIR authorised.
- Downstream repair authority: explicitly false for R0001.
- Transformation-class authority: STRICT_EXPLICITISATION authorised; unrelated cleanup / optimisation / refactor forbidden.
- E0001 execution authority: false.
- E0001 observational authority only.
- Promotion authority: false.

## Relational status
Authority is evidenced as attaching to authority evidence plus a proposed transition.
No evidence supports treating authority as an intrinsic property of a source representation.

## Positive rewrite authority
NOT EXPRESSIBLE.
The contracts establish that no A→B rewrite authority was recovered.
They do not define the conditions under which such a rewrite would be authorised.

## Existing context adequacy
PARTIALLY_SUFFICIENT for historical negative boundaries.
INSUFFICIENT for counterfactual positive rewrite authority.

## AUTH-ERASE-01
Reopening criterion: semantics must be able to express both unauthorised and authorised outcomes for the same proposal under differing authority evidence, without changing source, provenance, elaboration or proposal.
Current status: BLOCKED.

## Side-channel status
Provenance: established bounded distinction.
Authority: candidate, blocked by missing positive semantics.
Two-side-channel architecture: NOT ESTABLISHED.

## Prior layers
Unchanged.

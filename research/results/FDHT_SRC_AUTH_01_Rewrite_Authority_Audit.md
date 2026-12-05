# FDHT SRC-AUTH-01 — Antecedent Source / Rewrite Authority Audit

## Classification
A — A→B REWRITE NOT AUTHORISED; FORM A IS UNIQUE BOUNDED CONTINUATION

## Antecedent
R0001 execution commit 8e03f12815a2ef9a1890c81fde4d8d6ab3651556
introduced FORM A in `fdht/FDHT_Audit_ArbitraryCollision.lean`.

## Authority recovered
- R0001: execution authorised for the specific patch only.
  `downstream_repairs_authorised = false`.
- D33 construction contract: authorised transformation class is
  STRICT_EXPLICITISATION. Unrelated cleanup and optimisation/refactor
  are forbidden.
- E0001 / POLY: `execution_authority = false`, `patch_applied = false`.
  Observational only.

## A→B rewrite
No pre-existing contract was recovered that authorises replacing
FORM A with FORM B.

FORM B was introduced only as an analytical candidate.

## Preservation-by-default
Not explicitly stated as a general rule.
Derived from the bounded mutable surface of R0001 plus the absence of
further execution authority.

Disposition: DERIVED_FROM_BOUNDED_MUTABLE_SURFACE

## Admissible set
{FORM A}

## Peer status
PEER_STATUS_REFUTED

E0001 treated FORM A and FORM B as peer candidates for canonical-form
analysis. The recovered authority trajectory does not admit FORM B as
an authorised source output.

## Impact
- Canonical-form result remains correct but answers a different question.
- Bounded authorised continuation is {FORM A}.
- SRC-SUFF-01 collision remains valid for provenance-erased
  representations but is not decisive for the actual transformation
  consumer.

## STOP

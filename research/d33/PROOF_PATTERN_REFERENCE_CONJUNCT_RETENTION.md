# PROOF PATTERN: PRESERVE THE BRANCH-RELEVANT CONJUNCT

**E0001-PROOF-PATTERN-NOTE-01**  
**Status:** Documentation only. No new mathematics.  
**Date:** 2026-12-06

## 1. Context

During diagnosis of the blocked `allocated_occurrence_unambiguous`,
`allocated_artefact_unambiguous`, and `allocated_origin_unambiguous`
theorems in `E0001ProspectiveReferenceVerify01.lean`, a finite
correspondence relation of the form:

    AllocatedCorresponds evidence occurrence reference

was found to produce, after unfolding, a conjunction for each allocation
constructor:

    occurrence = frozenOccurrence
    ∧
    reference = allocatedString

The failure was localised to proof structure: the proof script discarded
the conjunct that was load-bearing for the current branch class.

## 2. Exact finite conjunction shape

For each constructor of `E0001AllocatedReferenceEvidence`:

    | .historicalFormAAllocation, o, r =>
        o = historicalFormAWithOrigin ∧ r = "HISTORICAL_FORM_A_AT_B0"
    | .polyAnalyticalFormBAllocation, o, r =>
        o = polyAnalyticalFormBWithOrigin ∧ r = "POLY_ANALYTICAL_FORM_B"
    | .experimentalFormBAllocation, o, r =>
        o = experimentalFormBWithOrigin ∧ r = "EXPERIMENTAL_FORM_B_AT_B1"

## 3. Matching-branch pattern

When both correspondence hypotheses use the **same** allocation constructor,
the load-bearing information is the **occurrence equality**.

Example shape:

    h₁ : x = O ∧ r = R
    h₂ : y = O ∧ r = R

Retain:

    hx : x = O
    hy : y = O

Then rewriting yields `C x = C y` for the tested consumers.

Proof pattern:

    rcases h₁ with ⟨hx, _⟩
    rcases h₂ with ⟨hy, _⟩
    rw [hx, hy]

## 4. Mismatch-branch pattern

When the correspondence hypotheses use **different** allocation constructors,
the load-bearing information is the **reference equality**.

Example verified poly/experimental branch:

    h₁ : x = polyAnalyticalFormBWithOrigin ∧ r = "POLY_ANALYTICAL_FORM_B"
    h₂ : y = experimentalFormBWithOrigin ∧ r = "EXPERIMENTAL_FORM_B_AT_B1"

## 5. Exact failed projection

The failed proof used:

    rcases h₁ with ⟨hx, _⟩
    rcases h₂ with ⟨hy, _⟩

This discarded exactly:

    r = "POLY_ANALYTICAL_FORM_B"
    r = "EXPERIMENTAL_FORM_B_AT_B1"

After those conjuncts were discarded, Lean was left with a consumer-equality
goal between different frozen occurrences.

## 6. Exact retained projection

The corrected diagnostic retained the reference equalities:

    rcases h₁ with ⟨_, hrPoly⟩
    rcases h₂ with ⟨_, hrExperimental⟩

Then:

    have hBad :
        "POLY_ANALYTICAL_FORM_B"
          =
        "EXPERIMENTAL_FORM_B_AT_B1" :=
      hrPoly.symm.trans hrExperimental
    simp at hBad

This closed the actual correspondence branch.

## 7. Compiler-verified String contradiction

The pure String contradiction compiled under Lean 4.35.0:

    theorem poly_experimental_same_ref_false
        (r : String)
        (hPoly : r = "POLY_ANALYTICAL_FORM_B")
        (hExperimental : r = "EXPERIMENTAL_FORM_B_AT_B1") :
        False := by
      have hBad :
          "POLY_ANALYTICAL_FORM_B"
            =
          "EXPERIMENTAL_FORM_B_AT_B1" :=
        hPoly.symm.trans hExperimental
      simp at hBad

No `native_decide`. No custom axioms. No semantic modification.

## 8. Consumer-independent mismatch result

A faithful reproduction of the real poly/experimental
`AllocatedCorresponds` branch compiled when the reference equalities were
retained. The branch did not require semantic use of
`refinedOccurrenceConsumer` nor the occurrence equalities after the
reference contradiction was available. The mismatch contradiction is
therefore consumer-independent within the tested branch.

## 9. Scope limitation

This is **not** new FDHT mathematics.  
This is **not** a generic theorem about Lean proofs.  
This is a verified proof-engineering lesson from the bounded E0001
allocated-reference fixture.

It illustrates an existing FDHT discipline: information that appears
locally discardable may be load-bearing for the current consumer.

Do not promote the proof-script incident itself into evidence for a new
mathematical abstraction.

## 10. NO NEW MATHEMATICS

This note records a proof-structure observation only.  
No definitions were changed.  
No theorem statements were changed.  
No new mathematical abstraction is claimed.

## 11. Current downstream blockers preserved

Full-module verification remains blocked by separate pre-existing gaps in:

    allocated_correspondence_grounded
    allocated_consistent_across_evidence

These are outside the scope of the three unambiguity proof-body repairs.

## 12. No architectural promotion

This note does **not** claim:

- the whole target module builds;
- `FrozenGroundedCorrespondence` is inhabited;
- the prospective reference system is fully verified;
- a MemoryState6 adapter exists;
- D33 is established;
- promotion is authorised.

Current verified result is narrower: the three allocated-reference
unambiguity proof bodies have a compiler-verified repair pattern;
full-module verification remains blocked by separate pre-existing
grounding/consistency proof gaps.

## General bounded pattern

For this finite correspondence fixture:

    MATCHING BRANCH  → preserve occurrence equality
    MISMATCH BRANCH  → preserve reference equality

The choice of retained conjunct depends on the obligation being discharged.
Do not mechanically project the same conjunct in every branch.

---

**Classification:** PROOF-PATTERN NOTE RECORDED APPEND-ONLY; NO MATHEMATICAL OR SOURCE MUTATION


---

## LEAN CODE-REVIEW CHECKLIST

**Heuristic:** PRESERVE THE BRANCH-RELEVANT CONJUNCT  
**Status:** Reusable proof-engineering heuristic. Not new mathematics.  
**Derived from:** bounded E0001 reference-conjunct diagnostic.

### Lean code review: branch-relevant evidence

Before approving a proof that destructures structured evidence:

- [ ] **Identify the current consumer/goal.**
      State which distinction must survive this branch.

- [ ] **Inspect every conjunct before `_`.**
      Do not discard a field solely because another branch did not need it.

- [ ] **Classify the branch.**
      Is this a matching case or a mismatch case?

- [ ] **Matching branch: retain sameness evidence.**
      Preserve the equality that reduces both sides to the same object.

- [ ] **Mismatch branch: retain distinction evidence.**
      Preserve the equality or witness exposing the incompatible values.

- [ ] **Check projection safety.**
      Before `rcases h with ⟨x, _⟩`, ask whether `_` contains information
      required to close the current goal.

- [ ] **Inspect the actual Lean goal before redesigning anything.**
      A tactic/elaboration failure is not evidence of a semantic failure.

- [ ] **Localise with one microscopic branch first.**
      Prove the smallest failing case independently before transplanting a
      repair.

- [ ] **Separate semantic failure from proof-structure failure.**
      Do not alter definitions, consumers, or theorem statements to repair
      tactic plumbing.

- [ ] **Prefer ordinary elimination first.**
      Use `rcases`, `rw`, explicit equality composition, `simp`, and
      ordinary `decide` where appropriate before stronger automation.

- [ ] **Transplant only a compiler-verified micro-pattern.**
      Do not generalise a guessed tactic shape.

- [ ] **Freeze semantics during proof repair.**
      Definitions, consumers, evidence, reference values and theorem
      statements stay unchanged unless a separate boundary authorises a
      change.

- [ ] **Re-run build and axiom audit after repair.**

- [ ] **Record the exact verification boundary.**
      A local proof repair does not imply downstream package verification.


### Short review comment

```
REVIEW HEURISTIC:
Before discarding a conjunct with `_`, identify the current branch
consumer.

Matching branch:
    preserve sameness evidence.

Mismatch branch:
    preserve distinction evidence.

Discard only after proving the omitted conjunct is irrelevant to the
current obligation.
```


### Bounded E0001 example

Failed mismatch extraction:

```lean
rcases h₁ with ⟨hx, _⟩
rcases h₂ with ⟨hy, _⟩
```

This discarded the two reference equalities needed to prove that the
mismatch branch was impossible.

Correct mismatch extraction:

```lean
rcases h₁ with ⟨_, hrPoly⟩
rcases h₂ with ⟨_, hrExperimental⟩

have hBad :
    "POLY_ANALYTICAL_FORM_B"
      =
    "EXPERIMENTAL_FORM_B_AT_B1" :=
  hrPoly.symm.trans hrExperimental

simp at hBad
```

Matching cases use the complementary projection:

```lean
rcases h₁ with ⟨hx, _⟩
rcases h₂ with ⟨hy, _⟩
rw [hx, hy]
```


### Scope note

This checklist is a reusable proof-engineering heuristic derived from a
bounded E0001 Lean debugging result.

It does not establish new mathematics.

It does not prohibit `_`.

It requires reviewers to justify that discarded proof information is
irrelevant to the current obligation.

**NO NEW MATHEMATICS.**

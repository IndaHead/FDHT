# Probe Index

| Name | Backlog | Status | Original Path | Archived Path | SHA256 | Compile Exit | Trust | Promoted |
|------|---------|--------|---------------|---------------|--------|--------------|-------|----------|
| n6_halfpower_probe | #14 | PROMOTED HISTORICAL FIXTURE | /tmp/n6_halfpower_probe.lean | research/probes/backlog_14/n6_halfpower_probe.lean | c693a9135748b9baa8289656b047755ef4d9706f32c44c420e0d2882254da30f | 0 (after API-drift adaptation; re-adapted to Lean 4.35.0) | [propext, Quot.sound] | YES (fdht/FDHTEvenCycleRegression6.lean) |
| n8_halfpower_probe | #14 | PROMOTED HISTORICAL FIXTURE | /tmp/n8_halfpower_probe.lean | research/probes/backlog_14/n8_halfpower_probe.lean | 6e37cfcd6a8b286c95580b9173d2cbc509191c2adbdf4003a03e16e908c272e7 | 0 (after API-drift adaptation; re-adapted to Lean 4.35.0) | [propext, Quot.sound] | YES (fdht/FDHTEvenCycleRegression8.lean) |
| fdht_neighbourhood_transport_probe | #15D | PROBE VERIFIED | /tmp/fdht_neighbourhood_transport_probe.lean | research/probes/backlog_15/fdht_neighbourhood_transport_probe.lean | 2b182702b6c3f0ecab27a61d518ffc92963032ba23b9ed9e2a439a75876743a4 | 0 | no axioms / [propext] | NO |
| fdht_reachability_transport_probe | #15E | PROBE VERIFIED | /tmp/fdht_reachability_transport_probe.lean | research/probes/backlog_15/fdht_reachability_transport_probe.lean | 14b992111e353c6117281e5db918d6d3397c4ee5b0011d8b3e267465793d61d3 | 0 | no axioms / [propext] | NO |

## Unrecovered

| Probe | Status |
|-------|--------|
| n2_no_early_return | HISTORICAL PROBE REFERENCED; EXACT ARTEFACT UNRECOVERED |
| n4_coordinate_table_no_early_return | HISTORICAL PROBE REFERENCED; EXACT ARTEFACT UNRECOVERED |

## Backlog #16 — Projected Nonidentity

**Status:** CLOSED (research probe only)  
**Authority:** RESEARCH PROBE ONLY  
**Promotion:** NOT PROMOTED

### Summary

#16A: Minimal separation audit. Carrier-level nontriviality identified as candidate.

#16B: Moved-family indicator bridge compiled. Footprint: `[propext, Quot.sound]`.

#16C: Constructive moved-coordinate extraction compiled. Classical.choice eliminated.

#16D: End-to-end direct generic conditional theorem compiled. No permanent consumer.

#16E: Shared resolverSeparationWitness carrier witness instantiated generic theorem for n=4/6/8.

### Archived Probes

- [backlog_16/HEADER.md](backlog_16/HEADER.md)
- [backlog_16/constructive_moved_coordinate_probe.lean](backlog_16/constructive_moved_coordinate_probe.lean)
- [backlog_16/projectedAction_moved_probe.lean](backlog_16/projectedAction_moved_probe.lean)
- [backlog_16/end_to_end_projected_nonidentity_probe.lean](backlog_16/end_to_end_projected_nonidentity_probe.lean)
- [backlog_16/shared_carrier_witness_n4_n6_n8_probe.lean](backlog_16/shared_carrier_witness_n4_n6_n8_probe.lean)

### Trust Footprint

All preferred theorems: `[propext, Quot.sound]`

Classical.choice: ABSENT  
sorryAx: ABSENT

## Legacy fdht/ probes relocated by E4

Authority: RESEARCH PROBE ONLY  
Promotion: NOT PROMOTED

| Name | Original Path | Archived Path | SHA256 | Status | Exit | First Error |
|------|---------------|---------------|--------|--------|------|-------------|
| Probe | fdht/Probe.lean | research/probes/legacy/Probe.lean | d38c7d9a851d37300cbe2df0b195c5a0b804f7488c3f0abe56aded1b9db0c224 | PASS | 0 |  |
| Probe2 | fdht/Probe2.lean | research/probes/legacy/Probe2.lean | eb578b23811f75998853845c4696be05dfac09d6a3a747ed128841d3141898fe | PASS | 0 |  |
| Probe3 | fdht/Probe3.lean | research/probes/legacy/Probe3.lean | 32d167222aaaec3733d0910f59c5be2332a3cf482ceabe1418b902737359d2f1 | PASS | 0 |  |
| Probe4 | fdht/Probe4.lean | research/probes/legacy/Probe4.lean | dd29e40f5c895741246705a5c7a170db7dbda6da352956df3e8dfff78e21365a | FAILED | 1 |  |
| Probe5 | fdht/Probe5.lean | research/probes/legacy/Probe5.lean | 9fcd5338cb6aaf0235516419af9e23c74a5dc89e4c9db3977ef0b697b62e7881 | PASS | 0 |  |
| Probe6 | fdht/Probe6.lean | research/probes/legacy/Probe6.lean | 3b1e76bff98a79378e5b00b31cabc76e13eae0231b949a3ce9cd930f868651d3 | PASS | 0 |  |
| Probe7 | fdht/Probe7.lean | research/probes/legacy/Probe7.lean | b0d4e6293cf4fde635934ea588e43e48b5c779960adb60f4c41c2ffc65c7fcee | PASS | 0 |  |
| Probe8 | fdht/Probe8.lean | research/probes/legacy/Probe8.lean | 43bb24fc8bb4684278a01ff5061abacc058ccbf9923499588c499b008512523f | PASS | 0 |  |
| ProbeEquiv | fdht/ProbeEquiv.lean | research/probes/legacy/ProbeEquiv.lean | 19e9ef6cb154d01bc89f613b9c9fcf991214412c2caf1c75c799e35f10ca03ea | PASS | 0 |  |
| ProbeEquiv2 | fdht/ProbeEquiv2.lean | research/probes/legacy/ProbeEquiv2.lean | c4cdc96f8ee85fd069c2445cea35a7b6868e356a53a043f281fc6ce67f1b1318 | FAILED | 1 | research/probes/legacy/ProbeEquiv2.lean:11:2: error: Tactic  |
| ProbeEquiv3 | fdht/ProbeEquiv3.lean | research/probes/legacy/ProbeEquiv3.lean | 227b18e0266c48c4b54a86c2864da474bcd28188d09ad189086a01ab39161a54 | FAILED | 1 | research/probes/legacy/ProbeEquiv3.lean:19:2: error: Type mi |
| ProbeEquiv4 | fdht/ProbeEquiv4.lean | research/probes/legacy/ProbeEquiv4.lean | 5ccb14f27084b1441bacc4b7f635d027092011a4c04718cd0b8ed5039fb4276c | PASS | 0 |  |
| ProbeEquivFold | fdht/ProbeEquivFold.lean | research/probes/legacy/ProbeEquivFold.lean | 3a4b8fc65cb83a1d72258bf7d5032d72282cbfef6a8f82970f693daa2325f7a1 | PASS | 0 |  |
| ProbeFin | fdht/ProbeFin.lean | research/probes/legacy/ProbeFin.lean | 97a6beeafcf8067c599aaa4043bb74c21158ee98d46aa51939e6afc45653d2e7 | FAILED | 1 | research/probes/legacy/ProbeFin.lean:24:8: error: Ambiguous  |
| ProbeIdentity | fdht/ProbeIdentity.lean | research/probes/legacy/ProbeIdentity.lean | 52412fd32d4e656f4b0bc1114cda00ce6413fea190288ecb6adeb9f4f75bd98d | PASS | 0 |  |
| ProbeIso | fdht/ProbeIso.lean | research/probes/legacy/ProbeIso.lean | 74eb237d5466e496089964fb318a54d844044c80b94c6c16ae58457a56f720f7 | PASS | 0 |  |
| ProbeKernel | fdht/ProbeKernel.lean | research/probes/legacy/ProbeKernel.lean | 83112a2ec2d47b87d86eee06869e2d122a21a96fa1cafa1ea244f89b3ff15370 | PASS | 0 |  |
| ProbeLift | fdht/ProbeLift.lean | research/probes/legacy/ProbeLift.lean | 4c80d69b4c851ac12a0cda9aacbc8782a9f483c314cd6bbbab4cfe5a1ee4b16c | PASS | 0 |  |
| ProbeListNe | fdht/ProbeListNe.lean | research/probes/legacy/ProbeListNe.lean | 70b3038a01e92626fef822824fbde9b82dbf9230af904b5b9aabe9c7118e7330 | FAILED | 1 | research/probes/legacy/ProbeListNe.lean:7:2: error: Tactic ` |
| ProbeListNe2 | fdht/ProbeListNe2.lean | research/probes/legacy/ProbeListNe2.lean | 2188eb29b4fdf01e621e442e353edb4a8cad8c942f935f3b321322f522deb62a | PASS | 0 |  |
| ProbePlug | fdht/ProbePlug.lean | research/probes/legacy/ProbePlug.lean | 6ef579d8fed6c34a45db1b1cae32333a12883406b8124ff1c892e852170f5988 | PASS | 0 |  |
| ProbeRawEq | fdht/ProbeRawEq.lean | research/probes/legacy/ProbeRawEq.lean | de8550f5bf514eee01f0055fcf3f387f385cc05893b12a4edcf8c1b43878b53b | PASS | 0 |  |
| ProbeRel | fdht/ProbeRel.lean | research/probes/legacy/ProbeRel.lean | ab1693bc5d3553a27be3c4b07b380940ac78e4719e9c4020aef5619824fad787 | FAILED | 1 | research/probes/legacy/ProbeRel.lean:10:9: error: Tactic `un |
| ProbeRel2 | fdht/ProbeRel2.lean | research/probes/legacy/ProbeRel2.lean | 1f493308508e51d85a14e1c5c9fbdbcc679ea0c0fe5610af200edfe44375a51f | FAILED | 1 | research/probes/legacy/ProbeRel2.lean:12:2: error: Type mism |
| ProbeRelThm | fdht/ProbeRelThm.lean | research/probes/legacy/ProbeRelThm.lean | f1c1543213e374f86bd711ffe67e6327b4c6ce8454d06bc2ced59b8da88f1ec9 | FAILED | 1 |  |
| ProbeRot | fdht/ProbeRot.lean | research/probes/legacy/ProbeRot.lean | 6eb37f97fb3feb6ec44c7c9e36e150331b96d1b0e77e1225e6f0e10319ec3998 | PASS | 0 |  |
| ProbeSame | fdht/ProbeSame.lean | research/probes/legacy/ProbeSame.lean | c35f11bdbbce6095ff34519fbbffc4701cce930f2bce994b9da593ccbaad4354 | PASS | 0 |  |
| ProbeSetoid | fdht/ProbeSetoid.lean | research/probes/legacy/ProbeSetoid.lean | edd72836f91b8ce53b92e3c44c0bbdebebcb62e1a9f9dc61b45ae1e8b37fb7a2 | PASS | 0 |  |
| ProbeSurj | fdht/ProbeSurj.lean | research/probes/legacy/ProbeSurj.lean | 2dca8672820892b47bce588513e76c3f3ef92de16fbfd38b0867fbed8a33d4cb | PASS | 0 |  |
| ProbeTraj | fdht/ProbeTraj.lean | research/probes/legacy/ProbeTraj.lean | 610896af6f94b6c5d356121208707a33775988d34f85c1895e58fc9704edf88c | PASS | 0 |  |

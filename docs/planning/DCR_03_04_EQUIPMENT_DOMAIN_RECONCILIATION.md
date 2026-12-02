# DCR-03 / DCR-04 — Equipment and domain reconciliation
2026-12-02. Desk/source review pinned to 56720be700b8a0f271acb4ea4039346fe67d3821; continuation of IARC domain/content authorization, DCR-01/02. Labels are organizational only. No runtime changes, new prescriptions, thresholds, enums, profiles, provider admission, freeze or release. No physical or professional verification.

## DCR-03 — B4 / DD05 evidence
Sources: [solver](../architecture/EQUIPMENT_SOLVER.md), [fixture](../../sandbox/dev01/lib/features/catalog/domain/sample_equipment.dart), [CP-B4](CP_B4_EQUIPMENT_AND_MODES.md), [DCR-02](DCR_02_PILOT_PROFILE_EVIDENCE.md). Fixture has discrete synthetic handle/collar/plate masses, one homogeneous lot, pair count, stock count, rating basis enum, revision, arithmetic availability and assembled mass. It does not implement ratings, fit, multi-lot allocation or dynamic suitability; canPrescribe is false. No defect inferred merely from deliberately restricted sandbox scope.
| Evidence item | Required return | Status |
|---|---|---|
| Handle and collars | manufacturer/model, mass, collar count/fit, usable sleeve length/diameter, rated basis and source, condition | unknown |
| Plate lots | mass/count/bore/thickness, lot identity, fit and condition | unknown |
| Fixed DB/KB | model, mass, rating/suitability, condition; static vs dynamic use | unknown |
| Board/support | model, rated capacity/basis, grip geometry, stability and surface | unknown |
| Allocation | exact reviewed shared/simultaneous/sequential profile, symmetric matched multisets, inventory/config revision | unresolved |
| Solver | bounded enumeration, checked arithmetic, smallest feasible increment, proposed ties and bounds independently reviewed | HOLD |
Record manufacturer document/photo references, exact model applicability, measurement method/unit/uncertainty, reviewer role/date and disposition. Do not collect serial numbers or personal photographs in repo. Unknown required fact blocks affected new configuration; marketed kit total not rating. No load trial or purchase. Return verified/incomplete/conflicting facts for qualified review, not clearance.
### Source-derived paper cases (not executed tests)
| Case | Expected arithmetic/contract result |
|---|---|
| Fixture handle1000 collar100 plate500 pair1 stock4 two handles | 2200g each, needs4, arithmetic sufficient only |
| Same stock2 two handles | needs4, insufficient; sequential reuse only if reviewed profile |
| stock unknown | platesEnough null |
| pair0 known handle/collar, plate unknown | 1200g; no plate mass needed |
| pair1 unknown plate | assembled mass null |
| known stock but unknown fit/rating | no prescription; do not equate arithmetic to physical feasibility |
| Contract 5000 to5500 vs6000 | first within existing candidate 10% ceiling only, second exceeds; neither grants approval |
| Static-only KB or unknown board rating | dynamic use or affected board configuration held |
Fixture clear/revision invalidation and gear changes require independent regression evidence; no claim tests run. Resource-bound exhaustion distinct from proven infeasible; exact bounds/tie policy not frozen.

## DCR-04 — B5 / DG02 / TF11 / TF13
Sources: [typed fixture](../../sandbox/dev01/lib/features/workout/domain/training_values.dart), [TF07 candidate](../feasibility/EG02_TF07_EXACT_DOMAIN_CONTRACT.md), [TF11](../feasibility/EG02_TF11_EXECUTION_PROFILE_REVIEW.md), [TF13](../feasibility/EG02_TF13_METRIC_ORACLE_RECONCILIATION.md), [DCR-01](DCR_01_SEED_CANDIDATE_LINKAGE.md). Seven fixture modes, eight field keys, structural complete means required mode fields nonnull; null unknown, zero factual, integer representation ceiling not training limit. SampleActual RIR sharedExternal only and nonnegative integer through representation ceiling. This is deliberately structural, not candidate DG02 eligibility. Do not silently clamp or discard supported facts.
| Gap | Existing contract disposition / reviewer question |
|---|---|
| Sided BW/timed | dead bug, side plank; per-side performance distinct from load channels; no invented registry |
| Carry | shared vs paired load, time vs distance, static vs walking exact profile |
| Contacts/rehearsal | approach jump airborne vs snap-down nonairborne; distinct purposes and coverage |
| RIR | provisional known0..10/above_range/unknown/N/A; exact legacy >10 preservation, applicable channel and denominator review |
| Context | actual vs prescribed, exact profile/version/taxonomy, support/grip/ROM/tempo, purpose and gear |
| Epoch/calendar | original local day, effective revision, distinct logical exposure, no correction/reissue reuse, no Friday-light equivalence |
| PR and taxonomy | no sum-based asymmetric winner; exact historical closure and unknown coverage |
### Targeted manual oracle handoff (existing TF13; not independent or executable evidence)
MET12 known2,4 + above/unknown/N/A => median3, applicable4, exact2/4; all nonexact => undefined median. N/A requires reviewed profile.
MET14 two primary descendants same set => ancestor direct1; unknown taxonomy not zero.
MET17 (5,6) vs (6,5) => no sum-based winner; delete winner recompute.
MET26 planned6 actual13 flagged, rehearsal4, sport unknown => separate counts, no automatic clearance or progression.
MET03 (5000+6000)*8=88000 gram-reps; unknown side undefined; MET04 5000*8+6000*6=76000; MET07 L20s/R25s distinct; MET08 time and distance/static and walking not pooled. MET13 existing retrospective2/4=50%, pending1 disclosed; local close pending. Correction/deletion recompute, original local-day policy and effective revision, coverage and unknown semantics retained. No new policy or metric definitions.
### Next reviewer handoff
Equipment owner: supply redacted exact model/spec facts and measurement provenance; qualified reviewer checks applicability/condition/physical suitability. Domain reviewer: exact pilot profile/channel/purpose and DG02 dispositions; independent QA derives expected outputs and negative/boundary/correction cases before tests. Content/rights roles remain separate. DCR-05 may prepare reviewer worksheets for existing six pilots only; expansion/release counts not authorized by this note.
## Status
DCR-03/04 desk reconciliation delivered, B4/B5 unresolved; DD05/TF07/TF11/TF13/R17 open. 0 release-reviewed of six pilots, >=60 distinct reviewed variants including every enabled seed/regression unchanged; FE025–028 not passed. Independent human alpha evidence and explicit bounded residual risk acceptance pending. All provider/native/production gates HOLD; no H0–H2 repeat, dependency, code, asset, build, trial, spend or CI execution. Manual arithmetic/source comparison only; independent QA and physical/professional evidence not supplied.

# TF06/TF08 nested types, enums and bounds v0.6 candidate
2026-12-01; input dfa8abe7656bdf2b78f1480103bc9566a912783b. EA-CONTRACT documentation only. TF07 provisional direction and TF12 approved scope retained. Proposed representation caps NOT validated safety thresholds, performance guarantees or technical freeze. No executable schema, vectors, parser or dependency admission. Unknown/unreviewed registry membership blocks affected eligibility; unsupported wire rejects before activation. Do not truncate/clamp valid observations; if candidate representation insufficient, return to owner for bounded revision.
## Scalar and resource bounds
| Type / resource | Candidate bound and interpretation |
|---|---|
| ID | canonical lowercase UUID, 36 ASCII characters, no normalization; stable logical ID, not device ID |
| V | exact versioned enum or reviewed content/version identifier, <=128 UTF-8 bytes, ASCII code, case-sensitive; existing identifiers not renamed |
| X | strict UTF-8 scalar, display_name<=128 bytes, localized names<=256, note/text/source<=4096, general decoded string<=16384; no executable markup; no credential |
| Digest | SHA256 64 lowercase hex where algorithm specified, exact provenance pending |
| I/R | integer lexical decimal, no fraction/exponent/-0; wire absolute<=9007199254740991; R>=0; checked integer arithmetic, no wrap |
| count/mass/duration/distance | 0..2147483647 candidate structural cap, positive allocation/target/measurement where applicable, known actual zero allowed; not clinical cap |
| RIR/RPE | RIR known0..10 candidate, above_range/unknown/N/A null, no clamping; sport RPE0..10, separate |
| D/T | valid Gregorian YYYY-MM-DD years0001..9999; UTC epoch ms -62135596800000..253402300799999; observed vs commit time separate, no fabricated midnight |
| zone/offset | reviewed IANA/historical identifier<=128 bytes, offset minutes -840..840 candidate; unknown nullable; mismatch/uncertain chronology holds time-dependent escalation, historical day preserved |
| envelope/passphrase | unchanged 256MiB total, N<=268435376, passphrase1..1024 UTF-8 bytes, no normalization; smaller measured device cap required |
| depth/members | depth32 root=1; max128 object members, decoded key<=128 bytes; count before allocation |
| total records | 1,000,000 across35 required arrays; existing candidate; no silent truncation |
| nested arrays | max4096 ordinary refs/changes/exposures; max128 actual refs per exposure, max3 distinct channels, max512 taxonomy nodes/roles, max128 priority groups; reviewed roster and workload fit pending |
| lexical work | max32,000,000 tokens candidate, count keys/delimiters/values; bounded cancellation checkpoints; total decoded key/value UTF8 <= plaintext N, no unbounded copy; independent fuzz/resource proof |
No claim caps fit 100k actual-bearing or intents workload; measured KDF+AEAD+plaintext+parser+encrypted-stage peak both platforms required. No weaker crypto to fit resource limits.
## Common types
All objects closed, required keys incl nullable, no extras. O(T)={state:known/unknown/not_applicable,value:T?}; known iff nonnull, N/A reviewed applicability. RIR adds above_range. Range={min:I,max:I}, min<=max; positive prescribed bounds. ProfileRef={variant_key,content_version,execution_profile_key,profile_version,taxonomy_version,comparison_key} exact reviewed V. TrackEpoch={progression_track_id:ID,target_epoch_id:ID,profile_ref:ProfileRef,program_revision_id:ID}. ScopedRef={kind:V,id:ID,version:V,role:basis/consumed/context}; exact kind/owner/version; catalog/policy version refs use separate code identity, no fake UUID; physical/logical reference kind registry pending. BudgetRef={id:ID,profile_id:ID,week_start:D,expected_rev:R}. PositiveDose={budget_ref:BudgetRef,progression_track_id:ID,positive_sets:I,positive_contacts:I}. ConsumedExposure={session_id:ID,track_epoch_ref:TrackEpoch,actuals:[{set_id:ID,actual_revision_id:ID,revision:R}]}; distinct logical sessions/sets, no reuse after correction. TargetRef={occurrence_id:ID,planned_exercise_id:ID,planned_set_id:ID?,track_epoch_ref:TrackEpoch}. Target={kind:reps/duration_s/distance_mm/contacts,range:Range}; mode applicability per reviewed profile. 
## 15 portable nested locations
Every outer J object includes v=1 candidate nested revision. Exact closed keys below; type membership, per-profile applicability and duplicate representation reconciliation remain reviewer-dependent.
| Location | Candidate closed shape |
|---|---|
| equipment_item.fit_spec | v,fit_kind:V,compatibility_code:V?,bore_mm:O(I),sleeve_mm:O(I),thickness_mm:O(I),verified_state:V; whole null only reviewed N/A |
| load_configuration.context_spec | v,mode:Mode,profile_ref:ProfileRef,channels:[{channel:Channel,allocation_refs:[{item_id:ID,sleeve:V,count:I}]}],assembly_code:V; same authoritative allocation rows; no duplicate mass authority |
| variant_snapshot.public_metadata | v,family_key:V,profile_ref:ProfileRef,pattern_key:V,historical_names:{id:X,en:X},taxonomy_nodes:[{key:V,parent_key:V?}],role_refs:[{muscle_key:V,parent_key:V,role:Role}]; exact profile and historical closure, no cycle or conflicting role row |
| program_revision.priority_spec | v,taxonomy_version:V,ordered_group_keys:V[],required_priority_tracks:ID[]; distinct reviewed groups/roster; no override |
| planned_exercise.comparison_context | v,profile_ref:ProfileRef,mode:Mode,grip:O(V),stance:O(V),support:O(V),purpose:Purpose,phase:Phase,light:B,load_channels:[{channel:Channel,mass_g:O(I),configuration_id:ID?}],target_sets:I,target_reps:Range?,rest_s:I,tempo:O(V),rom:O(V); no invented tolerance |
| planned_set.target_spec | v,mode:Mode,channels:[{channel:Channel,mass_g:O(I),target:Target}],purpose:Purpose,min_rir:I?,rest_s:I; required channels/profile-specific; outer rest/min_rir must agree pending one-authority decision |
| workout_exercise.context_snapshot | v,comparison_context:ComparisonContext,origin:planned/ad_hoc,catalog_version:V,policy_version:V,track_epoch_ref:TrackEpoch |
| set_intent.target_snapshot | v,target_spec:TargetSpec,planned_ref:TargetRef?,program_revision_ref:ID?,comparison_context:ComparisonContext,policy_version:V,track_epoch_ref:TrackEpoch; reviewed ad hoc nullable only |
| set_actual_revision.context_actual | v,comparison_context:ComparisonContext,deviations:[{field:V,state:V,value_code:V?}],technique_state:V,observed_provenance:V; actual observations not copied from planned; exact per-field observed tempo/ROM and deviation kinds pending |
| workout_draft.draft_spec | v,mode:Mode,channels:[{channel:Channel,mass_g:O(I),reps:O(I),duration_s:O(I),distance_mm:O(I),contacts:O(I),rir:RIRObservation}],input_state:incomplete/ready_for_review,context_actual:ActualContext?; no local command identity, restore review-only |
| measurement.context_spec | v,kind:body_mass/jump_height,method_code:V,method_version:V; jump adds jump_type:V,setup:O(V),surface:O(V),effort:O(V); body_mass g/manual/no event, jump mm/manual_observed/same owner optional event; no forced test |
| training_decision.delta_spec | v,expected_program_revision_id:ID,affected_budgets:BudgetRef[],changes:Change[],dependencies:ScopedRef[]; exact accepted action |
| training_decision.reason_spec | v,reasons:Reason[]; code-specific parameters, ordered, no copied notes |
| decision_effect.effect_spec | v,prior_program_revision_id:ID,new_program_revision_id:ID,changes:Change[],consumed_exposures:ConsumedExposure[],positive_doses:PositiveDose[],applied_at_ms:T; exact matching event/revision/ledger |
| preference.value_spec | v,kind:key-specific V,value:typed union; language id/en candidate (Indonesian mandatory, no assumed English enablement), display_units kg/lb if supported, theme system/light/dark; foreground cues local only off default; no auth/permissions |
Change closed variants (TF07 v0.4 and v0.5): rep {kind,target_ref,old_reps,new_reps}; load {kind,target_ref,channel,old_mass_g,new_mass_g}; roster {kind,target_ref,old_set_ids,new_set_ids}; reschedule {kind,occurrence_id,from_row,to_day,expected_program_revision}; phase {kind,old_phase,new_phase,reviewed_priority_tracks}; deload {kind,affected_occurrence_ids,baseline_revision,baseline_sets,retained_sets,review_after_sessions}; variation {kind,target_ref,old_profile_ref,new_profile_ref,old_epoch_id,new_epoch_id}; goal {kind,profile_id,old_goal,new_goal}; cycle {kind,program_id,old_cycle_no,new_cycle_no,old_start_day,new_start_day}; priority {kind,old_priority_spec,new_priority_spec}; rest {kind,target_ref,old_rest_s,new_rest_s}. Candidate additional existing-scope variants for exact UC coverage: mode_target {kind,target_ref,old_target:Target,new_target:Target}; purpose_context {kind,target_ref,old_context:ComparisonContext,new_context:ComparisonContext}; occurrence_disposition {kind,occurrence_id,old_row:ID?,new_row:ID?,old_state:V?,new_state:V}. Need exact typed old/new version refs, intensity/approach and approved schedule add/cancel semantics, complete UC reconciliation; do not claim union complete or use generic patch. L1 rep-only; significant changes L2 and safety revalidation.
Reason={code:V,priority:P0..P5/STRUCTURAL,scope_kind:V,scope_id:ID?,source_ref:V,related_refs:ScopedRef[],params:closed code-specific object}. DG08 proposed FRESHNESS_UNKNOWN {}, EVIDENCE_STALE {age_days:I?,max_age_days:I?}, EVIDENCE_CONSUMED {}, REVIEW_BUDGET_UNKNOWN {week_start:D}, MIXED_AXIS_REVIEW {week_start:D,prior_axis:Axis,requested_axis:Axis}, INTERRUPTION_REASSESS {day_gap:I?}, DELOAD_ALLOCATION_UNAVAILABLE {baseline_sets:I?,min_retained:I?,max_retained:I?}, RIR_NONEXACT {state:RIRState}. Existing reason codes retained; full exact code/scope/source/param registry unresolved. No arbitrary text. Sort by safety priority then code ASCII and typed scope.
## Enum candidates
| Registry | Candidate tokens / semantic interpretation |
|---|---|
| observation/RIR | known,unknown,not_applicable; RIR adds above_range |
| Mode | bilateral_external,unilateral_external,shared_external,bodyweight,timed,carry_time,carry_distance,plyometric,conditioning_reps,conditioning_time |
| Channel | left,right,shared; bilateral left/right mass + shared reps, unilateral independent sides, shared total; others per reviewed profile |
| Purpose | resistance_work,warmup,cooldown,conditioning,mobility,technique,landing_rehearsal,extra_plyometric,sport_skill,recovery |
| Phase/template | adaptation,foundation,hypertrophy,athletic_review; A/B/C ceilings independent |
| Role | primary,secondary,stabilizer,involved_only,unknown; no activation percentages |
| workout | planned,active,paused,completed,ended_partial,missed,canceled |
| set intent/completion | pending,draft,partial,confirmed,skipped,terminal_unconfirmed; complete,partial,incomplete; partial skip retains facts, exact terminal transition pending |
| occurrence | effective_scheduled,superseded_revision,replaced_schedule,canceled; revision/reschedule predecessor; derived outcome separate pending/missed/complete/partial |
| program/equipment revision | candidate,effective,superseded; exact transition review |
| restriction | active,reassessment_pending,resolved,unknown; no calendar clearance |
| region fatigue | normal,caution,restricted,urgent,unknown; reviewed regions shoulder,knee,ankle,calf,hip |
| sport event/start | scheduled,in_progress,completed,missed,canceled; known/unknown start |
| contact provenance | observed,estimated; unknown count null provenance |
| timer | idle,running,paused,completed,uncertain; deadline/anchor/remaining implications |
| measurement | body_mass/jump_height; g/mm; manual/manual_observed; qualified method/type/setup/surface/effort registry |
| budget/review/axis | known,unknown,reassessment_required; open/closed; none/load/sets derived, unknown holds |
| decision/authority/actor | generated,pending,deferred,accepted,declined,expired,superseded,applied; L0/L1/L2/L3; internal/user (not fake acceptance); exact event transitions |
| dependency role | basis,consumed,context; kind/version registry pending |
| catalog historical review | draft,reviewed,quarantined,retired candidate; multi-role review lifecycle independent |
| preference | language,display_units,theme candidate portable subset; timer_sound,timer_haptic local only |
Exact enum spelling/case and dynamic membership subject to reviewer/owner QA. Goal/experience, readiness kind/scope/value, profile observation, equipment kind/rating/fit/sleeve, form/flag/correction/skip, sport role/importance, profile/taxonomy/method/version keys, all reason codes, local control/command/result/projection/migration remain incomplete. All V declarations classified in audit; classification does not equal closed membership. No arbitrary fallback or claimed closure.
## Canonicalization and acceptance
Writer unsigned UTF-8 key order, PK tuple exact comparator, no whitespace, control characters lowercase four-digit unicode escape, quote/backslash escaped, other scalar UTF-8; reader bounded supported order/whitespace, exact grammar/raw integer tokens, duplicate decoded names before map insertion. Full tag authenticated before private parser; no plaintext disk; exact schema, ownership/revision/lineage/budget/consumption then protected stage and fresh activation. No imported approval replay, no derived cache, six historical local_day fields retained. CV009 independent full bytes and parser fuzz/resource evidence still blocked. Candidate bounds require independent QA, domain/security reviewer and owner technical review. No technical freeze.

[Residual registry and UC review v0.7 candidate](EG02_RESIDUAL_REGISTRY_AND_UC_REVIEW.md) adds 34 candidate reason rows and51 use-case mappings; exact dynamic membership, goal-only effect and channel union still unresolved. No freeze.

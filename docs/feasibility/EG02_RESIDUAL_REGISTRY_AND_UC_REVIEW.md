# Residual reason, enum and use-case reconciliation v0.7 candidate
2026-12-01; input 487cb7acf1774bae4d7fd7c6c32e740abbfda6a9. EA-CONTRACT only. Retains TF07 DG01–08 provisional direction and TF12 approved scope. All exact candidate spellings, parameter shape, scope and priority are engineering proposals, not approved policy, safety validation or frozen wire. No new user features, package, schema/code or tests.
## Reason registry: 26 existing + 8 provisional DG additions
Reason closed object per v0.6. Proposed reason namespace uses existing uppercase codes unchanged (exception to lower-snake generic enum convention); reason code version tied to policy/algorithm registry, not localized UI labels. Table priority is candidate default; multiple applicable reasons intersect, P0–P4 restrictive rules override P5; structural invalid facts not authority; urgent guidance available even invalid save. Scope 'affected' resolves typed region/pattern/variant/equipment/track, 'global' scope_id null, week points to stable review_context ID (not fake UUID or date), session/set/track/decision IDs typed; exact scope registry and ownership constraints review required. Parameters all keys required incl explicit null, no user notes. Do not copy private symptom text or key/path. Related refs typed scope, deletion applies. Stable sort priority then ASCII code then canonical scope; exact duplicate dedup; conflicting facts hold. Do not infer extra authority from eligible label.
| Code | Candidate priority | Scope | Closed params | Source | Behavior |
|---|---|---|---|---|---|
| URGENT_REPORTED | P0 | global | {} | TIG P0/TD030 | Immediate stop/urgent guidance, no symptom details copied |
| RESTRICTION_ACTIVE | P1 | affected | {} | TIG P1/TD030 | Hold relevant work |
| SAFETY_UNKNOWN | P1 | affected/global | {} | TIG P1/TD030 | Unknown not clear |
| SYSTEMIC_ILLNESS | P1 | global | {} | TIG P1/TD030 | Defer heavy work |
| EQUIPMENT_UNVERIFIED | P2 | affected | {} | TD018 | No verified gear |
| CONTENT_UNREVIEWED | P2 | affected | {} | TD005/KB010 | No current prescription |
| RECOVERY_RESTRICTED | P3 | affected/global | {} | TIG P3 | Restrict heavy/explosive work |
| RECOVERY_CAUTION | P3 | affected/global | {} | TIG P3 | Hold escalation |
| SPORT_WINDOW | P4 | affected | {window:SportWindow} | TD022 | Most restrictive applicable window |
| TIME_BUDGET | P4 | session | {required_s:I?,available_s:I?} | TD016 | No rushed required rest |
| D_INSUFFICIENT | P5 | track | {category:DCategory} | TD012 | Count not safety probability |
| CONTEXT_MISMATCH | P5 | track | {} | TD001/TD012 | No comparability |
| RIR_INSUFFICIENT | P5 | track | {minimum:I,observed_min:I?} | TD012/013 | Numeric only if exact known |
| SIDE_INCOMPLETE | P5 | track/set | {} | TD007/012 | No missing side inference |
| CEILING_NOT_MET | P5 | track | {} | TD013 | Not eligible load |
| LOAD_UNATTAINABLE | P2 | track | {} | TD018 | No feasible verified increment; unknown separate |
| LOAD_CAP | P4 | track | {old_mass_g:I,new_mass_g:I,channel:Channel} | TD013 | Checked per-channel cap |
| DOSE_CAP | P4 | week/track | {week_start:D?,positive_sets:I?} | TD014 | No refund/reset |
| COMBINED_CHANGE | P4 | week/global | {} | TD014 | No mixed batch |
| APPROVAL_REQUIRED | P5 | decision | {} | DC002 | L2 not native auth |
| STALE_CONTEXT | P5 | decision | {} | TD013/029 | Revalidate; may also have higher safety reason |
| NO_SAFE_SUBSTITUTE | P2 | affected | {} | TD019 | Gap not false equivalence |
| PLATEAU_REVIEW | P5 | track | {} | TD015 Should | Optional review, not forced |
| DELOAD_REVIEW | P3 | affected | {} | TD015 Must | Offer governed reassessment |
| MAINTAIN_ELIGIBLE | P5 | track | {} | TD030 | Not clearance; gates still apply |
| REP_INCREMENT_ELIGIBLE | P5 | track | {} | TD012 | Only +1 eligible target |
| FRESHNESS_UNKNOWN | P3 | affected/track | {} | DG01 | Clock/readiness ambiguity hold |
| EVIDENCE_STALE | P5 | track | {age_days:I?,max_age_days:I?} | DG01 | Candidate numerical bounds pending |
| EVIDENCE_CONSUMED | P5 | track | {} | DD02/DG01 | No reuse |
| REVIEW_BUDGET_UNKNOWN | P4 | week | {week_start:D} | DG04 | Missing not zero |
| MIXED_AXIS_REVIEW | P4 | week | {week_start:D,prior_axis:Axis,requested_axis:Axis} | DG03 | Hold cross-request |
| INTERRUPTION_REASSESS | P3 | affected/global | {day_gap:I?} | DG05 | Whole-program candidate |
| DELOAD_ALLOCATION_UNAVAILABLE | P4 | affected | {baseline_sets:I?,min_retained:I?,max_retained:I?} | DG06 | No forced rounding |
| RIR_NONEXACT | P5 | track/set | {state:RIRState} | DG02 | Above/unknown/N/A no numeric gate |
SportWindow candidate w0_24,w24_48,w48_72,w_over_72,unknown_same_next_day,unknown_other,in_progress_or_recent; boundaries as approved conservative policy (no elapsed clearance). DCategory D0/D1/D2/D3 not probability. Axis none/load/sets/unknown (unknown holds). RIRState known/above_range/unknown/not_applicable; RIR_NONEXACT only nonexact applicable observation. Source_ref stable approved rule reference, candidate labels above are reviewer navigation not exact registry IDs. Priority/scope/source/params require independent domain/security/QA signoff. Existing reason names not renamed. No imported unknown reason may grant authority; unsupported wire rejected unless approved historical-only interpretation.
## Residual domain-specific candidate enum groups
Vocabulary proposals for existing semantics only; actual source constraints dominate, no new required personal data. If exact membership cannot represent valid supported facts, revise before freeze; no wildcard or silent default. Candidate goal values hypertrophy,strength,movement_quality,volleyball_performance (multi-priority existing requirements may require exact typed goal representation instead of one scalar; do not collapse goals). Experience beginner/unknown for initial adult beginner scope; actual prior experience factual field not clearance; broader categories require owner review. Optional age/height/limitations from baseline are profile facts only where necessary; do not treat deferred additional body measurements as permission to remove required optional profile capability or automatically track history; exact height/profile distinction and minimization unresolved.
| Registry group | Candidate shape / pending |
|---|---|
| readiness status and region | normal,caution,restricted,urgent,unknown; scope global/region/pattern/variant/equipment, exact kind-specific reference and value registry pending qualified reviewer |
| observation provenance | self_reported,observed,estimated (facts); prescribed/derived/approved must stay different record types, not actual provenance default |
| equipment kind | handle,collar,plate_lot,fixed_dumbbell,kettlebell,board,support; review existing gear categories for exact full list |
| equipment rating basis/state | total_mass/added_load; verified/unknown; condition/suitability static/dynamic exact evidence registry required; do not infer capacity from marketing |
| allocation channel/sleeve | left/right/shared channel; left/right/none sleeve candidate; exact implement/applicability verified by solver |
| sport importance/role | normal/important/unknown candidate importance; role codes need authoritative review, not guessed positions; no new sport types |
| measurement | body_mass manual g; jump_height manual_observed mm; methods/types/surface/setup/effort exact qualified registry, no forced maximum |
| form/flag/correction/skip | reviewed categorical form and reason codes, optional skip reason only; flagged fact vs structural reject, no generic free text reason authority; exact membership pending |
| identity registries | variant/profile/taxonomy/catalog/policy versions and aliases exact signed reviewed manifest; 79 candidate variants, no fabricated profile IDs |
| preference/local control | portable display-only allowlist; lock/step-up/timer cues/local draft/receipt/control not portable; exact native control/command/result registry TF04/05/10 pending |
34 reason candidate entries explicit; dynamic enum groups remain incomplete. All 106 V field assignments from v0.6 retained. Not claimed exact enum closure.
## All 51 UC contracts reviewed against candidate Change and record authority
| UC | Existing use case | Candidate mapping / residual |
|---|---|---|
| UC01 | Bootstrap | local control/bootstrap milestone only; no wire or Change; missing key/marker recovery. |
| UC02 | Unlock/Reauthorize | local native capability only, not portable; scoped proof. |
| UC03 | Lock/Conceal | local conceal/revoke, no private durable token. |
| UC04 | CompleteOnboarding | initial profile/inventory/plan transaction; no auto-generated L2 acceptance; baseline admission explicit. |
| UC05 | SaveProfileObservation | typed factual observation, kind/unit/state; no generic policy edit. |
| UC06 | RecordReadinessRestriction | readiness/restriction facts; urgent help before save; reason scope typed. |
| UC07 | SaveEquipmentRevision | equipment revision and fit/rating registry; no implied verification. |
| UC08 | LoadHomeSnapshot | read only; no persisted Change. |
| UC09 | LoadTodayEligibility | pure decision result, no Change applied. |
| UC10 | LoadPendingDecisionSummary | read only current proposal. |
| UC11 | ProposeGoalChange | goal Change old/new exact; update profile and affected plan in one applied effect. |
| UC12 | SolveEquipment | pure solver, finite bounds and unknown vs infeasible. |
| UC13 | LoadProgram | read only approved/candidate plan. |
| UC14 | ProposePlanChange | reschedule/variation/phase/deload/cycle/rep/load/roster/rest/priority; mode_target and occurrence_disposition extensions require exact old/new identities; intensity/approach must use explicit typed reviewed context. |
| UC15 | ReviewCycle | read only review options, no phase mutation. |
| UC16 | SearchCatalog | read only catalog exact version and bounded filters. |
| UC17 | LoadExerciseGuide | read only guide, historical vs trusted current eligibility. |
| UC18 | StartWorkout | session and frozen target rows, no implicit plan Change. |
| UC19 | LoadActiveWorkout | read only authorized current session/draft/timer. |
| UC20 | SaveSetDraft | draft typed inputs, local seq and confirmation namespace, no evidence. |
| UC21 | ConfirmSetActual | actual typed revision and components, timer and receipt atomic; not plan Change. |
| UC22 | SkipOrReduce | O1 immediate stop/reduce/skip, partial facts preserved; persistent plan edit UC14/30 only. |
| UC23 | RequestExtraOrSubstitute | exact roster/variation/target proposal, no direct addition; ad hoc track cannot mint eligibility. |
| UC24 | PauseResumeWorkout | session lifecycle, fresh context, no target rewrite. |
| UC25 | FinishWorkout | terminal status, required roster disposition, no fabricated sets. |
| UC26 | ChangeTimer | timer fact state only; foreground local cues, no background permission or Change. |
| UC27 | EvaluateDecision | pure decision, no authoritative effect. |
| UC28 | RespondToProposal | immutable proposal events; modify creates new ID/delta, exact accepted action unchanged. |
| UC29 | RecordEligibleL1 | rep-only Change, consumed exposure logical session+track, atomic internal L1. |
| UC30 | ApplyAcceptedDecision | exact accepted Change batch, affected budgets/axis, all or none, revalidate. |
| UC31 | SaveSportSchedule | sport event facts separate from persistent training calendar change; new match invalidates. |
| UC32 | SaveSportActual | effective sport fact revision, typed duration/RPE/contacts provenance. |
| UC33 | LoadProgress | read only metric, explicit eligibility/denominator, no policy authority. |
| UC34 | SaveOptionalMeasurement | only approved body mass/jump measurement; no additional body measurements, qualified method registry. |
| UC35 | LoadHistoryDetail | read only factual revisions, deleted not found. |
| UC36 | CorrectActual | new corrected factual revision, immutable target and no evidence minting. |
| UC37 | LoadBackupStatus | local verified receipt status only. |
| UC38 | SelectExportDestination | local scoped destination handle; never wire. |
| UC39 | ExportBackup | logical backup export, no persisted Change; readback exact. |
| UC40 | SelectAndStageImport | local immutable encrypted stage, no private parse before auth. |
| UC41 | VerifyRestorePreview | AEAD before parser, private preview, separate auth. |
| UC42 | ActivateRestore | exclusive generation activation; new namespace, historical effects only. |
| UC43 | SetAppLock | local protected lock/timeout, never portable auth state. |
| UC44 | RotateKeys | local key hierarchy/barrier; no key bytes wire. |
| UC45 | PreviewDeletion | read-only dependency deletion preview. |
| UC46 | CommitDeletion | deletion barrier/purge; missing budget/safety unknown, no audit personal tombstone. |
| UC47 | ResetLocalData | reset intent and retirement; no bypass or fake onboarding. |
| UC48 | UpdatePreferences | allowlisted display and foreground cue settings; local cues not portable, no safety mutation. |
| UC49 | ManageReminders | core in-app backup reminder and optional foreground cues only; background reminders deferred, no scheduler route. |
| UC50 | LoadHelpAndCredits | read only offline help/rights, no private state before auth. |
| UC51 | ExportOptionalCsv | CSV deferred, no V1 export/import route; future acceptance retained. |
## Candidate change-union and ownership gaps
UC11 goal effect updates profile and affected plan, so current required program_revision fields in every delta/effect may not model legitimate goal-only decision; reviewer choose typed profile-only or combined exact effect with nullable program refs only for reviewed non-plan kinds, no fake revisions. UC14/23 existing mode_target/purpose_context/occurrence_disposition skeletons require exact before/after approved plan, affected stable occurrence and full set roster, typed old/new target ranges, reviewed intensity/approach context; no arbitrary patch. Candidate mode_target handles reps/time/distance/contact target change only in applicable reviewed mode and L2 except bounded L1 rep; purpose_context not allowed to mask load/set escalation; occurrence add/cancel only if already approved plan editor/scheduling behavior, no terminal missed rewrite. Exact phase/deload and track identities still open. For nested target channel entries, bilateral external left/right mass and shared reps cannot require nonnull Target on mass-only channels; propose target nullable per reviewed channel or separate target/mass channel lists, never fabricated reps. Carry requires mass plus time OR distance per exact profile; bodyweight no invented mass. Keep all 17 Must and optional approved slices. Candidate only; qualified review and independent QA still needed. No new counts, no technical freeze.

2026-12-01: v0.8 residual review proposes closed profile-only/plan-only/combined effect kinds and separate load/performance target lists; exact schema/wire/goal/channel and QA remain candidate. No change in actual table/collection counts. [Review](EG02_EFFECT_AND_TARGET_CHANNEL_REVIEW.md)

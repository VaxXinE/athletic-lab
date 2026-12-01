# Integrated contract consistency audit
2026-12-01; input dfa8abe7656bdf2b78f1480103bc9566a912783b. Compared integrated v0.5 with DATA_DICTIONARY, PAYLOAD_RECORD_MAP, PORTABLE_BACKUP_PROTOCOL_V1, DOMAIN_MODEL, TRAINING_ENGINE, APPROVAL_AND_SPORT, scope/authorization/freeze and source matrices. Documentation only; no runtime findings.
| Finding | Conflict | Disposition |
|---|---|---|
| CA01 | broad local_ filter removed six local_day fields | corrected: profile_observation, readiness, planned_session, set_actual_revision, sport_actual, measurement; historical date portable, not device secret |
| CA02 | local command and historical date prefix collision | corrected explicit exclusion only: set_intent.local_draft_highwater R; set_intent.local_confirm_intent_id ID?; workout_draft.local_seq R; workout_draft.local_confirm_intent_id ID?; workout_draft.local_review_only B; 35 names/40 physical, preference key subset separate |
| CA03 | old IX24 variant/content vs profile/taxonomy identity | candidate exact profile snapshot tuple and roles; TF11 reviewer pending |
| CA04 | older engine revision order vs performance chronology | observed time/day governs performance; rev current fact; ambiguity holds |
| CA05 | C10/IX08 per program/open vs profile/week | stable budget + mixed-axis provisional; deletion anchor/cross-week/baseline unresolved |
| CA06 | sole recoverable copy/LT052 rollback vs deletion floor | only barrier-eligible old generation, else recovery; no resurrection |
| CA07 | RIR upper bound vs above_range | candidate known0..10 / nonexact null and MET12 coverage; reviewer pending |
| CA08 | measurement M01 vs M06 jump | shared typed owner/event/method candidate; deletion pending |
| CA09 | duplicate nested/outer rest,min_rir, role refs/context | equality and one authoritative placement required, no silent repair |
| CA10 | old set/schedule status vs terminal partial/occurrence | partial retained, pending not missed, exact close/draft semantics pending |
| CA11 | historical pending wording vs actual approvals | TF12 approved scope, DG01–08 provisional; EA-READ/CONTRACT only |
| CA12 | nested skeleton vs all approved operations | v0.6 candidates, dynamic enum/UC change completeness still blocked |
| CA13 | optional metric labels vs selected TF12 scope | MET17/18/29 included limited, four deferred slices unchanged |
| CA14 | 100k intents vs actual-bearing | both distinct workload candidates, no measurement |
| CA15 | format cap vs device memory | smaller measured limit, AEAD full auth before private parser |
| CA16 | generic JSON decode vs strict tokens | strict token/event design preferred candidate; no package admitted |
CA01/02 documentation correction applied. CA03–16 unresolved or candidate reconciliation only. Not new security vulnerabilities or risk counts. Approved Master PRD/DC/ARD and TF12 scope precede candidates; DG01–08 provisional direction, no numerical validation; conflicts block affected technical freeze.
## V field assignment (106 declarations)
| Table.field | Marker | Registry / pending exact membership |
|---|---|---|
| store_meta.policy_version | policy_version V | versioned reviewed identity/scope; exact membership pending |
| store_meta.catalog_version | catalog_version V | versioned reviewed identity/scope; exact membership pending |
| store_meta.onboarding_milestone | onboarding_milestone V | local-only registry pending |
| profile.goal_code | goal_code V | domain-specific vocabulary pending reviewed closed registry |
| profile.experience_code | experience_code V | domain-specific vocabulary pending reviewed closed registry |
| profile_observation.kind | kind V | domain-specific vocabulary pending reviewed closed registry |
| profile_observation.state | state V | domain-specific vocabulary pending reviewed closed registry |
| profile_observation.unit | unit V? | domain-specific vocabulary pending reviewed closed registry |
| profile_observation.provenance | provenance V | domain-specific vocabulary pending reviewed closed registry |
| readiness.status | status V | domain-specific vocabulary pending reviewed closed registry |
| readiness_item.scope_key | scope_key V | versioned reviewed identity/scope; exact membership pending |
| readiness_item.kind | kind V | domain-specific vocabulary pending reviewed closed registry |
| readiness_item.state | state V | domain-specific vocabulary pending reviewed closed registry |
| readiness_item.value_code | value_code V? | domain-specific vocabulary pending reviewed closed registry |
| readiness_item.provenance | provenance V | domain-specific vocabulary pending reviewed closed registry |
| restriction.scope_key | scope_key V | versioned reviewed identity/scope; exact membership pending |
| restriction.status | status V | restriction state/source registry |
| restriction.source | source V | restriction state/source registry |
| restriction_event.from_state | from_state V? | restriction state/source registry |
| restriction_event.to_state | to_state V | restriction state/source registry |
| equipment_revision.status | status V | equipment_revision lifecycle registry |
| equipment_item.kind | kind V | domain-specific vocabulary pending reviewed closed registry |
| equipment_item.rating_basis | rating_basis V? | domain-specific vocabulary pending reviewed closed registry |
| equipment_item.rating_state | rating_state V | domain-specific vocabulary pending reviewed closed registry |
| equipment_item.condition_code | condition_code V | domain-specific vocabulary pending reviewed closed registry |
| equipment_item.suitability | suitability V | domain-specific vocabulary pending reviewed closed registry |
| load_configuration.mode | mode V | mode registry |
| load_configuration.verified_state | verified_state V | domain-specific vocabulary pending reviewed closed registry |
| load_allocation.channel | channel V | channel registry |
| load_allocation.sleeve | sleeve V | domain-specific vocabulary pending reviewed closed registry |
| variant_snapshot.variant_key | variant_key V | versioned reviewed identity/scope; exact membership pending |
| variant_snapshot.content_version | content_version V | versioned reviewed identity/scope; exact membership pending |
| variant_snapshot.comparison_key | comparison_key V | versioned reviewed identity/scope; exact membership pending |
| variant_snapshot.mode | mode V | mode registry |
| variant_snapshot.review_state | review_state V | historical review state |
| variant_snapshot.execution_profile_key | execution_profile_key V | versioned reviewed identity/scope; exact membership pending |
| variant_snapshot.profile_version | profile_version V | versioned reviewed identity/scope; exact membership pending |
| variant_snapshot.taxonomy_version | taxonomy_version V | versioned reviewed identity/scope; exact membership pending |
| variant_muscle_role.muscle_key | muscle_key V | versioned reviewed identity/scope; exact membership pending |
| variant_muscle_role.parent_key | parent_key V | versioned reviewed identity/scope; exact membership pending |
| variant_muscle_role.role | role V | role registry |
| program.state | state V | program lifecycle registry |
| program_revision.state | state V | program_revision lifecycle registry |
| program_revision.phase | phase V | phase registry |
| program_revision.template_code | template_code V | template_code registry |
| program_revision.policy_version | policy_version V | versioned reviewed identity/scope; exact membership pending |
| planned_session.slot_key | slot_key V | versioned reviewed identity/scope; exact membership pending |
| planned_session.session_kind | session_kind V | domain-specific vocabulary pending reviewed closed registry |
| planned_session.purpose | purpose V | purpose registry |
| planned_session.disposition | disposition V | planned_session lifecycle registry |
| planned_session.predecessor_kind | predecessor_kind V? | planned_session lifecycle registry |
| planned_exercise.purpose | purpose V | purpose registry |
| planned_set.mode | mode V | mode registry |
| workout_session.status | status V | workout_session lifecycle registry |
| workout_exercise.purpose | purpose V | purpose registry |
| set_intent.mode | mode V | mode registry |
| set_intent.policy_version | policy_version V | versioned reviewed identity/scope; exact membership pending |
| set_intent.status | status V | set_intent lifecycle registry |
| set_intent.skip_reason | skip_reason V? | domain-specific vocabulary pending reviewed closed registry |
| set_actual_revision.mode | mode V | mode registry |
| set_actual_revision.completion | completion V | completion registry |
| set_actual_revision.form_code | form_code V? | domain-specific vocabulary pending reviewed closed registry |
| set_actual_revision.policy_flag | policy_flag V | domain-specific vocabulary pending reviewed closed registry |
| set_actual_revision.correction_reason | correction_reason V? | domain-specific vocabulary pending reviewed closed registry |
| set_actual_component.channel | channel V | channel registry |
| set_actual_component.completion | completion V | completion registry |
| set_actual_component.mass_state | mass_state V | observation state (mode applicability) |
| set_actual_component.reps_state | reps_state V | observation state (mode applicability) |
| set_actual_component.duration_state | duration_state V | observation state (mode applicability) |
| set_actual_component.distance_state | distance_state V | observation state (mode applicability) |
| set_actual_component.contacts_state | contacts_state V | observation state (mode applicability) |
| set_actual_component.rir_state | rir_state V | rir_state registry |
| rest_timer.state | state V | rest_timer lifecycle registry |
| sport_event.role_code | role_code V | domain-specific vocabulary pending reviewed closed registry |
| sport_event.state | state V | sport_event lifecycle registry |
| sport_event.start_state | start_state V | observation state (mode applicability) |
| sport_event.importance | importance V | domain-specific vocabulary pending reviewed closed registry |
| sport_actual.duration_state | duration_state V | observation state (mode applicability) |
| sport_actual.rpe_state | rpe_state V | observation state (mode applicability) |
| sport_actual.contacts_state | contacts_state V | observation state (mode applicability) |
| sport_actual.contacts_provenance | contacts_provenance V? | contacts_provenance registry |
| sport_region_fatigue.region | region V | domain-specific vocabulary pending reviewed closed registry |
| sport_region_fatigue.status | status V | sport_region_fatigue lifecycle registry |
| measurement.kind | kind V | measurement kind/unit/provenance |
| measurement.unit | unit V | measurement kind/unit/provenance |
| measurement.provenance | provenance V | measurement kind/unit/provenance |
| review_context.status | status V | review_context lifecycle registry |
| review_context.budget_state | budget_state V | review_context lifecycle registry |
| training_decision.authority | authority V | training_decision lifecycle registry |
| training_decision.status | status V | training_decision lifecycle registry |
| training_decision.policy_version | policy_version V | versioned reviewed identity/scope; exact membership pending |
| training_decision.algorithm_version | algorithm_version V | versioned reviewed identity/scope; exact membership pending |
| training_decision.catalog_version | catalog_version V | versioned reviewed identity/scope; exact membership pending |
| decision_dependency.dependency_kind | dependency_kind V | domain-specific vocabulary pending reviewed closed registry |
| decision_dependency.dependency_version | dependency_version V | versioned reviewed identity/scope; exact membership pending |
| decision_dependency.dependency_role | dependency_role V | dependency role |
| decision_event.event_kind | event_kind V | domain-specific vocabulary pending reviewed closed registry |
| decision_event.actor | actor V | domain-specific vocabulary pending reviewed closed registry |
| operation_receipt.command_kind | command_kind V | local-only registry pending |
| operation_receipt.result_kind | result_kind V | local-only registry pending |
| projection_state.projection_key | projection_key V PK | local-only registry pending |
| projection_state.projection_version | projection_version V | versioned reviewed identity/scope; exact membership pending |
| projection_state.state | state V | local-only registry pending |
| preference.key | key V PK | preference key allowlist |
| backup_receipt.verification_state | verification_state V | local-only registry pending |
| schema_migration.migration_id | migration_id V U | local-only registry pending |
All V fields classified, not all closed enum members approved. Full precise per-kind value/nullability/units, applicable modes, lower-level limits and semantic coverage require qualified reviewer and independent QA. No schema execution or freeze.

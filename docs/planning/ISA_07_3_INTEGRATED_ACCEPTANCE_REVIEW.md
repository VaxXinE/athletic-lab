# ISA-07.3 — Integrated acceptance review
2026-12-02; input c8191032e870c00eba37f8b35c46d2e56f711d7e; reported verified source e8dcad6. UX03 J01–J21 mapping below reconciles existing test names/groups to synthetic portions, not separate individual journey pass reports or natural-user acceptance. All cited test files are in baseline aggregate 155/155 suite; no independent execution in this review.
| Journey | Approved contexts | Existing test evidence | Bounded disposition | Remaining |
|---|---|---|---|---|
| J01 Bootstrap, lock, resume & safe help | boot, locked, recovery, maintenance, public-help | JC + preview_navigation + shell | Partial synthetic | Native bootstrap/key states, lock/concealment, real recovery absent |
| J02 First-use onboarding & resumable setup | setup-profile, setup-gear, setup-plan, readiness | JA/JD + isa_profile_program_equipment | Partial synthetic | Actual resumable durable setup, reviewed limitations absent |
| J03 Daily preparation, start & resume | home, train, readiness, active | JA/JD/JE + isa_accessibility_usability | Partial synthetic | Actual eligibility, natural interaction timing and durable resume absent |
| J04 Plan, schedule, cycle, equipment & substitutions | program, plan-detail, cycle-review, plan-edit, equipment | JA + cp_candidate_roster/cp_plan_edit/isa_profile_program_equipment | Partial synthetic | Actual occurrence, substitution and L2 apply absent |
| J05 Offline catalog & exact exercise guidance | catalog, guide | sample_catalog + dev03_shell + active guide regression | Partial synthetic | Reviewed instructions/media/versions absent |
| J06 Per-mode actual logging & durable confirmation | active, set-entry | JA/JD + training_values/sample_workout/isa_workout_completion | Partial synthetic | Complete reviewed mode registry and durable receipt absent |
| J07 Rest timer & cue | rest, active, preferences | JA + sample_rest/isa_workout_completion | Partial synthetic | Native cue and recovery absent |
| J08 Safety stop, partial finish, pause & summary | session-actions, readiness, active, summary | JA/JE + cp_session_lifecycle + keyboard/paused shortcut tests | Partial synthetic | Real-device stop, durable finish and safety policy absent |
| J09 Profile, goals, priorities & factual changes | profile, goals, equipment, readiness | isa_profile_program_equipment + cp_equipment + sample_readiness | Partial synthetic | Real profile, muscle priorities and physical solver absent |
| J10 Adaptive recommendation, approval & application | decision-review, summary, home, plan-edit, goals | JB + isa_regression + sample_review | HOLD behavior | No authorized effect, reviewed L1/L2 or application |
| J11 Volleyball schedule, recovery & actual exposure | sport-schedule, sport-log, readiness, metric-detail | JB + cp_sport_comparison + isa_analytics_completion | Partial synthetic | Actual dates/match windows/recovery policy absent |
| J12 Progress, comparable reports & history | progress, metric-detail, history, history-detail | JB/JD + isa_analytics_completion + isa_feature_widget | Partial synthetic | Comparable metrics, calendar and scale/performance absent |
| J13 Historical actual correction | history-detail, correct-actual, history, progress | JB/JD + sample_history_metrics | Partial synthetic | Durable corrected receipt and deletion semantics absent |
| J14 Optional manual measurements | measurements, metric-detail | JB + cp_body_mass + isa_analytics_completion | Partial synthetic | Jump method and protected measurements absent |
| J15 Preferences, reminders, offline support | preferences, help-credits, public-help | JC + app_shell + dev03_shell | Partial synthetic | Reviewed offline help, actual reminders/cues and persistence absent |
| J16 Create and verify portable backup | backup, export, maintenance | JE + dev06_boundary | HOLD behavior | No backup write/verification |
| J17 Restore preview & replace activation | backup, import, restore-preview, maintenance, recovery | JC + dev06_boundary | HOLD behavior | No restore staging or activation |
| J18 App lock & native authorization | security, locked | JC + dev06_boundary | HOLD behavior | No native proof |
| J19 Key protection maintenance & eligible recovery | key-rotation, security, maintenance, recovery, public-help | dev06_boundary + cp_integrated_accessibility | HOLD behavior | No key rotation/recovery execution |
| J20 Selective deletion & full reset | data-management, deletion-preview, reset-confirm, maintenance, recovery | dev06_boundary + cp_integrated_accessibility | HOLD behavior | No protected deletion/reset |
| J21 Cross-journey interruption, uncertain writes & resume | boot, locked, recovery, maintenance, active, set-entry, rest, home | JA/JC + keyboard pause + fixture_storage_ports | Partial synthetic | No real uncertain durable write, crash recovery or native lifecycle |
## All context acceptance inventory
Source registry keys and audit dispositions reconciled exactly, no dangling links. cp_integrated_accessibility asserts legal synthetic specimen for each ID, renders 40 non-root contexts and five root branches at six controlled settings (270 visits; extra 10 root visits at large text). Aggregate pass recorded; not screenshot audit, OS accessibility or every interaction state. Below each context included in matrix; residual scope remains.
| Context | Scope | Reviewed source disposition |
|---|---|---|
| boot | safe | Safe fixture entry, no actual storage check |
| locked | safe | Explicit reviewer-only ready transition, no native auth |
| recovery | safe | Help and reset fixture only |
| maintenance | safe | Help and reset fixture only |
| public-help | safe | Local safe help and back |
| setup-profile | bootstrap | Optional choices; no real data |
| setup-gear | bootstrap | Unknown rating notice, no clearance |
| setup-plan | bootstrap | Candidate template only |
| home | privatePreview | Training CTA and readiness links |
| readiness | privatePreview | Regional report and explicit hold |
| program | privatePreview | Candidate day review and navigation |
| plan-detail | privatePreview | Candidate ceiling/rows; no apply |
| cycle-review | privatePreview | Read-only week review |
| plan-edit | privatePreview | Before/after draft, stale/decline/defer |
| catalog | privatePreview | Searchable unreviewed candidate metadata |
| guide | privatePreview | Exact active slot ID or explicitly absent; no reviewed instruction |
| sport-schedule | privatePreview | Candidate schedule and unknown match time |
| sport-log | privatePreview | Capture/cancel and provenance filters |
| train | privatePreview | Primary start/resume first; optional roster; paused finish |
| active | session | Focus, primary record, expandable roster; global stop |
| set-entry | session | Actual fields before optional RIR; explicit record/skip/discard |
| rest | session | Slot-linked visual timer; uncertainty; no cue |
| session-actions | session | Pause/explicit finish; drafts block |
| summary | privatePreview | Synthetic snapshot only |
| decision-review | privatePreview | HOLD, stale review; no effect |
| progress | privatePreview | Report/history/measurement navigation |
| metric-detail | privatePreview | Read-only coverage and filter |
| history | privatePreview | Effective snapshots, display-only filters |
| history-detail | privatePreview | Original/effective values and RIR |
| correct-actual | privatePreview | Known field correction with revision guard |
| measurements | privatePreview | Optional grams and delta; no jump trend |
| profile | privatePreview | Synthetic preferences and protected links |
| equipment | privatePreview | Arithmetic only; no physical eligibility |
| goals | privatePreview | Synthetic interests; no applied priorities |
| preferences | privatePreview | Theme menu; memory only |
| backup | privatePreview | HOLD parent; links only |
| export | scoped | Scoped HOLD; no writer |
| import | privatePreview | HOLD parent; links only |
| restore-preview | scoped | Scoped HOLD; no activate |
| security | privatePreview | HOLD parent; links only |
| key-rotation | scoped | Scoped HOLD; no native proof |
| data-management | privatePreview | HOLD parent; links only |
| deletion-preview | scoped | Scoped HOLD; no deletion |
| reset-confirm | scoped | Scoped HOLD; no reset |
| help-credits | privatePreview | Placeholder; reviewed content pending |
## Acceptance gap
Reported SDK suite supports bounded regression including five ISA journey declarations (three coordinator, two widget), six ISA-06 additions, controlled text scaling and keyboard insets. No full natural-user 21-journey execution, interaction timing, screen-reader semantics traversal, actual Android/iOS device, landscape, all state permutations, independent review or physical usability result. 21/21 mappings and 45/45 registry inventory, not 21/21 product journeys passed. Protected contexts deliberately HOLD. Keep alpha decision separate from aggregate test success; original mandatory 950 checks remain 0. No new tests necessary solely to duplicate existing assertions; security review may add targeted cases if concrete defects found.

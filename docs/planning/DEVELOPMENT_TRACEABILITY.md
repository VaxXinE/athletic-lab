# Development traceability — structural planning crosswalk
2026-12-02; pinned owner-approved sign-off 11ed96f7fc7f1ba8010ad0bd2e81a2284349d128. Planning only; proposal labels are scheduling identifiers, not new product requirements, test cases or routes. Source authority: Master PRD v0.8, Master System Architecture v1.0 / ARD-008, TF12 owner scope, approved UX01–08. H0–H2 DEFERRED BY OWNER / H0 NOT ADMITTED / H1,H2 NOT AUTHORIZED, NOT RUN. EG01/02 NOT PASSED; EG03 NOT READY; both encrypted providers HOLD. 20 TF,14 EB,10 DD,6 EC,R17 OPEN. 950 planned product checks, zero executed. No production implementation, scaffolding, acquisition, installation, host remediation, feasibility experiment, CI/build/signing, spend or technical freeze authorized. No actual private data. Zero incremental cash budget for this planning task only; future labor, review, devices and distribution feasibility unconfirmed.

## Context and journey coverage
Context primary slice is planning responsibility only, cross-module dependencies remain. Existing source guards/UC/F/ARQ retained in [Master UX](../ux/MASTER_UI_UX_SPECIFICATION.md). Journey references below reproduced from UX03 forward crosswalk; no case-level semantic sign-off. 
| Existing journey | Contexts | Planning slices (derived context mapping, additional enablers required) | UC | Selected existing ARQ | Existing AST |
|---|---|---|---|---|---|
| J01 Bootstrap, lock, resume & safe help | boot, locked, recovery, maintenance, public-help | VS02 | UC01, UC02, UC03, UC50 | ARQ-058, ARQ-067, ARQ-071, ARQ-081, ARQ-084, ARQ-094, ARQ-097, ARQ-098, ARQ-100, ARQ-101, ARQ-102, ARQ-112, ARQ-113, ARQ-122, ARQ-126, ARQ-142, ARQ-145, ARQ-148, ARQ-149, ARQ-150, ARQ-159, ARQ-160, ARQ-164, ARQ-167, ARQ-257 | AST-001, AST-005, AST-021, AST-024, AST-027, AST-028, AST-038, AST-039, AST-043, AST-046, AST-047, AST-048, AST-052 |
| J02 First-use onboarding & resumable setup | setup-profile, setup-gear, setup-plan, readiness | VS05 | UC04, UC05, UC06, UC07, UC09, UC12, UC13, UC15 | ARQ-001, ARQ-002, ARQ-005, ARQ-006, ARQ-008, ARQ-009, ARQ-010, ARQ-037, ARQ-123, ARQ-128, ARQ-129, ARQ-130, ARQ-136, ARQ-156, ARQ-165 | AST-007, AST-008, AST-009, AST-049, AST-054, AST-055 |
| J03 Daily preparation, start & resume | home, train, readiness, active | VS05, VS06 | UC08, UC09, UC10, UC06, UC18, UC19, UC24, UC37 | ARQ-002, ARQ-015, ARQ-016, ARQ-019, ARQ-020, ARQ-037, ARQ-062, ARQ-123, ARQ-125, ARQ-130, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-136, ARQ-140, ARQ-141, ARQ-156, ARQ-165, ARQ-258 | AST-002, AST-004, AST-009, AST-013, AST-035, AST-044, AST-049, AST-051 |
| J04 Plan, schedule, cycle, equipment & substitutions | program, plan-detail, cycle-review, plan-edit, equipment | VS05 | UC07, UC09, UC12, UC13, UC14, UC15, UC23, UC27 | ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-009, ARQ-010, ARQ-011, ARQ-012, ARQ-013, ARQ-014, ARQ-024, ARQ-025, ARQ-040, ARQ-042, ARQ-047, ARQ-049, ARQ-050, ARQ-053, ARQ-129, ARQ-130, ARQ-153, ARQ-156, ARQ-157, ARQ-255, ARQ-258 | AST-008, AST-009, AST-032, AST-035, AST-036, AST-055, AST-056 |
| J05 Offline catalog & exact exercise guidance | catalog, guide | VS04 | UC16, UC17 | ARQ-022, ARQ-023, ARQ-054, ARQ-135, ARQ-142, ARQ-168, ARQ-169, ARQ-170, ARQ-175, ARQ-176, ARQ-252 | AST-014, AST-021, AST-064 |
| J06 Per-mode actual logging & durable confirmation | active, set-entry | VS06 | UC19, UC20, UC21 | ARQ-015, ARQ-016, ARQ-019, ARQ-020, ARQ-021, ARQ-057, ARQ-061, ARQ-062, ARQ-063, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-141, ARQ-143, ARQ-144 | AST-010, AST-011, AST-012, AST-022, AST-023, AST-057, AST-058, AST-059, AST-060, AST-061, AST-071, AST-072 |
| J07 Rest timer & cue | rest, active, preferences | VS05, VS06 | UC26, UC48, UC49 | ARQ-004, ARQ-015, ARQ-016, ARQ-019, ARQ-020, ARQ-062, ARQ-075, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-139, ARQ-140, ARQ-141, ARQ-152, ARQ-163, ARQ-250 | AST-018, AST-019, AST-031, AST-067, AST-068 |
| J08 Safety stop, partial finish, pause & summary | session-actions, readiness, active, summary | VS05, VS06 | UC06, UC22, UC23, UC24, UC25, UC27, UC33, UC35 | ARQ-002, ARQ-015, ARQ-016, ARQ-017, ARQ-019, ARQ-020, ARQ-037, ARQ-041, ARQ-046, ARQ-062, ARQ-063, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-136, ARQ-137, ARQ-141, ARQ-154, ARQ-156, ARQ-165 | AST-013, AST-020, AST-035, AST-044, AST-062, AST-063, AST-069 |
| J09 Profile, goals, priorities & factual changes | profile, goals, equipment, readiness | VS05, VS07 | UC05, UC06, UC07, UC11, UC12, UC14 | ARQ-001, ARQ-002, ARQ-003, ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-014, ARQ-024, ARQ-037, ARQ-040, ARQ-042, ARQ-128, ARQ-129, ARQ-136, ARQ-155, ARQ-156, ARQ-157, ARQ-163, ARQ-165, ARQ-250 | AST-007, AST-008, AST-034, AST-036, AST-042, AST-044, AST-055 |
| J10 Adaptive recommendation, approval & application | decision-review, summary, home, plan-edit, goals | VS05, VS06, VS07 | UC10, UC11, UC14, UC23, UC27, UC28, UC29, UC30 | ARQ-003, ARQ-012, ARQ-014, ARQ-017, ARQ-025, ARQ-038, ARQ-040, ARQ-042, ARQ-045, ARQ-046, ARQ-050, ARQ-062, ARQ-063, ARQ-072, ARQ-123, ARQ-125, ARQ-130, ARQ-136, ARQ-137, ARQ-140, ARQ-153, ARQ-154, ARQ-155, ARQ-156, ARQ-157, ARQ-165, ARQ-255, ARQ-256, ARQ-258 | AST-009, AST-032, AST-033, AST-034, AST-035, AST-036, AST-044, AST-065 |
| J11 Volleyball schedule, recovery & actual exposure | sport-schedule, sport-log, readiness, metric-detail | VS05, VS07, VS08 | UC31, UC32, UC06, UC09, UC27, UC33 | ARQ-002, ARQ-026, ARQ-027, ARQ-028, ARQ-029, ARQ-034, ARQ-037, ARQ-048, ARQ-136, ARQ-156, ARQ-165, ARQ-181, ARQ-182, ARQ-183, ARQ-187, ARQ-188, ARQ-189, ARQ-190, ARQ-191, ARQ-192, ARQ-194, ARQ-206, ARQ-207 | AST-015, AST-035, AST-044, AST-065 |
| J12 Progress, comparable reports & history | progress, metric-detail, history, history-detail | VS08 | UC33, UC35, UC17 | ARQ-018, ARQ-032, ARQ-033, ARQ-034, ARQ-035, ARQ-060, ARQ-061, ARQ-086, ARQ-135, ARQ-137, ARQ-151, ARQ-158, ARQ-177, ARQ-181, ARQ-182, ARQ-183, ARQ-184, ARQ-186, ARQ-187, ARQ-188, ARQ-194, ARQ-206, ARQ-207, ARQ-258 | AST-014, AST-016, AST-030, AST-037, AST-064, AST-066 |
| J13 Historical actual correction | history-detail, correct-actual, history, progress | VS08 | UC35, UC36, UC33, UC27 | ARQ-018, ARQ-032, ARQ-033, ARQ-035, ARQ-056, ARQ-060, ARQ-061, ARQ-086, ARQ-091, ARQ-133, ARQ-137, ARQ-158, ARQ-177, ARQ-184, ARQ-186, ARQ-194, ARQ-195, ARQ-258 | AST-016, AST-037, AST-060, AST-066 |
| J14 Optional manual measurements | measurements, metric-detail | VS08, VS09 | UC34, UC33 | ARQ-031, ARQ-034, ARQ-137, ARQ-138, ARQ-181, ARQ-182, ARQ-183, ARQ-187, ARQ-188, ARQ-193, ARQ-194, ARQ-206, ARQ-207 | AST-017, AST-016 |
| J15 Preferences, reminders, offline support | preferences, help-credits, public-help | VS02, VS05 | UC48, UC49, UC50, UC37 | ARQ-004, ARQ-104, ARQ-124, ARQ-139, ARQ-140, ARQ-142, ARQ-163, ARQ-167, ARQ-172, ARQ-242, ARQ-246, ARQ-250 | AST-003, AST-019, AST-021, AST-042, AST-046, AST-068, AST-070 |
| J16 Create and verify portable backup | backup, export, maintenance | VS02, VS10 | UC37, UC38, UC39 | ARQ-071, ARQ-076, ARQ-077, ARQ-081, ARQ-099, ARQ-104, ARQ-106, ARQ-110, ARQ-112, ARQ-113, ARQ-115, ARQ-127, ARQ-140, ARQ-145, ARQ-146, ARQ-150, ARQ-160, ARQ-164 | AST-006, AST-019, AST-024, AST-025, AST-039, AST-043, AST-074, AST-075 |
| J17 Restore preview & replace activation | backup, import, restore-preview, maintenance, recovery | VS02, VS10 | UC40, UC41, UC42, UC01, UC19 | ARQ-067, ARQ-071, ARQ-076, ARQ-077, ARQ-078, ARQ-081, ARQ-084, ARQ-099, ARQ-100, ARQ-102, ARQ-107, ARQ-109, ARQ-110, ARQ-111, ARQ-112, ARQ-113, ARQ-115, ARQ-127, ARQ-140, ARQ-145, ARQ-146, ARQ-147, ARQ-148, ARQ-149, ARQ-150, ARQ-160, ARQ-164, ARQ-166, ARQ-257 | AST-006, AST-024, AST-026, AST-027, AST-039, AST-043, AST-045, AST-053 |
| J18 App lock & native authorization | security, locked | VS02 | UC43, UC02, UC03 | ARQ-097, ARQ-098, ARQ-099, ARQ-100, ARQ-101, ARQ-102, ARQ-121, ARQ-122, ARQ-126, ARQ-127, ARQ-148, ARQ-149, ARQ-164 | AST-001, AST-005, AST-006, AST-027, AST-028, AST-043, AST-047, AST-052 |
| J19 Key protection maintenance & eligible recovery | key-rotation, security, maintenance, recovery, public-help | VS02, VS10 | UC44, UC01, UC02, UC50 | ARQ-067, ARQ-071, ARQ-081, ARQ-084, ARQ-095, ARQ-096, ARQ-097, ARQ-098, ARQ-099, ARQ-100, ARQ-101, ARQ-102, ARQ-112, ARQ-113, ARQ-121, ARQ-122, ARQ-127, ARQ-142, ARQ-145, ARQ-148, ARQ-149, ARQ-150, ARQ-160, ARQ-164, ARQ-167, ARQ-257 | AST-006, AST-024, AST-027, AST-028, AST-039, AST-043, AST-047, AST-048 |
| J20 Selective deletion & full reset | data-management, deletion-preview, reset-confirm, maintenance, recovery | VS02, VS10 | UC45, UC46, UC47, UC01 | ARQ-067, ARQ-068, ARQ-069, ARQ-070, ARQ-071, ARQ-081, ARQ-084, ARQ-099, ARQ-100, ARQ-102, ARQ-112, ARQ-113, ARQ-114, ARQ-121, ARQ-124, ARQ-127, ARQ-145, ARQ-148, ARQ-149, ARQ-150, ARQ-160, ARQ-257 | AST-006, AST-024, AST-027, AST-029, AST-039, AST-050, AST-053, AST-073 |
| J21 Cross-journey interruption, uncertain writes & resume | boot, locked, recovery, maintenance, active, set-entry, rest, home | VS02, VS05, VS06 | UC01, UC02, UC03, UC19, UC20, UC21, UC24, UC26 | ARQ-015, ARQ-016, ARQ-019, ARQ-020, ARQ-021, ARQ-057, ARQ-058, ARQ-061, ARQ-062, ARQ-063, ARQ-067, ARQ-071, ARQ-075, ARQ-081, ARQ-084, ARQ-094, ARQ-097, ARQ-098, ARQ-100, ARQ-101, ARQ-102, ARQ-112, ARQ-113, ARQ-122, ARQ-123, ARQ-125, ARQ-126, ARQ-130, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-139, ARQ-140, ARQ-141, ARQ-142, ARQ-143, ARQ-144, ARQ-145, ARQ-148, ARQ-149, ARQ-150, ARQ-151, ARQ-156, ARQ-160, ARQ-164, ARQ-165, ARQ-257, ARQ-258 | AST-005, AST-011, AST-012, AST-018, AST-020, AST-023, AST-027, AST-030, AST-039, AST-043, AST-044, AST-052, AST-058, AST-059, AST-060, AST-061, AST-067, AST-069, AST-071, AST-072 |
## Existing use case coverage
Exact source owner, kind and original trace retained; internal UC may have no independent screen. UC51 deferred (not activated).
| UC | Name | Owner | Kind | Journeys | Original trace |
|---|---|---|---|---|---|
| UC01 | Bootstrap | M11/M09/M10 | query/orchestrate | J01, J17, J19, J20, J21 | AF-009; ARQ-094 |
| UC02 | Unlock/Reauthorize | M10 | native | J01, J18, J19, J21 | SP-011–014 |
| UC03 | Lock/Conceal | M10/M11 | native/local | J01, J18, J21 | SP-013/020 |
| UC04 | CompleteOnboarding | M01/M02/M04 | write | J02 | F01,F04; FR-001–010 |
| UC05 | SaveProfileObservation | M01 | write | J02, J09 | F01; RF-001 |
| UC06 | RecordReadinessRestriction | M01/M07 | write | J02, J03, J08, J09, J11 | TD-030; F01 |
| UC07 | SaveEquipmentRevision | M02 | write | J02, J04, J09 | F02; RF-002 |
| UC08 | LoadHomeSnapshot | M11 | query | J03 | F12; UX |
| UC09 | LoadTodayEligibility | M04/M07 | query | J02, J03, J04, J11 | TD-030; F04 |
| UC10 | LoadPendingDecisionSummary | M07 | query | J03, J10 | F08; GOV |
| UC11 | ProposeGoalChange | M01/M04/M07 | write proposal | J09, J10 | DC-002; RF-001 |
| UC12 | SolveEquipment | M02 | query | J02, J04, J09 | F02; TD-018 |
| UC13 | LoadProgram | M04 | query | J02, J04 | F04; RF-003 |
| UC14 | ProposePlanChange | M04/M07 | write proposal | J04, J09, J10 | TD-019/025–027 |
| UC15 | ReviewCycle | M04/M07 | query | J02, J04 | F04 |
| UC16 | SearchCatalog | M03 | query | J05 | F03; KB |
| UC17 | LoadExerciseGuide | M03 | query | J05, J12 | F03,F06 |
| UC18 | StartWorkout | M05/M04/M07 | write | J03 | F05; AF-006 |
| UC19 | LoadActiveWorkout | M05 | query | J03, J06, J17, J21 | F05 |
| UC20 | SaveSetDraft | M05 | write | J06, J21 | DL-007 |
| UC21 | ConfirmSetActual | M05/M07 | write | J06, J21 | DL-006; AF-006 |
| UC22 | SkipOrReduce | M05/M07 | write | J08 | DC-002; F05 |
| UC23 | RequestExtraOrSubstitute | M05/M04/M07 | write proposal | J04, J08, J10 | TD-019; F05/F06 |
| UC24 | PauseResumeWorkout | M05 | write | J03, J08, J21 | DL-031; F05 |
| UC25 | FinishWorkout | M05 | write | J08 | F05 |
| UC26 | ChangeTimer | M05 | write | J07, J21 | F07; DL-031 |
| UC27 | EvaluateDecision | M07 | query | J04, J08, J10, J11, J13 | AF-002; F08 |
| UC28 | RespondToProposal | M07 | write | J10 | DC-002; AF-007 |
| UC29 | RecordEligibleL1 | M07/M04 | write | J10 | TD-012; DD-02 |
| UC30 | ApplyAcceptedDecision | M07/M04 | write | J10 | TD-030; ARQ-072 |
| UC31 | SaveSportSchedule | M06 | write | J11 | F09; TD-021 |
| UC32 | SaveSportActual | M06 | write | J11 | F09 |
| UC33 | LoadProgress | M08 | query | J08, J11, J12, J13, J14 | F11; TD-008–010 |
| UC34 | SaveOptionalMeasurement | M01/M06 | write | J14 | F18,F19 |
| UC35 | LoadHistoryDetail | M05/M08 | query | J08, J12, J13 | F11; DL-005 |
| UC36 | CorrectActual | M05/M07 | write | J13 | DL-005/009 |
| UC37 | LoadBackupStatus | M09 | query | J03, J15, J16 | DL-026; F14 |
| UC38 | SelectExportDestination | M09/M10 | native | J16 | SP-019 |
| UC39 | ExportBackup | M09/M10 | maintenance-read | J16 | F14; SP-010 |
| UC40 | SelectAndStageImport | M09 | native | J17 | SP-024 |
| UC41 | VerifyRestorePreview | M09/M10 | maintenance-read | J17 | SP-014/025 |
| UC42 | ActivateRestore | M09/M10 | maintenance | J17 | DL-022/024 |
| UC43 | SetAppLock | M10 | native/write | J18 | DC-006 |
| UC44 | RotateKeys | M09/M10 | maintenance | J19 | SP-007/008 |
| UC45 | PreviewDeletion | M09/M10 | query | J20 | DL-014; SP-036 |
| UC46 | CommitDeletion | M09/M10 | maintenance | J20 | DL-014/016 |
| UC47 | ResetLocalData | M09/M10 | maintenance | J20 | DL-015 |
| UC48 | UpdatePreferences | M11 | write | J07, J15 | UX; F12 |
| UC49 | ManageReminders | M11/M05/M09 | native/write | J07, J15 | F07,F14,F21 |
| UC50 | LoadHelpAndCredits | M11/M03 | query | J01, J15, J19 | F15 |
| UC51 | ExportOptionalCsv | M08/M09/M10 | maintenance-read | DEFERRED F22; no active journey | F22; DL-028 |
## Structural reconciliation results
- 45 unique context keys exactly match UX06 JSON and one primary slice each; 21 journey rows and 51 UC source rows retained; all journey context, explicit UC, selected ARQ and AST IDs resolve in source tables. 11 existing module mappings retained from UX08 handoff.
- 19 original WP rows represented; all 17 Must linked, exact 8 included optional and 4 deferred preserved; 29 feature rows retained (including Could/Won't). 14 planning labels, dependencies topologically ordered. No feature or requirements IDs created.
- 99 existing AST, 259 ARQ and 20 TF rows counted; reference resolution structural only, not R17 semantic proof. 950 planned checks remain, no execution. Crosswalk does not show every case or prove exhaustive requirement coverage. 
- Crosswalk source SHA 11ed96f7fc7f1ba8010ad0bd2e81a2284349d128; full source links in [entry plan](DEVELOPMENT_ENTRY_PLAN.md). Independent review and all technical gate evidence pending.

# UX02 — Screen inventory and traceability (provisional)
2026-12-02; 1316259fdcd858b851fc54b0c5ceb599cb270f64. 45 conceptual inventory entries, not final screen count. Scope labels safe = no private values; bootstrap = verified empty/authorized onboarding only, ephemeral before encrypted store; private = ready authorized current session; session = current single workout + private; scoped = private and action-bound fresh proof at protected preview/operation. For picker passphrase or setup fields collect only within authorized context; guard service-side. Roots and contexts are not necessarily routes; internal operation/native prompt not counted as screens. F/UC/ARQ references are design trace candidates, not semantic proof of all 259 requirements. No new requirement IDs.
## Inventory
| Documentation key | Canonical group | Candidate Indonesian label | Type | Scope | Existing UC | Features | Selected ARQ | Purpose and guard |
|---|---|---|---|---|---|---|---|---|
| boot | Safe root | Pemeriksaan awal | root | safe | UC01 | F13, F16, F17 | ARQ-058, ARQ-094, ARQ-122, ARQ-142, ARQ-149 | No private data; verified empty distinct from unavailable; root coordinator decides |
| locked | Safe root | Aplikasi terkunci | root | safe | UC02, UC03 | F13, F16 | ARQ-097, ARQ-098, ARQ-100, ARQ-101, ARQ-122, ARQ-126, ARQ-148 | Native authentication; no private stack or route restoration |
| recovery | Safe root | Pemulihan | root | safe | UC01, UC02, UC44, UC50 | F13, F14, F15, F16 | ARQ-067, ARQ-081, ARQ-084, ARQ-100, ARQ-102, ARQ-149, ARQ-257 | Generic safe help; eligible rollback/restore only via separately authorized recovery contract; exact entry unresolved |
| maintenance | Safe root | Operasi data berlangsung | root | safe | UC01, UC39, UC42, UC44, UC46, UC47 | F13, F14, F16 | ARQ-071, ARQ-112, ARQ-113, ARQ-145, ARQ-150 | Generic status; authorized detail only with current proof; cancel before safe boundary only |
| public-help | Safe root | Bantuan aman | destination | safe | UC50 | F15 | ARQ-142, ARQ-167 | Bundled generic help/urgent guidance, no personal values |
| setup-profile | Onboarding | Profil awal & batasan | destination | bootstrap | UC04, UC05, UC06 | F01, F12 | ARQ-001, ARQ-002, ARQ-128 | Verified first install; ephemeral before encrypted store; no durable plaintext; optional unknown |
| setup-gear | Onboarding | Peralatan awal | destination | bootstrap | UC04, UC07, UC12 | F02 | ARQ-005, ARQ-006, ARQ-008, ARQ-129 | Persist only after protected store established; exact gear/rating unknown |
| setup-plan | Onboarding | Tinjau program awal | destination | bootstrap | UC04, UC09, UC13, UC15 | F04, F08 | ARQ-009, ARQ-010, ARQ-037, ARQ-128, ARQ-130 | Unprescribed preview if facts insufficient; explicit reviewed initial plan, no auto-start |
| home | Beranda | Hari ini | destination | private | UC08, UC09, UC10, UC19, UC37 | F01, F04, F05, F08, F09, F12, F14 | ARQ-123, ARQ-125, ARQ-130, ARQ-140, ARQ-156, ARQ-258 | Consistent snapshot; eligible start, resume, readiness and backup status; no duplicate ownership |
| readiness | Shared training context | Kesiapan & batasan | context | private | UC06, UC09 | F01, F08, F09 | ARQ-002, ARQ-037, ARQ-136, ARQ-156, ARQ-165 | Accessible from home/train/program/profile; immediate stop guidance even before save; unknown preserved |
| program | Program | Program & jadwal | destination | private | UC13, UC15 | F04 | ARQ-009, ARQ-010, ARQ-011, ARQ-130, ARQ-258 | Week/day/phase and required vs optional; no pending->missed guess |
| plan-detail | Program | Rincian sesi terencana | destination | private | UC09, UC12, UC13, UC14 | F02, F04, F06, F10 | ARQ-010, ARQ-011, ARQ-012, ARQ-047, ARQ-130 | Approved target vs candidate; no start by navigation; show gear/time constraints |
| cycle-review | Program | Tinjauan fase & siklus | destination | private | UC15, UC14, UC27 | F04, F08 | ARQ-013, ARQ-049, ARQ-053, ARQ-157 | Eligibility/repeat/maintain/deload; no calendar promotion |
| plan-edit | Program | Sesuaikan program | destination | private | UC12, UC14, UC23 | F04, F05, F06, F08, F20a, F20b | ARQ-012, ARQ-014, ARQ-025, ARQ-040, ARQ-042, ARQ-050, ARQ-255 | Core reschedule/substitute Must distinct from optional editor/priorities; proposals only |
| catalog | Program | Pustaka latihan | destination | private | UC16 | F03, F06, F10 | ARQ-054, ARQ-168, ARQ-169, ARQ-176 | Local alias, gear, mode/purpose filters; reviewed status; no automatic prescription |
| guide | Program | Panduan gerakan | destination | private | UC17 | F03, F06, F10 | ARQ-022, ARQ-023, ARQ-135, ARQ-170, ARQ-175, ARQ-252 | Contextual from active/plan/history; exact version/purpose; retired history read-only |
| sport-schedule | Program | Jadwal voli & pemulihan | destination | private | UC31, UC09 | F09, F10 | ARQ-027, ARQ-028, ARQ-029, ARQ-136, ARQ-192 | Event date/start known vs unknown, practice/match, conflicts; no forced jumps |
| sport-log | Program | Catat aktivitas voli | destination | private | UC32, UC31 | F09 | ARQ-026, ARQ-048, ARQ-136, ARQ-189, ARQ-190, ARQ-191 | Observed/estimated/unknown exposure, role/duration/RPE/fatigue; correction not new event |
| train | Latihan | Sesi latihan | destination | private | UC09, UC18, UC19, UC24 | F04, F05, F07, F08 | ARQ-020, ARQ-123, ARQ-125, ARQ-156 | Intent to start/resume; no mutation on route entry; existing session first |
| active | Latihan | Latihan aktif | destination | session | UC19, UC20, UC21, UC22, UC23, UC24, UC25, UC26 | F05, F06, F07, F08, F10, F23a | ARQ-015, ARQ-016, ARQ-019, ARQ-020, ARQ-062, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-141 | One session owner, warmup/work/cooldown, immediate stop, no forced completion |
| set-entry | Latihan | Catat set | context | session | UC20, UC21 | F05, F06, F23a | ARQ-015, ARQ-016, ARQ-021, ARQ-057, ARQ-061, ARQ-063, ARQ-131, ARQ-132, ARQ-144 | Mode-aware fields; prior vs target vs actual; partial/unknown/N/A; explicit confirm |
| rest | Latihan | Istirahat | context | session | UC26 | F07, F21a | ARQ-075, ARQ-139 | Durable timer semantics; current adjustment not plan mutation; cue opt-in |
| session-actions | Latihan | Opsi sesi & penghentian | context | session | UC22, UC23, UC24, UC25, UC06 | F05, F08, F10, F23a | ARQ-020, ARQ-041, ARQ-134, ARQ-141, ARQ-165 | Immediate physical stop; draft keep/discard/stay as applicable; governed extra/substitute |
| summary | Latihan | Ringkasan sesi | destination | private | UC25, UC27, UC29, UC33, UC35 | F05, F08, F11 | ARQ-017, ARQ-046, ARQ-062, ARQ-063, ARQ-137, ARQ-154 | Committed completed/partial only; L1 internal effect never fabricated approval |
| decision-review | Shared training context | Tinjau rekomendasi | destination | private | UC10, UC11, UC14, UC23, UC27, UC28, UC29, UC30 | F04, F08, F20a, F20b | ARQ-003, ARQ-038, ARQ-040, ARQ-045, ARQ-046, ARQ-072, ARQ-154, ARQ-155, ARQ-256 | One canonical proposal view; exact delta/reason/context; accepted != applied; stale revalidate |
| progress | Progres | Ringkasan progres | destination | private | UC33 | F11, F18a, F23b | ARQ-032, ARQ-033, ARQ-035, ARQ-137, ARQ-177, ARQ-184, ARQ-186 | Read-only exact effective records; coverage and units; unknown not zero |
| metric-detail | Progres | Rincian metrik & laporan | destination | private | UC33 | F11, F18a, F23b | ARQ-034, ARQ-181, ARQ-182, ARQ-183, ARQ-187, ARQ-188, ARQ-194, ARQ-206, ARQ-207 | Comparable periods/side/PR/sport; no estimated 1RM or anatomical heatmap |
| history | Progres | Riwayat sesi | destination | private | UC33, UC35 | F11 | ARQ-060, ARQ-061, ARQ-177, ARQ-194, ARQ-258 | Bounded history and original day; deleted results not accessible |
| history-detail | Progres | Rincian riwayat | destination | private | UC35 | F11, F13 | ARQ-018, ARQ-061, ARQ-086, ARQ-158 | Frozen target, effective actual and revisions; historic guide read-only |
| correct-actual | Progres | Koreksi catatan | context | private | UC36 | F05, F11, F13 | ARQ-018, ARQ-056, ARQ-060, ARQ-091, ARQ-158, ARQ-195 | New revision, no target rewrite; preserve occurrence and invalidate decisions |
| measurements | Progres | Pengukuran opsional | destination | private | UC34, UC33 | F18b, F19 | ARQ-031, ARQ-138, ARQ-188, ARQ-193 | Manual mass/jump type/method/context, no sensor/max test; decline valid |
| profile | Profil | Profil & pengaturan | destination | private | UC05, UC06, UC11, UC48 | F01, F12 | ARQ-001, ARQ-002, ARQ-003, ARQ-163, ARQ-250 | Local athlete; no account; factual edits separate goal proposal |
| equipment | Profil | Peralatan | destination | private | UC07, UC12 | F02, F06 | ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-024, ARQ-129 | Mass includes hardware, shared inventory, verified rating; gear changes hold dependent targets |
| goals | Profil | Tujuan & prioritas | destination | private | UC11, UC14 | F01, F04, F08, F20b | ARQ-003, ARQ-014, ARQ-040, ARQ-042 | Goal change L2; optional priorities governed, no direct mutation |
| preferences | Profil | Preferensi | destination | private | UC48, UC49 | F07, F12, F14, F21a | ARQ-004, ARQ-139, ARQ-140, ARQ-163, ARQ-250 | Language/theme/units/accessibility; foreground cue; no OS background reminders |
| backup | Profil | Cadangan & pemulihan | destination | private | UC37, UC38, UC39, UC40 | F14, F16 | ARQ-076, ARQ-077, ARQ-081, ARQ-110, ARQ-140, ARQ-146 | Snapshot coverage vs readback/receipt; explicit independent backup; verify intent gap |
| export | Profil | Buat cadangan | context | scoped | UC38, UC39 | F14, F16 | ARQ-099, ARQ-104, ARQ-106, ARQ-110, ARQ-115, ARQ-146, ARQ-164 | Native picker then fresh auth; exact destination, passphrase secret; unverified distinct |
| import | Profil | Pilih cadangan | context | private | UC40 | F14 | ARQ-107, ARQ-115, ARQ-164 | Bounded encrypted stage; no private payload before proof |
| restore-preview | Profil | Tinjau pemulihan | destination | scoped | UC41, UC42 | F13, F14, F16 | ARQ-078, ARQ-099, ARQ-109, ARQ-111, ARQ-112, ARQ-127, ARQ-147, ARQ-166 | Fresh preview proof; exact replace+second fresh activation proof; warn resurrection |
| security | Profil | Keamanan aplikasi | destination | private | UC43, UC44, UC03 | F13, F16 | ARQ-097, ARQ-098, ARQ-099, ARQ-101, ARQ-102, ARQ-121 | Encryption independent of optional lock; sensitive proof, no fake PIN |
| key-rotation | Profil | Perbarui perlindungan kunci | context | scoped | UC44 | F13, F16 | ARQ-095, ARQ-096, ARQ-099, ARQ-102, ARQ-145 | Exact native mechanism pending; preserve sole eligible recovery, maintenance status |
| data-management | Profil | Kelola data | destination | private | UC45, UC46, UC47 | F13, F14, F16 | ARQ-068, ARQ-069, ARQ-070, ARQ-084, ARQ-114, ARQ-150 | Scope and dependency impact; no direct destructive action |
| deletion-preview | Profil | Tinjau penghapusan | destination | scoped | UC45, UC46 | F13, F16 | ARQ-068, ARQ-099, ARQ-113, ARQ-114, ARQ-121, ARQ-150, ARQ-257 | Fresh auth preview and separate commit proof; cleanup pending distinct |
| reset-confirm | Profil | Reset data lokal | context | scoped | UC47 | F13, F16 | ARQ-069, ARQ-099, ARQ-113, ARQ-150, ARQ-257 | Explicit full reset confirmation and fresh proof; external copies remain; no auto-empty |
| help-credits | Profil | Bantuan, privasi & kredit | destination | private | UC50 | F15, F17 | ARQ-104, ARQ-142, ARQ-167, ARQ-172, ARQ-242, ARQ-246 | Offline vetted help/rights/manual update support; public subset separate, no remote updater |
## Exact use-case reverse mapping
Source names/owners/kind/trace from APPLICATION_USE_CASE_CONTRACTS pinned. Each applicable UC has a canonical discovery or operation context and potential secondary appearances; source semantics and typed guards retained. UC51 deferred, no visible active export. UC49 restricted to F21a and mandatory in-app reminder; no F21b permissions. UC29/30 internal coordinator actions after domain/service checks, not buttons/routes for direct effect. UC02 OS-owned native prompt, UC38/40 OS picker, no new custom credential UI. Mapping is not task-flow order.
| UC | Existing name | Existing coordinator | Primary context | All mapped contexts | Source kind | Original trace | Disposition |
|---|---|---|---|---|---|---|---|
| UC01 | Bootstrap | M11/M09/M10 | boot | boot, recovery, maintenance | query/orchestrate | AF-009; ARQ-094 | Mapped candidate; existing guard/result retained |
| UC02 | Unlock/Reauthorize | M10 | locked | locked, recovery | native | SP-011–014 | Mapped candidate; existing guard/result retained |
| UC03 | Lock/Conceal | M10/M11 | locked | locked, security | native/local | SP-013/020 | Lifecycle/root operation, not independent screen action |
| UC04 | CompleteOnboarding | M01/M02/M04 | setup-plan | setup-profile, setup-gear, setup-plan | write | F01,F04; FR-001–010 | Mapped candidate; existing guard/result retained |
| UC05 | SaveProfileObservation | M01 | profile | setup-profile, profile | write | F01; RF-001 | Mapped candidate; existing guard/result retained |
| UC06 | RecordReadinessRestriction | M01/M07 | readiness | setup-profile, readiness, session-actions, profile | write | TD-030; F01 | Mapped candidate; existing guard/result retained |
| UC07 | SaveEquipmentRevision | M02 | equipment | setup-gear, equipment | write | F02; RF-002 | Mapped candidate; existing guard/result retained |
| UC08 | LoadHomeSnapshot | M11 | home | home | query | F12; UX | Mapped candidate; existing guard/result retained |
| UC09 | LoadTodayEligibility | M04/M07 | home | setup-plan, home, readiness, plan-detail, sport-schedule, train | query | TD-030; F04 | Mapped candidate; existing guard/result retained |
| UC10 | LoadPendingDecisionSummary | M07 | home | home, decision-review | query | F08; GOV | Mapped candidate; existing guard/result retained |
| UC11 | ProposeGoalChange | M01/M04/M07 | goals | decision-review, profile, goals | write proposal | DC-002; RF-001 | Mapped candidate; existing guard/result retained |
| UC12 | SolveEquipment | M02 | equipment | setup-gear, plan-detail, plan-edit, equipment | query | F02; TD-018 | Mapped candidate; existing guard/result retained |
| UC13 | LoadProgram | M04 | program | setup-plan, program, plan-detail | query | F04; RF-003 | Mapped candidate; existing guard/result retained |
| UC14 | ProposePlanChange | M04/M07 | plan-edit | plan-detail, cycle-review, plan-edit, decision-review, goals | write proposal | TD-019/025–027 | Mapped candidate; existing guard/result retained |
| UC15 | ReviewCycle | M04/M07 | cycle-review | setup-plan, program, cycle-review | query | F04 | Mapped candidate; existing guard/result retained |
| UC16 | SearchCatalog | M03 | catalog | catalog | query | F03; KB | Mapped candidate; existing guard/result retained |
| UC17 | LoadExerciseGuide | M03 | guide | guide | query | F03,F06 | Mapped candidate; existing guard/result retained |
| UC18 | StartWorkout | M05/M04/M07 | train | train | write | F05; AF-006 | Mapped candidate; existing guard/result retained |
| UC19 | LoadActiveWorkout | M05 | active | home, train, active | query | F05 | Mapped candidate; existing guard/result retained |
| UC20 | SaveSetDraft | M05 | set-entry | active, set-entry | write | DL-007 | Mapped candidate; existing guard/result retained |
| UC21 | ConfirmSetActual | M05/M07 | set-entry | active, set-entry | write | DL-006; AF-006 | Mapped candidate; existing guard/result retained |
| UC22 | SkipOrReduce | M05/M07 | session-actions | active, session-actions | write | DC-002; F05 | Mapped candidate; existing guard/result retained |
| UC23 | RequestExtraOrSubstitute | M05/M04/M07 | session-actions | plan-edit, active, session-actions, decision-review | write proposal | TD-019; F05/F06 | Mapped candidate; existing guard/result retained |
| UC24 | PauseResumeWorkout | M05 | train | train, active, session-actions | write | DL-031; F05 | Mapped candidate; existing guard/result retained |
| UC25 | FinishWorkout | M05 | summary | active, session-actions, summary | write | F05 | Mapped candidate; existing guard/result retained |
| UC26 | ChangeTimer | M05 | rest | active, rest | write | F07; DL-031 | Mapped candidate; existing guard/result retained |
| UC27 | EvaluateDecision | M07 | decision-review | cycle-review, summary, decision-review | query | AF-002; F08 | Mapped candidate; existing guard/result retained |
| UC28 | RespondToProposal | M07 | decision-review | decision-review | write | DC-002; AF-007 | Mapped candidate; existing guard/result retained |
| UC29 | RecordEligibleL1 | M07/M04 | decision-review | summary, decision-review | write | TD-012; DD-02 | Internal guarded application effect; no standalone screen or direct route |
| UC30 | ApplyAcceptedDecision | M07/M04 | decision-review | decision-review | write | TD-030; ARQ-072 | Internal guarded application effect; no standalone screen or direct route |
| UC31 | SaveSportSchedule | M06 | sport-schedule | sport-schedule, sport-log | write | F09; TD-021 | Mapped candidate; existing guard/result retained |
| UC32 | SaveSportActual | M06 | sport-log | sport-log | write | F09 | Mapped candidate; existing guard/result retained |
| UC33 | LoadProgress | M08 | progress | summary, progress, metric-detail, history, measurements | query | F11; TD-008–010 | Mapped candidate; existing guard/result retained |
| UC34 | SaveOptionalMeasurement | M01/M06 | measurements | measurements | write | F18,F19 | Mapped candidate; existing guard/result retained |
| UC35 | LoadHistoryDetail | M05/M08 | history-detail | summary, history, history-detail | query | F11; DL-005 | Mapped candidate; existing guard/result retained |
| UC36 | CorrectActual | M05/M07 | correct-actual | correct-actual | write | DL-005/009 | Mapped candidate; existing guard/result retained |
| UC37 | LoadBackupStatus | M09 | backup | home, backup | query | DL-026; F14 | Mapped candidate; existing guard/result retained |
| UC38 | SelectExportDestination | M09/M10 | export | backup, export | native | SP-019 | Mapped candidate; existing guard/result retained |
| UC39 | ExportBackup | M09/M10 | export | maintenance, backup, export | maintenance-read | F14; SP-010 | Mapped candidate; existing guard/result retained |
| UC40 | SelectAndStageImport | M09 | import | backup, import | native | SP-024 | Mapped candidate; existing guard/result retained |
| UC41 | VerifyRestorePreview | M09/M10 | restore-preview | restore-preview | maintenance-read | SP-014/025 | Mapped candidate; existing guard/result retained |
| UC42 | ActivateRestore | M09/M10 | restore-preview | maintenance, restore-preview | maintenance | DL-022/024 | Mapped candidate; existing guard/result retained |
| UC43 | SetAppLock | M10 | security | security | native/write | DC-006 | Mapped candidate; existing guard/result retained |
| UC44 | RotateKeys | M09/M10 | key-rotation | recovery, maintenance, security, key-rotation | maintenance | SP-007/008 | Mapped candidate; existing guard/result retained |
| UC45 | PreviewDeletion | M09/M10 | deletion-preview | data-management, deletion-preview | query | DL-014; SP-036 | Mapped candidate; existing guard/result retained |
| UC46 | CommitDeletion | M09/M10 | deletion-preview | maintenance, data-management, deletion-preview | maintenance | DL-014/016 | Mapped candidate; existing guard/result retained |
| UC47 | ResetLocalData | M09/M10 | reset-confirm | maintenance, data-management, reset-confirm | maintenance | DL-015 | Mapped candidate; existing guard/result retained |
| UC48 | UpdatePreferences | M11 | preferences | profile, preferences | write | UX; F12 | Mapped candidate; existing guard/result retained |
| UC49 | ManageReminders | M11/M05/M09 | preferences | preferences | native/write | F07,F14,F21 | In-app backup reminder and foreground cue only; F21b deferred |
| UC50 | LoadHelpAndCredits | M11/M03 | help-credits | recovery, public-help, help-credits | query | F15 | Mapped candidate; existing guard/result retained |
| UC51 | ExportOptionalCsv | M08/M09/M10 | DEFERRED | none | maintenance-read | F22; DL-028 | DEFERRED (F22); no active destination |
## Existing guard route crosswalk
| Source route | Original scope | IA context(s) | Source entry/fallback |
|---|---|---|---|
| boot | safe root | boot | verify control, key, store; no personal content |
| locked | safe root | locked | native unlock or generic recovery/help; no private stack behind |
| recovery | safe root | recovery | typed key/integrity/unsupported/cleanup status; explicit permitted actions |
| maintenance | safe root | maintenance | generic progress; authorized detail only; no route bypass |
| onboarding | private once protected | setup-profile, setup-gear, setup-plan | resume durable milestones; no account; explicit plan review |
| home | private branch | home | ready, today and resume |
| program | private branch | program, plan-detail | week/phase/cycle and reviewed plan |
| program/review | private | cycle-review, plan-edit, decision-review | exact candidate and current token |
| library | private nested Program | catalog | local search, reviewed filter |
| library/variant | private | guide | validated variant revision and purpose; retired history only |
| train | private branch | train | current active/paused session or today; no automatic start |
| train/readiness | private | readiness | inline/panel check; unknown blocks relevant prescription |
| train/session | private | active, set-entry, rest, session-actions | current session identity; draft and timer |
| train/summary | private | summary | committed completed/partial result |
| decision/review | private modal or route | decision-review | current proposal; stale reload, no auto accept |
| sport | private nested Program | sport-schedule, sport-log | schedule, recovery, exposure |
| progress | private branch | progress, metric-detail, measurements | metric/filter, consistent history |
| progress/history | private | history, history-detail, correct-actual | validated session/actual; missing/deleted -> safe fallback |
| profile | private branch | profile, goals, preferences | profile, gear, goals, settings |
| profile/equipment | private | equipment | inventory and constraints |
| profile/backup | private | backup, export, import | receipt/reminder, export/import entry |
| profile/restore-preview | private + fresh scoped auth | restore-preview | stage and preview token; no restoration persistence |
| profile/security | private | security, key-rotation | native lock and capability settings |
| profile/data | private + step-up for preview | data-management, deletion-preview, reset-confirm | deletion/reset scope and warnings |
| help | safe public subset or private | public-help, help-credits | offline guidance/credits; public subset no personal values |
## Approved scope forward crosswalk
| Feature | Existing obligation / disposition | IA context or crosscutting evidence |
|---|---|---|
| F01 | Must profile/readiness | setup-profile, readiness, profile, goals |
| F02 | Must verified inventory | setup-gear, equipment, plan-detail |
| F03 | Must reviewed offline catalog | catalog, guide |
| F04 | Must cycle/schedule | setup-plan, home, program, plan-detail, cycle-review, plan-edit |
| F05 | Must workout logging | train, active, set-entry, session-actions, summary, correct-actual |
| F06 | Must board/regression | equipment, catalog, guide, active, plan-edit |
| F07 | Must timer | rest, active, preferences (visual timer mandatory) |
| F08 | Must adaptive engine | readiness, home, decision-review, plan-edit, session-actions |
| F09 | Must recovery/volleyball | sport-schedule, sport-log, readiness, metric-detail |
| F10 | Must gated landing/power capability; participation optional | catalog, guide, plan-detail, active, readiness, decision-review |
| F11 | Must analytics/history | progress, metric-detail, history, history-detail, correct-actual |
| F12 | Must accessible Indonesian UX | all applicable contexts; ARQ122–126/216/250; dark/light and units |
| F13 | Must encrypted durable store | boot/recovery/maintenance, actual/draft/correction/data lifecycle, crosscutting FE009–016 and ARQ058–075; not one screen |
| F14 | Must portable backup/verify/restore/rollback/reminder | backup, export, import, restore-preview, recovery, home; FV05 unresolved typed intent |
| F15 | Must privacy/help/credits | public-help, help-credits, recovery; safe generic subset |
| F16 | Must native key protection and optional lock enablement | locked/security/key-rotation, scoped contexts; mandatory sensitive proof independent |
| F17 | Must offline signed Android/iOS release | crosscutting actual artifact, FE029–032, ARQ227–242; no network or automatic update, help/credits manual support |
| F18a | Included observed PR | progress, metric-detail |
| F18b | Included manual body mass | measurements |
| F19 | Included manual jump | measurements; sport context from canonical records |
| F20a | Included controlled future editor | plan-edit, decision-review |
| F20b | Included muscle priorities | goals, plan-edit, decision-review |
| F21a | Included foreground cue | rest, preferences |
| F23a | Included optional skip/tempo/ROM | set-entry, active, session-actions |
| F23b | Included comparative reports | progress, metric-detail |
| F18c | Deferred additional measurements | no active destination; original trace retained |
| F21b | Deferred background reminders | no active destination or permission; in-app reminder Must |
| F22 | Deferred CSV | UC51 deferred, no active destination |
| F23c | Deferred heatmap | no active destination, role/coverage Must retained |
| F24–26 | Not admitted | no active destination |
| F27–29 | Excluded | no active destination |
All17 Must and8 included slices represented, including crosscutting non-screen requirements;4 deferred preserved. 51 source UC IDs/259 ARQ source rows checked structurally, selected ARQ references resolve by ID; not an independent semantic audit, no claim all ARQ have individual screen mapping (many are build/domain/QA-only). R17 open. Exact screen count/layout deferred UX03/04 and later review.
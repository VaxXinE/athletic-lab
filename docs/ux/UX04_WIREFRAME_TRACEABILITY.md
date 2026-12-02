# UX04 — Wireframe traceability and structural review
2026-12-02; source 8efb2c0c20b46315b8cb12d4cbcf260e0a57fca8. Inherits exact context names, scopes, UC/F/selected ARQ references from UX02; journey coverage derived from UX03 forward crosswalk. All links are contextual evidence, not independent semantic acceptance. No new requirement/test IDs.

| Context | Scope | Existing UC | Existing F | UX03 journeys | Selected ARQ |
|---|---|---|---|---|---|
| boot | safe | UC01 | F13, F16, F17 | J01, J21 | ARQ-058, ARQ-094, ARQ-122, ARQ-142, ARQ-149 |
| locked | safe | UC02, UC03 | F13, F16 | J01, J18, J21 | ARQ-097, ARQ-098, ARQ-100, ARQ-101, ARQ-122, ARQ-126, ARQ-148 |
| recovery | safe | UC01, UC02, UC44, UC50 | F13, F14, F15, F16 | J01, J17, J19, J20, J21 | ARQ-067, ARQ-081, ARQ-084, ARQ-100, ARQ-102, ARQ-149, ARQ-257 |
| maintenance | safe | UC01, UC39, UC42, UC44, UC46, UC47 | F13, F14, F16 | J01, J16, J17, J19, J20, J21 | ARQ-071, ARQ-112, ARQ-113, ARQ-145, ARQ-150 |
| public-help | safe | UC50 | F15 | J01, J15, J19 | ARQ-142, ARQ-167 |
| setup-profile | bootstrap | UC04, UC05, UC06 | F01, F12 | J02 | ARQ-001, ARQ-002, ARQ-128 |
| setup-gear | bootstrap | UC04, UC07, UC12 | F02 | J02 | ARQ-005, ARQ-006, ARQ-008, ARQ-129 |
| setup-plan | bootstrap | UC04, UC09, UC13, UC15 | F04, F08 | J02 | ARQ-009, ARQ-010, ARQ-037, ARQ-128, ARQ-130 |
| home | private | UC08, UC09, UC10, UC19, UC37 | F01, F04, F05, F08, F09, F12, F14 | J03, J10, J21 | ARQ-123, ARQ-125, ARQ-130, ARQ-140, ARQ-156, ARQ-258 |
| readiness | private | UC06, UC09 | F01, F08, F09 | J02, J03, J08, J09, J11 | ARQ-002, ARQ-037, ARQ-136, ARQ-156, ARQ-165 |
| program | private | UC13, UC15 | F04 | J04 | ARQ-009, ARQ-010, ARQ-011, ARQ-130, ARQ-258 |
| plan-detail | private | UC09, UC12, UC13, UC14 | F02, F04, F06, F10 | J04 | ARQ-010, ARQ-011, ARQ-012, ARQ-047, ARQ-130 |
| cycle-review | private | UC15, UC14, UC27 | F04, F08 | J04 | ARQ-013, ARQ-049, ARQ-053, ARQ-157 |
| plan-edit | private | UC12, UC14, UC23 | F04, F05, F06, F08, F20a, F20b | J04, J10 | ARQ-012, ARQ-014, ARQ-025, ARQ-040, ARQ-042, ARQ-050, ARQ-255 |
| catalog | private | UC16 | F03, F06, F10 | J05 | ARQ-054, ARQ-168, ARQ-169, ARQ-176 |
| guide | private | UC17 | F03, F06, F10 | J05 | ARQ-022, ARQ-023, ARQ-135, ARQ-170, ARQ-175, ARQ-252 |
| sport-schedule | private | UC31, UC09 | F09, F10 | J11 | ARQ-027, ARQ-028, ARQ-029, ARQ-136, ARQ-192 |
| sport-log | private | UC32, UC31 | F09 | J11 | ARQ-026, ARQ-048, ARQ-136, ARQ-189, ARQ-190, ARQ-191 |
| train | private | UC09, UC18, UC19, UC24 | F04, F05, F07, F08 | J03 | ARQ-020, ARQ-123, ARQ-125, ARQ-156 |
| active | session | UC19, UC20, UC21, UC22, UC23, UC24, UC25, UC26 | F05, F06, F07, F08, F10, F23a | J03, J06, J07, J08, J21 | ARQ-015, ARQ-016, ARQ-019, ARQ-020, ARQ-062, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-141 |
| set-entry | session | UC20, UC21 | F05, F06, F23a | J06, J21 | ARQ-015, ARQ-016, ARQ-021, ARQ-057, ARQ-061, ARQ-063, ARQ-131, ARQ-132, ARQ-144 |
| rest | session | UC26 | F07, F21a | J07, J21 | ARQ-075, ARQ-139 |
| session-actions | session | UC22, UC23, UC24, UC25, UC06 | F05, F08, F10, F23a | J08 | ARQ-020, ARQ-041, ARQ-134, ARQ-141, ARQ-165 |
| summary | private | UC25, UC27, UC29, UC33, UC35 | F05, F08, F11 | J08, J10 | ARQ-017, ARQ-046, ARQ-062, ARQ-063, ARQ-137, ARQ-154 |
| decision-review | private | UC10, UC11, UC14, UC23, UC27, UC28, UC29, UC30 | F04, F08, F20a, F20b | J10 | ARQ-003, ARQ-038, ARQ-040, ARQ-045, ARQ-046, ARQ-072, ARQ-154, ARQ-155, ARQ-256 |
| progress | private | UC33 | F11, F18a, F23b | J12, J13 | ARQ-032, ARQ-033, ARQ-035, ARQ-137, ARQ-177, ARQ-184, ARQ-186 |
| metric-detail | private | UC33 | F11, F18a, F23b | J11, J12, J14 | ARQ-034, ARQ-181, ARQ-182, ARQ-183, ARQ-187, ARQ-188, ARQ-194, ARQ-206, ARQ-207 |
| history | private | UC33, UC35 | F11 | J12, J13 | ARQ-060, ARQ-061, ARQ-177, ARQ-194, ARQ-258 |
| history-detail | private | UC35 | F11, F13 | J12, J13 | ARQ-018, ARQ-061, ARQ-086, ARQ-158 |
| correct-actual | private | UC36 | F05, F11, F13 | J13 | ARQ-018, ARQ-056, ARQ-060, ARQ-091, ARQ-158, ARQ-195 |
| measurements | private | UC34, UC33 | F18b, F19 | J14 | ARQ-031, ARQ-138, ARQ-188, ARQ-193 |
| profile | private | UC05, UC06, UC11, UC48 | F01, F12 | J09 | ARQ-001, ARQ-002, ARQ-003, ARQ-163, ARQ-250 |
| equipment | private | UC07, UC12 | F02, F06 | J04, J09 | ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-024, ARQ-129 |
| goals | private | UC11, UC14 | F01, F04, F08, F20b | J09, J10 | ARQ-003, ARQ-014, ARQ-040, ARQ-042 |
| preferences | private | UC48, UC49 | F07, F12, F14, F21a | J07, J15 | ARQ-004, ARQ-139, ARQ-140, ARQ-163, ARQ-250 |
| backup | private | UC37, UC38, UC39, UC40 | F14, F16 | J16, J17 | ARQ-076, ARQ-077, ARQ-081, ARQ-110, ARQ-140, ARQ-146 |
| export | scoped | UC38, UC39 | F14, F16 | J16 | ARQ-099, ARQ-104, ARQ-106, ARQ-110, ARQ-115, ARQ-146, ARQ-164 |
| import | private | UC40 | F14 | J17 | ARQ-107, ARQ-115, ARQ-164 |
| restore-preview | scoped | UC41, UC42 | F13, F14, F16 | J17 | ARQ-078, ARQ-099, ARQ-109, ARQ-111, ARQ-112, ARQ-127, ARQ-147, ARQ-166 |
| security | private | UC43, UC44, UC03 | F13, F16 | J18, J19 | ARQ-097, ARQ-098, ARQ-099, ARQ-101, ARQ-102, ARQ-121 |
| key-rotation | scoped | UC44 | F13, F16 | J19 | ARQ-095, ARQ-096, ARQ-099, ARQ-102, ARQ-145 |
| data-management | private | UC45, UC46, UC47 | F13, F14, F16 | J20 | ARQ-068, ARQ-069, ARQ-070, ARQ-084, ARQ-114, ARQ-150 |
| deletion-preview | scoped | UC45, UC46 | F13, F16 | J20 | ARQ-068, ARQ-099, ARQ-113, ARQ-114, ARQ-121, ARQ-150, ARQ-257 |
| reset-confirm | scoped | UC47 | F13, F16 | J20 | ARQ-069, ARQ-099, ARQ-113, ARQ-150, ARQ-257 |
| help-credits | private | UC50 | F15, F17 | J15 | ARQ-104, ARQ-142, ARQ-167, ARQ-172, ARQ-242, ARQ-246 |

## Journey coverage
| Journey | Mapped wireframe contexts | Missing |
|---|---|---|
| J01 Bootstrap, lock, resume & safe help | boot, locked, recovery, maintenance, public-help | None |
| J02 First-use onboarding & resumable setup | setup-profile, setup-gear, setup-plan, readiness | None |
| J03 Daily preparation, start & resume | home, train, readiness, active | None |
| J04 Plan, schedule, cycle, equipment & substitutions | program, plan-detail, cycle-review, plan-edit, equipment | None |
| J05 Offline catalog & exact exercise guidance | catalog, guide | None |
| J06 Per-mode actual logging & durable confirmation | active, set-entry | None |
| J07 Rest timer & cue | rest, active, preferences | None |
| J08 Safety stop, partial finish, pause & summary | session-actions, readiness, active, summary | None |
| J09 Profile, goals, priorities & factual changes | profile, goals, equipment, readiness | None |
| J10 Adaptive recommendation, approval & application | decision-review, summary, home, plan-edit, goals | None |
| J11 Volleyball schedule, recovery & actual exposure | sport-schedule, sport-log, readiness, metric-detail | None |
| J12 Progress, comparable reports & history | progress, metric-detail, history, history-detail | None |
| J13 Historical actual correction | history-detail, correct-actual, history, progress | None |
| J14 Optional manual measurements | measurements, metric-detail | None |
| J15 Preferences, reminders, offline support | preferences, help-credits, public-help | None |
| J16 Create and verify portable backup | backup, export, maintenance | None |
| J17 Restore preview & replace activation | backup, import, restore-preview, maintenance, recovery | None |
| J18 App lock & native authorization | security, locked | None |
| J19 Key protection maintenance & eligible recovery | key-rotation, security, maintenance, recovery, public-help | None |
| J20 Selective deletion & full reset | data-management, deletion-preview, reset-confirm, maintenance, recovery | None |
| J21 Cross-journey interruption, uncertain writes & resume | boot, locked, recovery, maintenance, active, set-entry, rest, home | None |

## Verification
Structural review generated from pinned source tables: 45 unique context keys, 45 sketches, 21 journey rows; all journey contexts checked against atlas. UC51 CSV remains deferred and absent as an active control. Internal UCs remain traceable through inherited context rather than inventing screens. No user test, accessibility measurement, render QA, independent R17 signoff or runtime validation. 950 planned checks unchanged, 0 executed product tests. EG01/02 not passed, EG03 not ready, 20 TF/14 EB/10 DD/6 EC/R17 open; both providers HOLD. UX05 awaits separate owner review and permission.

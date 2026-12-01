# Legacy requirement refinement — Phase I
R17 remains open. Historical ranges have no reliable individual original definition. Keep original 164 detailed IDs, 20 groups, 389 tests and 116 rules intact; no invented original mapping. The following 20 refinement work packages are stable new planning IDs (RF), not replacement requirements or completed decomposition. Each must be split into atomic derived requirements with unique derived IDs (e.g. ARQ-001 onward), explicit priority and acceptance oracle, using actual historical source and approved precedence. Owner review before implementation; trace to source group, detailed IDs, existing test(s), new missing tests and relevant ADR. Preserve optionality (health inputs, Should reports/CSV/reminders); no silent scope expansion. Phase II starts domain groups; III storage; IV backup/security; V UX; VI analytics/content; VII release NFR; VIII verify closure.
| Work package | Legacy group | Retained scope | Feature | Existing test links | Reconciliation tests |
|---|---|---|---|---|---|
| RF-001 | FR-001–010 | Profile, goals, constraints, optional data, display preferences | F01,F12 | TC-001,GT-003,ST-035,PT-018 | AT-001,AT-002 |
| RF-002 | FR-011–018 | Inventory, capacity, plate allocation, alternatives | F02 | TC-004,TC-010,DT-034,DT-035,KT-008 | AT-003 |
| RF-003 | FR-019–030 | Plan, reschedule, substitute, cycle, time, deload; editor optional | F04,F20 | TC-012,TC-021,DT-031,DT-033,DT-051,DT-052 | AT-004 |
| RF-004 | FR-031–050 | Workout, actuals, form, skip/partial, correction and guide | F05,F07,F23 | TC-002,TC-003,TC-006,DT-009,LT-005,LT-007 | AT-005,AT-006 |
| RF-005 | FR-051–059 | Push-up board variants, metrics, technique, regression | F06 | TC-013,GT-013,DT-039,DT-040 | AT-007 |
| RF-006 | FR-060–071 | Volleyball, conditioning, match, gated jumps; optional jump measurement | F09,F10,F19 | TC-011,DT-041,DT-043,DT-046,DT-049 | AT-008 |
| RF-007 | FR-072–085 | History/metrics/coverage; optional PR, measures, advanced reports | F11,F18,F23 | TC-022,DT-003,DT-012,DT-064,PT-032 | AT-009 |
| RF-008 | FR-086–095 | Timer, adjust, pause, notification permission, reminders | F07,F14,F21 | TC-019,TC-020,LT-026,LT-031 | AT-010 |
| RF-009 | UX-001–014 | Start <=3 interactions, touch targets, drafts, Indonesian, accessibility, error states | F12 | PT-018,PT-047,ST-046 | AT-011,AT-012 |
| RF-010 | OFF-001–012 | Offline first launch, bundled features, no network dependencies/telemetry | F03,F17 | TC-001,TC-024,GT-020,ST-022,ST-023 | AT-013 |
| RF-011 | DATA-001–015 | Stable IDs, actual/target, transaction, migration, null and timestamps | F13 | TC-002,TC-003,LT-003,LT-004,LT-006,LT-010 | AT-014 |
| RF-012 | BK-001–014 | Encrypted backup, validation, verification, replace/restore, optional CSV | F14,F22 | TC-014,TC-015,TC-016,TC-017,LT-018,LT-022 | AT-015 |
| RF-013 | SEC-001–018 | Privacy, key protection, app lock, signing, permissions and secure import | F16,F17 | ST-001,ST-002,ST-011,ST-014,ST-017,ST-024,ST-032 | AT-016 |
| RF-014 | NFR-001–018 | Performance, capacity, durability, offline, parity, accessibility and maintainability | F12,F13,F14,F17 | TC-023,PT-017,PT-018,PT-046 | AT-017,AT-018 |
| RF-015 | TIG-001–012 | Human authority, deterministic explainable local safety-first adaptation | F08 | GT-011,GT-018,GT-020,GT-026,GT-027 | AT-019 |
| RF-016 | GOV-001–006 | Authority, approval, batch, override and safety | F08 | GT-009,GT-010,GT-011,GT-019,GT-027 | AT-019 |
| RF-017 | GOV-007–012 | Explanation, versions, sufficiency, comparability and expiry | F08,F11 | GT-003,GT-008,GT-014,GT-018,GT-025,GT-028 | AT-020 |
| RF-018 | GOV-013–018 | Equipment, asymmetry, sport, recovery, board, cycle | F02,F04,F06,F09 | GT-004,GT-006,GT-007,GT-013,GT-016,GT-022 | AT-008 |
| RF-019 | GOV-019–024 | Plateau, volume, phase, evidence and conflict restrictions | F04,F08,F10 | DT-024,DT-025,DT-027,DT-051,DT-054,DT-057 | AT-021 |
| RF-020 | GOV-025–028 | No self-rewrite, factual correction, offline | F08,F13,F17 | GT-017,GT-020,GT-021,ST-029 | AT-022 |
Acceptance for R17: every group decomposed to unambiguous behavior, crosswalk reviewed, all Must/Should/conditional distinctions preserved, one or more meaningful test oracles per derived requirement; no claim individual historical IDs reconstructed. Phase II: domain portions RF-001–007 and RF-015–020 decomposed into ARQ-001–057 (DOMAIN_REQUIREMENTS.md). RF-008–014 and cross-domain details remain pending; R17 open. No historical individual-ID reconstruction.

Phase III: persistence portions RF-008/011/012/013/014 refined in PERSISTENCE_REQUIREMENTS.md (ARQ-058–093). RF-009/010 and remaining native/security/UX/NFR/cross-domain refinement open; no individual legacy ID reconstruction. R17 remains open.

Phase IV: security portions RF-010/011/012/013/014 refined in NATIVE_SECURITY_REQUIREMENTS.md (ARQ-094–121); RF-009 and remaining cross-domain/NFR/UX details open. R17 remains open.

Phase V: RF-009 UX and cross-domain application portions refined in APPLICATION_REQUIREMENTS.md (ARQ-122–ARQ-167). Remaining content/analytics/performance/release and final grouped coverage review open; R17 remains open.

Phase VI: content, metrics and performance portions refined in CONTENT_ANALYTICS_REQUIREMENTS.md (ARQ-168–ARQ-209). Remaining release/NFR and final coverage review open; R17 remains open.

Phase VII: release, testing, security and NFR verification portions refined in RELEASE_VERIFICATION_REQUIREMENTS.md (ARQ-210–ARQ-249). R17 remains open until Phase VIII group-level reconciliation and review; no original individual IDs reconstructed.

Phase VIII: [master atomic trace](MASTER_ATOMIC_TRACEABILITY_MATRIX.md), ARQ-250–259 added, 259 derived requirements across all 20 RF groups with 950 cumulative planned checks. R17 remains open pending semantic coverage/priority and owner/QA review; no individual legacy reconstruction or test execution.

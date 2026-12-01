# Master traceability matrix — v0.8

Pinned audit baseline df6b1316d91770d920fcca67bdbb4574df092709. All tests planned, no execution. 164 explicit detailed requirement IDs from TD/KB/DL/SP/PS, 20 legacy grouped rows (not 20 individual old requirements), 389 scenario IDs after AT additions; 10 release gates separately. Do not sum expanded legacy ranges as individually defined requirements: v0.1/v0.2.1 repo stores grouped descriptions only. Individual decomposition remains architecture requirements refinement with stable new derived IDs, owner review and crosswalk; do not invent original meanings. All later IDs and older test IDs retained. Trace is a planning link, not full test sufficiency or proof. Requirement source is the linked domain register; evidence family is context only, exact rule-to-source trace in RULE_EVIDENCE_CROSSWALK.md. Release gates listed as primary, all other applicable gates still apply.

## Explicit requirements
| Requirement | Description | Priority | Feature | Decision / evidence context | Planned scenarios | Source / primary gate |
|---|---|---|---|---|---|---|
| TD-001 | Stable family/variant/version and aliases; comparable history | Must | F03 | DC-003; E01–E22; E-P01–05 | DT-001, DT-002 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-002 | Hierarchical muscle groups and unique-set rollups | Must | F11 | DC-003; E01–E22; E-P01–05 | DT-003 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-003 | Explicit primary/secondary/stabilizer/unknown roles | Must | F11 | DC-003; E01–E22; E-P01–05 | DT-004 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-004 | Movement pattern coverage and honest gaps | Must | F03 | DC-003; E01–E22; E-P01–05 | DT-005 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-005 | Exercise metadata, safety, equipment, instructions, provenance and review status | Must | F03 | DC-003; E01–E22; E-P01–05 | DT-006 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-006 | Dynamic per-mode prescription/actual fields and canonical units | Must | F05 | DC-003; E01–E22; E-P01–05 | DT-007, DT-008 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-007 | Unilateral side-level records, partial and skipped states | Must | F05 | DC-003; E01–E22; E-P01–05 | DT-009, DT-010 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-008 | Direct/indirect/stabilizer/conditioning distinct; warm-up exclusion | Must | F11 | DC-003; E01–E22; E-P01–05 | DT-011, DT-012, DT-064, AT-024 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-009 | Mode-specific metric calculation; no mixed units | Must | F11 | DC-003; E01–E22; E-P01–05 | DT-013, DT-014, DT-015 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-010 | Calendar/rolling week windows with stored local day | Must | F11 | DC-003; E01–E22; E-P01–05 | DT-016 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-011 | Configurable per-variant reps, RIR, rest and purpose | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-017 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-012 | Phase-aware double progression and D2 eligibility for L1 proposed | Must | F08 | DC-003; E01–E22; E-P01–05 | DT-018, DT-019, DT-020, DT-062, AT-019 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-013 | No automatic load/volume/variant increase; approval/revalidate | Must | F08 | DC-003; E01–E22; E-P01–05 | DT-021, DT-023, DT-063 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-014 | Cumulative dose budget, no simultaneous load/set escalation | Must | F08 | DC-003; E01–E22; E-P01–05 | DT-024, DT-025, DT-026, AT-021 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-015 | Recovery-aware deload and plateau suggestions (plateau Should) | Must (plateau Should) | F08 | DC-003; E01–E22; E-P01–05 | DT-027, DT-028, DT-029 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-016 | Time estimation incl. unilateral/rest/setup and safe prioritization | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-030, DT-031, DT-032, AT-024 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-017 | Scheduling conflict/missed session handling | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-033 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-018 | Equipment feasibility incl. shared inventory and dynamic suitability | Must | F02 | DC-003; E01–E22; E-P01–05 | DT-022, DT-034, DT-035 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-019 | Explainable substitute with hard filtering and new baseline | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-036, DT-037, DT-038 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-020 | Push-up board variant, height/grip and no fictitious external load | Must | F06 | DC-003; E01–E22; E-P01–05 | DT-039, DT-040 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-021 | Sport exposure separate, unknown handling, session RPE | Must | F09 | DC-003; E01–E22; E-P01–05 | DT-041, DT-042 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-022 | Match windows, boundary and unknown-time rules | Must | F09 | DC-003; E01–E22; E-P01–05 | DT-043, DT-044, DT-045 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-023 | Skill-gated low-volume plyometric progression with approval | Must | F10 | DC-003; E01–E22; E-P01–05 | DT-046, DT-047, DT-048, DT-049 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-024 | Shoulder/knee/ankle conditioning, not medical therapy | Must | F09 | DC-003; E01–E22; E-P01–05 | DT-050 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-025 | Phase transition review, not automatic calendar promotion | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-051 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-026 | Repeat/maintain/deload/new-cycle proposal after week 12 | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-052 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-027 | Reassessment after absence; no make-up workload | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-053 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-028 | Evidence mapping, versioned rules, license and content review | Must | F03 | DC-003; E01–E22; E-P01–05 | DT-054, DT-055, AT-027 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-029 | Immutable target snapshots and factual corrections | Must | F13 | DC-003; E01–E22; E-P01–05 | DT-056 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-030 | Deterministic safe fallback and reason codes | Must | F08 | DC-003; E01–E22; E-P01–05 | DT-057, DT-061 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-031 | Offline core operation and no personal data in public repo | Must | F17 | DC-003; E01–E22; E-P01–05 | DT-058 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| TD-032 | Program seed time/load/volume validation before approval | Must | F04 | DC-003; E01–E22; E-P01–05 | DT-059, DT-060, AT-023 | [TD](TRAINING_DOMAIN_PROGRAM_GOVERNANCE.md); G03 |
| KB-001 | >=60 candidates; reviewed count tracked separately | Must | F03 | DC-004; K01–K05; E-P05 | KT-001, KT-002 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-002 | Stable IDs, family/variant/version and aliases | Must | F03 | DC-004; K01–K05; E-P05 | KT-003 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-003 | Pattern, purpose, joint action and muscle roles | Must | F03 | DC-004; K01–K05; E-P05 | KT-005, KT-006 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-004 | Equipment, space, skill and prerequisites | Must | F03 | DC-004; K01–K05; E-P05 | KT-007, KT-008, KT-009, KT-040 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-005 | Mode-specific dose and actual fields | Must | F05 | DC-004; K01–K05; E-P05 | KT-010, KT-011 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-006 | Indonesian cues, errors and safety | Must | F03 | DC-004; K01–K05; E-P05 | KT-012 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-007 | Typed guarded relationships | Must | F03 | DC-004; K01–K05; E-P05 | KT-014, KT-015, KT-016 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-008 | New baseline when variant changes | Must | F08 | DC-004; K01–K05; E-P05 | KT-004, KT-017 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-009 | Honest gaps and unknown states | Must | F03 | DC-004; K01–K05; E-P05 | KT-018 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-010 | Review lifecycle, quarantine, history | Must | F03 | DC-004; K01–K05; E-P05 | KT-019, KT-020 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-011 | Evidence traceability and claim scope | Must | F03 | DC-004; K01–K05; E-P05 | KT-021, AT-027 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-012 | Original-first media, item rights manifest | Must | F03 | DC-004; K01–K05; E-P05 | KT-022, KT-024, KT-025, KT-033 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-013 | Static offline guide and accessible fallback | Must | F03 | DC-004; K01–K05; E-P05 | KT-026, KT-027, KT-028 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-014 | Asset integrity and format validation | Must | F03 | DC-004; K01–K05; E-P05 | KT-029, KT-030, KT-032 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-015 | No remote assets or executable content | Must | F17 | DC-004; K01–K05; E-P05 | KT-031 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-016 | Offline credits/licenses | Must | F15 | DC-004; K01–K05; E-P05 | KT-023 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-017 | Media budget and device quality review | Must | F03 | DC-004; K01–K05; E-P05 | KT-034 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-018 | No forced or unsafe substitution | Must | F08 | DC-004; K01–K05; E-P05 | KT-013, KT-039 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-019 | Seed mapped to approved catalog versions | Must | F04 | DC-004; K01–K05; E-P05 | KT-035, AT-023 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-020 | Content updates preserve history | Must | F13 | DC-004; K01–K05; E-P05 | KT-036 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-021 | Search by alias, equipment, muscle, purpose, skill | Must | F03 | DC-004; K01–K05; E-P05 | KT-037 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| KB-022 | Public repo no personal data/unlicensed media | Must | F15 | DC-004; K01–K05; E-P05 | KT-038 | [KB](EXERCISE_KNOWLEDGE_GOVERNANCE.md); G03 |
| DL-001 | Private authoritative store; single writer | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-001 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-002 | Minimize data; zero automatic outbound traffic | Must | F17 | DC-005; DR-01–15; DL-P01–04 | LT-002 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-003 | Stable logical IDs, canonical units, null/zero/N/A | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-003 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-004 | UTC/local day/zone and revision order | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-004 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-005 | Separate prescriptions, actual revisions and decisions | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-005 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-006 | Atomic idempotent set and timer commit | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-006, LT-035, LT-036 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-007 | Draft/partial/skipped/resume | Must | F05 | DC-005; DR-01–15; DL-P01–04 | LT-007, LT-037 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-008 | Explicit storage failure and retry | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-008, LT-038 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-009 | FK, constraints and domain invariants | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-009, LT-039 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-010 | Independent versions and forward migration | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-010, LT-040 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-011 | Protected rollback before maintenance | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-011, LT-041, LT-062 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-012 | Recovery mode, no destructive fallback | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-012, LT-042 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-013 | Selective deletion and dependency preview | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-013 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-014 | Purge deleted personal data from revisions/cache/snapshots | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-014, AT-025 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-015 | Explicit reset and key cleanup | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-015, LT-063 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-016 | Deleted safety evidence requires reassessment | Must | F08 | DC-005; DR-01–15; DL-P01–04 | LT-016, AT-025 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-017 | User-controlled history and bounded diagnostics/staging | Must | F13 | DC-005; DR-01–15; DL-P01–04 | LT-017, LT-064 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-018 | Versioned portable encrypted logical backup | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-018 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-019 | Consistent snapshot and portable passphrase AEAD | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-019, LT-043, LT-061 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-020 | Bounded hostile import validation | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-020, LT-044, LT-045, LT-046, LT-047, LT-048, LT-049 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-021 | Nonmutating preview and explicit replace | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-021, LT-050 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-022 | Atomic activation and restart recovery | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-022, LT-051, LT-052 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-023 | Cross-platform and historic variant restore | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-023, LT-053, LT-054 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-024 | Revalidate restored future targets | Must | F08 | DC-005; DR-01–15; DL-P01–04 | LT-024, LT-065 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-025 | OS backup exclusions and device key separation | Must | F16 | DC-005; DR-01–15; DL-P01–04 | LT-025, LT-055 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-026 | Backup receipt, age and reminders | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-026, LT-056, LT-057, AT-026 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-027 | Independent copies and user control | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-027, LT-058 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-028 | Optional safe CSV export (Should) | Should | F22 | DC-005; DR-01–15; DL-P01–04 | LT-028, LT-059 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-029 | Capacity and recovery performance | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-029 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-030 | Redacted diagnostics and public repo privacy | Must | F15 | DC-005; DR-01–15; DL-P01–04 | LT-030 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-031 | Timer reconstruction and clock anomalies | Must | F07 | DC-005; DR-01–15; DL-P01–04 | LT-031, LT-060 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-032 | Exclusive maintenance, cancellation and stale preview | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-032 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-033 | Accessible status and recovery instructions | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-033, LT-066 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| DL-034 | Replace-only restore, repeat import | Must | F14 | DC-005; DR-01–15; DL-P01–04 | LT-034 | [DL](DATA_LIFECYCLE_GOVERNANCE.md); G04 |
| SP-001 | STORAGE: Encrypt all sensitive persisted data, including DB, journal/WAL, staging and rollback | Must | F13 | DC-006; SRF-01–25; MASVS mapping | ST-001, ST-047 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-002 | STORAGE: Exclude private data from OS backups and transfer; verify actual platform behavior | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-002, ST-048 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-003 | STORAGE: Redact logs, crash reports, diagnostic exports and preferences | Must | F15 | DC-006; SRF-01–25; MASVS mapping | ST-003 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-004 | CRYPTO: Device-specific random 256-bit database data key, protected by OS key service | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-004, ST-049 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-005 | CRYPTO: Separate DB, wrapping, portable backup and release signing keys | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-005 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-006 | CRYPTO: Evaluate encrypted SQLite integration and prove actual encryption is active | Must | F13 | DC-006; SRF-01–25; MASVS mapping | ST-006 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-007 | CRYPTO: Versioned key metadata and recoverable rotation | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-007, ST-050 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-008 | CRYPTO: Missing/invalidated keys fail closed without silent data deletion | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-008, ST-051, AT-016 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-009 | CRYPTO: Use reviewed primitives and bounded approved parameters | Must | F14 | DC-006; SRF-01–25; MASVS mapping | ST-009, ST-052 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-010 | CRYPTO: Fresh salt/nonce and exact authenticated header; no plaintext on failure | Must | F14 | DC-006; SRF-01–25; MASVS mapping | ST-010, ST-053 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-011 | AUTH: Use native OS authentication for optional app lock; no app-stored biometric template or PIN | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-011, ST-054 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-012 | AUTH: Separate app lock session from device key availability; deny service operations while locked | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-012, ST-055 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-013 | AUTH: Relock on cold start, OS lock and configured background timeout; obscure recents | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-013, ST-056 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-014 | AUTH: Require fresh step-up for restore replace, full reset, export sensitive data, disable lock and key rotation | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-014, ST-057, ST-058, AT-015, AT-026 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-015 | AUTH: Authentication cannot override domain safety or erase history automatically | Must | F08 | DC-006; SRF-01–25; MASVS mapping | ST-015 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-016 | AUTH: Biometric enrollment/passcode changes and fallback do not silently discard database | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-016, ST-059 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-017 | PLATFORM: Minimize permissions and exported components; allowlist entry points | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-017, ST-060 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-018 | PLATFORM: Treat external intents/URLs/file provider input as untrusted | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-018 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-019 | PLATFORM: Use narrow file picker grants and private staging; prevent path traversal/TOCTOU | Must | F14 | DC-006; SRF-01–25; MASVS mapping | ST-019 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-020 | PLATFORM: Avoid sensitive screenshots/recents/clipboard/notifications where platform supports | Must | F16 | DC-006; SRF-01–25; MASVS mapping | ST-020, ST-061 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-021 | PLATFORM: No embedded WebView/remote content or external script execution in V1 | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-021 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-022 | NETWORK: Zero app-initiated network runtime including SDKs, analytics, DNS or update polling | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-022, ST-062 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-023 | NETWORK: No hidden cloud sync/remote config/auth; external provider user choice explicitly warned | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-023 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-024 | CODE: Authenticate backup before parser; strict versioned logical schema and bounds | Must | F14 | DC-006; SRF-01–25; MASVS mapping | ST-024, ST-063 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-025 | CODE: Validate imported records even if authenticated; never import arbitrary SQL/DB/code | Must | F14 | DC-006; SRF-01–25; MASVS mapping | ST-025, ST-064 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-026 | CODE: Parameterize SQL and validate canonical units/IDs at service boundary | Must | F13 | DC-006; SRF-01–25; MASVS mapping | ST-026 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-027 | CODE: Exclusive maintenance and stale preview detection; atomic restore | Must | F14 | DC-006; SRF-01–25; MASVS mapping | ST-027, ST-065 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-028 | CODE: Bound parser/crypto/storage resources and cancellation; fuzz | Must | F14 | DC-006; SRF-01–25; MASVS mapping | ST-028, ST-066 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-029 | CODE: Version and validate bundled catalog and policy; no executable content imports | Must | F08 | DC-006; SRF-01–25; MASVS mapping | ST-029, ST-067, AT-022 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-030 | CODE: Pin dependencies, audit transitive/native artifacts and licenses | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-030 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-031 | CODE: No debug/test secrets, debug bridges or unnecessary logs in release | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-031 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-032 | RESILIENCE: Signed authentic releases, verify signer and artifact digest | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-032 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-033 | RESILIENCE: Document root/jailbreak and tampering limitations; local signals non-authoritative | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-033 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-034 | RESILIENCE: Keep safety/approval checks in domain/service layer; reject stale approvals | Must | F08 | DC-006; SRF-01–25; MASVS mapping | ST-034, ST-068 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-035 | PRIVACY: Collect only necessary fields; optional sensitive fields and no device fingerprinting | Must | F15 | DC-006; SRF-01–25; MASVS mapping | ST-035 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-036 | PRIVACY: Selective deletion removes dependent personal copies; full reset cleans keys and files | Must | F13 | DC-006; SRF-01–25; MASVS mapping | ST-036, ST-069, AT-025 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-037 | PRIVACY: Offline clear privacy notice and meaningful export/restore confirmation | Must | F15 | DC-006; SRF-01–25; MASVS mapping | ST-037, ST-070 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-038 | PRIVACY: No third-party tracking, ads, remote crash SDK or silent external sharing | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-038 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-039 | SUPPLY: Least-privilege GitHub access, MFA and repository review gate | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-039, ST-071 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-040 | SUPPLY: Pin CI actions full SHA, restrict untrusted PR execution and secrets | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-040, ST-072 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-041 | SUPPLY: Generate SBOM, artifact digest and build provenance tied to reviewed source | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-041, ST-073 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-042 | SUPPLY: Separate signing credentials from source and untrusted build jobs; verify recovery | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-042, ST-074 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-043 | SUPPLY: Release signing and distribution platform requirements | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-043, ST-075 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-044 | SUPPLY: Vulnerability disclosure and incident response without private data | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-044, ST-076 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-045 | SUPPLY: No unapproved privileged repository changes or production release | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-045 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-046 | PRIVACY: Verify app lock and deletion behavior with accessibility and interrupted flows | Must | F12 | DC-006; SRF-01–25; MASVS mapping | ST-046, ST-077 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-047 | CODE: Supported OS and security patch policy; minimum OS/API matrix with outdated-device warning and recovery path | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-078 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| SP-048 | CODE: Manual authentic update process, local compatibility holds and explicit offline enforced-update gap | Must | F17 | DC-006; SRF-01–25; MASVS mapping | ST-079, ST-080 | [SP](SECURITY_PRIVACY_GOVERNANCE.md); G05 |
| PS-001 | Scope precedence | Must | F04 | DC-007; RR-01–21; product constraints | PT-001, PT-029 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-002 | Mandatory feature trace | Must | F17 | DC-007; RR-01–21; product constraints | PT-002, PT-030 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-003 | Optional feature deferral | Must | F17 | DC-007; RR-01–21; product constraints | PT-003, PT-031 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-004 | Cross-platform parity | Must | F17 | DC-007; RR-01–21; product constraints | PT-004, PT-032 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-005 | OS/native compatibility | Must | F17 | DC-007; RR-01–21; product constraints | PT-005, PT-033 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-006 | Private owner device/build feasibility | Must | F17 | DC-007; RR-01–21; product constraints | PT-006 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-007 | Android distribution | Must | F17 | DC-007; RR-01–21; product constraints | PT-007, PT-034 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-008 | iOS distribution/expiry | Must | F17 | DC-007; RR-01–21; product constraints | PT-008, PT-035, PT-036 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-009 | Identity and signing | Must | F17 | DC-007; RR-01–21; product constraints | PT-009 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-010 | Store-specific gates | Conditional (store route) | F17 | DC-007; RR-01–21; product constraints | PT-010, PT-037, PT-038 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-011 | Independent versioning | Must | F13 | DC-007; RR-01–21; product constraints | PT-011, PT-039 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-012 | Controlled promotion | Must | F17 | DC-007; RR-01–21; product constraints | PT-012, PT-040, AT-028 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-013 | Reviewed catalog/media | Must | F03 | DC-007; RR-01–21; product constraints | PT-013, PT-041, PT-042, AT-023 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-014 | Safety/approval gate | Must | F08 | DC-007; RR-01–21; product constraints | PT-014, PT-043 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-015 | Durability and recovery gate | Must | F14 | DC-007; RR-01–21; product constraints | PT-015, PT-044 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-016 | Privacy/security gate | Must | F16 | DC-007; RR-01–21; product constraints | PT-016, PT-045 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-017 | Performance/capacity | Must | F17 | DC-007; RR-01–21; product constraints | PT-017, PT-046 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-018 | Accessibility/usability | Must | F12 | DC-007; RR-01–21; product constraints | PT-018, PT-047 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-019 | License/rights | Must | F15 | DC-007; RR-01–21; product constraints | PT-019, PT-048 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-020 | Privacy/legal review | Must | F15 | DC-007; RR-01–21; product constraints | PT-020, PT-049 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-021 | Manual update/support | Must | F17 | DC-007; RR-01–21; product constraints | PT-021, PT-050 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-022 | Supply-chain/release evidence | Must | F17 | DC-007; RR-01–21; product constraints | PT-022, PT-051 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-023 | Incident handling | Must | F17 | DC-007; RR-01–21; product constraints | PT-023, PT-052 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-024 | Cost/feasibility | Must | F17 | DC-007; RR-01–21; product constraints | PT-024, PT-053 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-025 | Public repo privacy | Must | F15 | DC-007; RR-01–21; product constraints | PT-025 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-026 | Sunset/data access | Must | F14 | DC-007; RR-01–21; product constraints | PT-026, PT-054 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-027 | Release QA traceability | Must | F17 | DC-007; RR-01–21; product constraints | PT-027, PT-055, AT-028 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |
| PS-028 | Change control | Must | F17 | DC-007; RR-01–21; product constraints | PT-028, PT-056 | [PS](PRODUCT_SCOPE_RELEASE_STRATEGY.md); G02/G08/G09 |

## Legacy ranges (group-level only)
| Original range | Scope retained | Feature | Decision | Existing scenarios | Added scenarios |
|---|---|---|---|---|---|
| FR-001–010 | Profile, goals, constraints, optional data, display preferences | F01,F12 | DC-001 | TC-001,GT-003,ST-035,PT-018 | AT-001,AT-002 |
| FR-011–018 | Inventory, capacity, plate allocation, alternatives | F02 | DC-003 | TC-004,TC-010,DT-034,DT-035,KT-008 | AT-003 |
| FR-019–030 | Plan, reschedule, substitute, cycle, time, deload; editor optional | F04,F20 | DC-003 | TC-012,TC-021,DT-031,DT-033,DT-051,DT-052 | AT-004 |
| FR-031–050 | Workout, actuals, form, skip/partial, correction and guide | F05,F07,F23 | DC-001,DC-005 | TC-002,TC-003,TC-006,DT-009,LT-005,LT-007 | AT-005,AT-006 |
| FR-051–059 | Push-up board variants, metrics, technique, regression | F06 | DC-003 | TC-013,GT-013,DT-039,DT-040 | AT-007 |
| FR-060–071 | Volleyball, conditioning, match, gated jumps; optional jump measurement | F09,F10,F19 | DC-003 | TC-011,DT-041,DT-043,DT-046,DT-049 | AT-008 |
| FR-072–085 | History/metrics/coverage; optional PR, measures, advanced reports | F11,F18,F23 | DC-003,DC-007 | TC-022,DT-003,DT-012,DT-064,PT-032 | AT-009 |
| FR-086–095 | Timer, adjust, pause, notification permission, reminders | F07,F14,F21 | DC-005,DC-007 | TC-019,TC-020,LT-026,LT-031 | AT-010 |
| UX-001–014 | Start <=3 interactions, touch targets, drafts, Indonesian, accessibility, error states | F12 | DC-007 | PT-018,PT-047,ST-046 | AT-011,AT-012 |
| OFF-001–012 | Offline first launch, bundled features, no network dependencies/telemetry | F03,F17 | Platform/runtime | TC-001,TC-024,GT-020,ST-022,ST-023 | AT-013 |
| DATA-001–015 | Stable IDs, actual/target, transaction, migration, null and timestamps | F13 | DC-005 | TC-002,TC-003,LT-003,LT-004,LT-006,LT-010 | AT-014 |
| BK-001–014 | Encrypted backup, validation, verification, replace/restore, optional CSV | F14,F22 | DC-005 | TC-014,TC-015,TC-016,TC-017,LT-018,LT-022 | AT-015 |
| SEC-001–018 | Privacy, key protection, app lock, signing, permissions and secure import | F16,F17 | DC-006 | ST-001,ST-002,ST-011,ST-014,ST-017,ST-024,ST-032 | AT-016 |
| NFR-001–018 | Performance, capacity, durability, offline, parity, accessibility and maintainability | F12,F13,F14,F17 | DC-007 | TC-023,PT-017,PT-018,PT-046 | AT-017,AT-018 |
| TIG-001–012 | Human authority, deterministic explainable local safety-first adaptation | F08 | DC-001,DC-002 | GT-011,GT-018,GT-020,GT-026,GT-027 | AT-019 |
| GOV-001–006 | Authority, approval, batch, override and safety | F08 | DC-002 | GT-009,GT-010,GT-011,GT-019,GT-027 | AT-019 |
| GOV-007–012 | Explanation, versions, sufficiency, comparability and expiry | F08,F11 | DC-001,DC-002 | GT-003,GT-008,GT-014,GT-018,GT-025,GT-028 | AT-020 |
| GOV-013–018 | Equipment, asymmetry, sport, recovery, board, cycle | F02,F04,F06,F09 | DC-003 | GT-004,GT-006,GT-007,GT-013,GT-016,GT-022 | AT-008 |
| GOV-019–024 | Plateau, volume, phase, evidence and conflict restrictions | F04,F08,F10 | DC-003 | DT-024,DT-025,DT-027,DT-051,DT-054,DT-057 | AT-021 |
| GOV-025–028 | No self-rewrite, factual correction, offline | F08,F13,F17 | DC-001,DC-005 | GT-017,GT-020,GT-021,ST-029 | AT-022 |

FR/UX/OFF/DATA/BK/SEC/NFR source: [historical PRD](PRD.md); TIG/GOV source: [intelligence governance](TRAINING_INTELLIGENCE_GOVERNANCE.md). FR and NFR rows include mixed priority according to v0.7 feature register; preserve optionality of actual health disclosure, workout reminders and Should features. No release-ready claim from traceability. All TC/GT and later cases retained in the following reverse index.

## Reverse QA index
| Test | Source | Declared trace (legacy rows use crosswalk, not invented IDs) |
|---|---|---|
| DT-001 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-001 |
| DT-002 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-001,TBR-003 |
| DT-003 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-002,TBR-004 |
| DT-004 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-003 |
| DT-005 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-004 |
| DT-006 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-005,TBR-029 |
| DT-007 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-006 |
| DT-008 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-006 |
| DT-009 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-007 |
| DT-010 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-007 |
| DT-011 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-008 |
| DT-012 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-008 |
| DT-013 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-009 |
| DT-014 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-009 |
| DT-015 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-009 |
| DT-016 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-010 |
| DT-017 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-011 |
| DT-018 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-012 |
| DT-019 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-012 |
| DT-020 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-012 |
| DT-021 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-013 |
| DT-022 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-018 |
| DT-023 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-013 |
| DT-024 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-014 |
| DT-025 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-014 |
| DT-026 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-014 |
| DT-027 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-015 |
| DT-028 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-015 |
| DT-029 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-015 |
| DT-030 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-016 |
| DT-031 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-016 |
| DT-032 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-016 |
| DT-033 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-017 |
| DT-034 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-018 |
| DT-035 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-018 |
| DT-036 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-019 |
| DT-037 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-019 |
| DT-038 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-019 |
| DT-039 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-020 |
| DT-040 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-020 |
| DT-041 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-021 |
| DT-042 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-021 |
| DT-043 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-022 |
| DT-044 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-022 |
| DT-045 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-022 |
| DT-046 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-023 |
| DT-047 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-023 |
| DT-048 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-023 |
| DT-049 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-023 |
| DT-050 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-024 |
| DT-051 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-025 |
| DT-052 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-026 |
| DT-053 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-027 |
| DT-054 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-028 |
| DT-055 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-028 |
| DT-056 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-029 |
| DT-057 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-030 |
| DT-058 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-031 |
| DT-059 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-032 |
| DT-060 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-032 |
| DT-061 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-030 |
| DT-062 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-012 |
| DT-063 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-013 |
| DT-064 | [TRAINING_DOMAIN_ACCEPTANCE](../qa/TRAINING_DOMAIN_ACCEPTANCE.md) | TD-008 |
| KT-001 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-001 |
| KT-002 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-001 |
| KT-003 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-002 |
| KT-004 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-008 |
| KT-005 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-003 |
| KT-006 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-003 |
| KT-007 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-004 |
| KT-008 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-004 |
| KT-009 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-004 |
| KT-010 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-005 |
| KT-011 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-005 |
| KT-012 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-006 |
| KT-013 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-018 |
| KT-014 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-007 |
| KT-015 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-007 |
| KT-016 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-007 |
| KT-017 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-008 |
| KT-018 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-009 |
| KT-019 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-010 |
| KT-020 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-010 |
| KT-021 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-011 |
| KT-022 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-012 |
| KT-023 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-016 |
| KT-024 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-012 |
| KT-025 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-012 |
| KT-026 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-013 |
| KT-027 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-013 |
| KT-028 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-013 |
| KT-029 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-014 |
| KT-030 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-014 |
| KT-031 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-015 |
| KT-032 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-014 |
| KT-033 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-012 |
| KT-034 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-017 |
| KT-035 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-019 |
| KT-036 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-020 |
| KT-037 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-021 |
| KT-038 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-022 |
| KT-039 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-018 |
| KT-040 | [EXERCISE_KNOWLEDGE_ACCEPTANCE](../qa/EXERCISE_KNOWLEDGE_ACCEPTANCE.md) | KB-004 |
| LT-001 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-001 |
| LT-002 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-002 |
| LT-003 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-003 |
| LT-004 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-004 |
| LT-005 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-005 |
| LT-006 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-006 |
| LT-007 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-007 |
| LT-008 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-008 |
| LT-009 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-009 |
| LT-010 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-010 |
| LT-011 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-011 |
| LT-012 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-012 |
| LT-013 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-013 |
| LT-014 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-014 |
| LT-015 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-015 |
| LT-016 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-016 |
| LT-017 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-017 |
| LT-018 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-018 |
| LT-019 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-019 |
| LT-020 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-020 |
| LT-021 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-021 |
| LT-022 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-022 |
| LT-023 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-023 |
| LT-024 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-024 |
| LT-025 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-025 |
| LT-026 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-026 |
| LT-027 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-027 |
| LT-028 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-028 |
| LT-029 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-029 |
| LT-030 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-030 |
| LT-031 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-031 |
| LT-032 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-032 |
| LT-033 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-033 |
| LT-034 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-034 |
| LT-035 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-006 |
| LT-036 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-006 |
| LT-037 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-007 |
| LT-038 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-008 |
| LT-039 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-009 |
| LT-040 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-010 |
| LT-041 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-011 |
| LT-042 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-012 |
| LT-043 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-019 |
| LT-044 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-020 |
| LT-045 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-020 |
| LT-046 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-020 |
| LT-047 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-020 |
| LT-048 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-020 |
| LT-049 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-020 |
| LT-050 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-021 |
| LT-051 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-022 |
| LT-052 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-022 |
| LT-053 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-023 |
| LT-054 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-023 |
| LT-055 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-025 |
| LT-056 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-026 |
| LT-057 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-026 |
| LT-058 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-027 |
| LT-059 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-028 |
| LT-060 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-031 |
| LT-061 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-019 |
| LT-062 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-011 |
| LT-063 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-015 |
| LT-064 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-017 |
| LT-065 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-024 |
| LT-066 | [DATA_LIFECYCLE_ACCEPTANCE](../qa/DATA_LIFECYCLE_ACCEPTANCE.md) | DL-033 |
| ST-001 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-001 |
| ST-002 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-002 |
| ST-003 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-003 |
| ST-004 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-004 |
| ST-005 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-005 |
| ST-006 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-006 |
| ST-007 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-007 |
| ST-008 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-008 |
| ST-009 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-009 |
| ST-010 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-010 |
| ST-011 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-011 |
| ST-012 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-012 |
| ST-013 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-013 |
| ST-014 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-014 |
| ST-015 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-015 |
| ST-016 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-016 |
| ST-017 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-017 |
| ST-018 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-018 |
| ST-019 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-019 |
| ST-020 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-020 |
| ST-021 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-021 |
| ST-022 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-022 |
| ST-023 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-023 |
| ST-024 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-024 |
| ST-025 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-025 |
| ST-026 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-026 |
| ST-027 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-027 |
| ST-028 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-028 |
| ST-029 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-029 |
| ST-030 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-030 |
| ST-031 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-031 |
| ST-032 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-032 |
| ST-033 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-033 |
| ST-034 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-034 |
| ST-035 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-035 |
| ST-036 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-036 |
| ST-037 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-037 |
| ST-038 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-038 |
| ST-039 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-039 |
| ST-040 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-040 |
| ST-041 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-041 |
| ST-042 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-042 |
| ST-043 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-043 |
| ST-044 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-044 |
| ST-045 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-045 |
| ST-046 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-046 |
| ST-047 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-001 |
| ST-048 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-002 |
| ST-049 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-004 |
| ST-050 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-007 |
| ST-051 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-008 |
| ST-052 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-009 |
| ST-053 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-010 |
| ST-054 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-011 |
| ST-055 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-012 |
| ST-056 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-013 |
| ST-057 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-014 |
| ST-058 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-014 |
| ST-059 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-016 |
| ST-060 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-017 |
| ST-061 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-020 |
| ST-062 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-022 |
| ST-063 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-024 |
| ST-064 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-025 |
| ST-065 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-027 |
| ST-066 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-028 |
| ST-067 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-029 |
| ST-068 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-034 |
| ST-069 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-036 |
| ST-070 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-037 |
| ST-071 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-039 |
| ST-072 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-040 |
| ST-073 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-041 |
| ST-074 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-042 |
| ST-075 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-043 |
| ST-076 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-044 |
| ST-077 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-046 |
| ST-078 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-047 |
| ST-079 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-048 |
| ST-080 | [SECURITY_PRIVACY_ACCEPTANCE](../qa/SECURITY_PRIVACY_ACCEPTANCE.md) | SP-048 |
| PT-001 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-001 |
| PT-002 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-002 |
| PT-003 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-003 |
| PT-004 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-004 |
| PT-005 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-005 |
| PT-006 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-006 |
| PT-007 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-007 |
| PT-008 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-008 |
| PT-009 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-009 |
| PT-010 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-010 |
| PT-011 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-011 |
| PT-012 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-012 |
| PT-013 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-013 |
| PT-014 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-014 |
| PT-015 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-015 |
| PT-016 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-016 |
| PT-017 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-017 |
| PT-018 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-018 |
| PT-019 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-019 |
| PT-020 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-020 |
| PT-021 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-021 |
| PT-022 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-022 |
| PT-023 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-023 |
| PT-024 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-024 |
| PT-025 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-025 |
| PT-026 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-026 |
| PT-027 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-027 |
| PT-028 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-028 |
| PT-029 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-001 |
| PT-030 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-002 |
| PT-031 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-003 |
| PT-032 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-004 |
| PT-033 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-005 |
| PT-034 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-007 |
| PT-035 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-008 |
| PT-036 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-008 |
| PT-037 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-010 |
| PT-038 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-010 |
| PT-039 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-011 |
| PT-040 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-012 |
| PT-041 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-013 |
| PT-042 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-013 |
| PT-043 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-014 |
| PT-044 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-015 |
| PT-045 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-016 |
| PT-046 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-017 |
| PT-047 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-018 |
| PT-048 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-019 |
| PT-049 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-020 |
| PT-050 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-021 |
| PT-051 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-022 |
| PT-052 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-023 |
| PT-053 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-024 |
| PT-054 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-026 |
| PT-055 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-027 |
| PT-056 | [PRODUCT_RELEASE_ACCEPTANCE](../qa/PRODUCT_RELEASE_ACCEPTANCE.md) | PS-028 |
| TC-001 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-001–010, OFF-001–012 |
| TC-002 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-031–050, DATA-001–015 |
| TC-003 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-031–050, DATA-001–015 |
| TC-004 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-011–018 |
| TC-005 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| TC-006 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-031–050 |
| TC-007 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| TC-008 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| TC-009 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| TC-010 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-011–018 |
| TC-011 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-060–071 |
| TC-012 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-019–030 |
| TC-013 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-051–059 |
| TC-014 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | BK-001–014 |
| TC-015 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | BK-001–014 |
| TC-016 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | BK-001–014 |
| TC-017 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | BK-001–014 |
| TC-018 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| TC-019 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-086–095 |
| TC-020 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-086–095 |
| TC-021 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-019–030 |
| TC-022 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-072–085 |
| TC-023 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | NFR-001–018 |
| TC-024 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | OFF-001–012 |
| TC-025 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-001 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-002 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-003 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-001–010, GOV-007–012 |
| GT-004 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-013–018 |
| GT-005 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-006 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-013–018 |
| GT-007 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-013–018 |
| GT-008 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-007–012 |
| GT-009 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-001–006 |
| GT-010 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-001–006 |
| GT-011 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | TIG-001–012, GOV-001–006 |
| GT-012 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-013 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | FR-051–059, GOV-013–018 |
| GT-014 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-007–012 |
| GT-015 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-016 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-013–018 |
| GT-017 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-025–028 |
| GT-018 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | TIG-001–012, GOV-007–012 |
| GT-019 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-001–006 |
| GT-020 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | OFF-001–012, TIG-001–012, GOV-025–028 |
| GT-021 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-025–028 |
| GT-022 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-013–018 |
| GT-023 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-024 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-025 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-007–012 |
| GT-026 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | TIG-001–012 |
| GT-027 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | TIG-001–012, GOV-001–006 |
| GT-028 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | GOV-007–012 |
| GT-029 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| GT-030 | [ACCEPTANCE_TESTS](../qa/ACCEPTANCE_TESTS.md) | Legacy scenario retained; see semantic domain mapping in RULE_EVIDENCE_CROSSWALK.md / architecture QA refinement |
| AT-001 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-001–010 |
| AT-002 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-001–010 |
| AT-003 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-011–018 |
| AT-004 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-019–030 |
| AT-005 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-031–050 |
| AT-006 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-031–050 |
| AT-007 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-051–059 |
| AT-008 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-060–071; GOV-013–018 |
| AT-009 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-072–085 |
| AT-010 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | FR-086–095 |
| AT-011 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | UX-001–014 |
| AT-012 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | UX-001–014 |
| AT-013 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | OFF-001–012 |
| AT-014 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | DATA-001–015 |
| AT-015 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | BK-001–014; SP-014 |
| AT-016 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | SEC-001–018; SP-008 |
| AT-017 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | NFR-001–018 |
| AT-018 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | NFR-001–018 |
| AT-019 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | TIG-001–012; GOV-001–006; TD-012 |
| AT-020 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | GOV-007–012 |
| AT-021 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | GOV-019–024; TD-014 |
| AT-022 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | GOV-025–028; SP-029 |
| AT-023 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | KB-019; TD-032; PS-013 |
| AT-024 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | TD-008; TD-016 |
| AT-025 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | DL-014; DL-016; SP-036 |
| AT-026 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | SP-014; DL-026 |
| AT-027 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | TD-028; KB-011 |
| AT-028 | [DISCOVERY_RECONCILIATION_ACCEPTANCE](../qa/DISCOVERY_RECONCILIATION_ACCEPTANCE.md) | PS-012; PS-027 |

## Verification status
164/164 detailed requirement IDs linked to at least one planned test. 20/20 legacy range rows have grouped planning traces. No individual legacy ID coverage claim; no execution or adequacy guarantee. Existing cases without explicit trace are not silently dropped; retain scenario and refine exact mapping before implementation. Architecture/QA must add executable test design and concrete pass/fail oracles, native/device coverage, dependencies and independent reviews.

2026-12-01: R17 product analyst reconciliation records each164 authoritative source rows, priorities, actual linked discovery oracles and residual notes. Independent review pending; no ID/count change. [Closure review](../feasibility/EG02_R17_PRODUCT_RECONCILIATION.md)

# Product Scope & Release Strategy — v0.7 discovery baseline (2026-12-01)

DC-001–007 approved; DC-006 B Balanced Local Security and v0.6 become discovery baseline, not tested security. DC-007 approved B Personal-First, Production-Grade: personal installation Android/iOS, core parity, production-quality safety/security/data gates, public store distribution separate decision. No implementation, purchase, account, signing, release or admin changes. Specific approved governance supersedes stale draft; stricter safety/privacy rules prevail. Phase VIII reconciles detailed IDs and legacy grouped ranges without inventing original definitions; no approved requirement silently removed.

## Product scope
Adult beginner home athlete, full-body hypertrophy/strength and recreational volleyball; one local profile and primary installation, 12-week initial cycle then reassessment; configurable 60-minute time budget; verified dumbbell, kettlebell, board and bodyweight inventory. Indonesian UI, international exercise names. No diagnosis, rehab or guaranteed outcome. No backend, account, analytics SDK, ads, subscription, cloud AI, remote assets or automatic sync. Build/distribution may require internet, app runtime does not. Deterministic rule engine remains candidate; no final stack selection. Public repository does not imply public release.

## MoSCoW feature register
M Must release-blocking; S Should explicit deferral allowed; C Could future approval; W Won't V1. Optional feature cannot remove an approved mandatory behavior. Earlier PRD lock marked Should superseded by DC-006: capability Must, enablement optional. Backup reminder Must, other reminders Should. Basic match awareness and gated plyometric capability Must, jump participation optional. Manual jump analytics Should, custom editor Should, basic reschedule/substitute Must. Minimum >=60 release-reviewed variants including all seed and regressions; 79 candidates currently draft. Personal use does not waive review. Advanced swing/bounds may remain gated/unavailable; no loaded neck/weighted jumps default.

| ID | Feature | Priority | Baseline trace | Dependencies | Acceptance |
|---|---|---|---|---|---|
| F01 | Local onboarding, profile, readiness, limitations | M | FR-001–010; TIG | - | Unknown safety stays unknown |
| F02 | Inventory, plate/handle/collar constraints | M | FR-011–018; TD-018 | F01 | No unattainable configuration |
| F03 | Reviewed offline catalog, muscle mapping, technique, search, media | M | KB-001–022; DC-004 | F02 | At least 60 reviewed variants and all seed; 79 candidates not approved |
| F04 | 12-week seed, schedule, phase review, repeat/extend/deload | M | FR-019–030; TD-011–027 | F01,F02,F03 | Approved v0.3 seed; no calendar-only promotion |
| F05 | Workout log, warmup/cooldown, per-set/per-side actual, RIR/form | M | FR-031–050; TD-006–009 | F03,F04,F13 | Actual and target distinct; skip/partial/resume |
| F06 | Push-up board variants and regressions | M | FR-051–059; TD-020 | F02,F03,F05 | Verified board capacity and grip; no color claims |
| F07 | Rest timer, pause/resume, crash reconstruction | M | FR-086–095; DL-006,031 | F05 | No invented elapsed time or guaranteed notification |
| F08 | Explainable adaptive engine, approval/decline/override | M | DC-001–003; TIG; TD-012–015 | F02,F04,F05 | No bypass of safety; deterministic candidate |
| F09 | Recovery, volleyball role/schedule/exposure, match adjustment | M | FR-060–071; TD-021–024 | F01,F04,F05 | Unknown exposure blocks escalation |
| F10 | Gated landing and optional basic plyometrics | M | TD-023; KB-004 | F03,F09,F08 | Capability required; exercise optional and eligibility gated |
| F11 | History, comparable progress, side comparison, direct/indirect coverage | M | FR-072–085; TD-008–010 | F05,F13 | No mixed metrics; correction handling |
| F12 | Accessible Indonesian UX, international names, dark/light | M | UX-001–014 | F01 | Start <=3 interactions after onboarding |
| F13 | Encrypted durable DB, migration, deletion, corrections and recovery | M | DATA; DL; SP | - | No destructive fallback or phantom save |
| F14 | Encrypted portable backup, verification, replace restore, rollback, reminders | M | BK; DL-018–027; DC-005 | F13,F16 | Cross-platform roundtrip; no merge |
| F15 | Offline privacy, credits and recovery/help | M | KB-012–016; SP-035–038 | F03,F13 | No private support data |
| F16 | Native key protection, optional app lock, sensitive step-up | M | DC-006; SP-001–023 | F13 | Capability mandatory, activation optional; co-design with F13 |
| F17 | Zero-network release, OS compatibility, secure supply chain | M | OFF; SP-022,030–048 | F13,F16 | Both platforms verified |
| F18 | Body measures and personal records | S | FR-072–085 | F11 | Optional private input |
| F19 | Manual vertical jump trend | S | FR-060–071 | F09,F11 | Safe optional measurement, no mandatory max test |
| F20 | Custom program editor and muscle priorities | S | FR-019–030 | F04,F08 | Governed edits; basic schedule/substitution already M |
| F21 | Workout/sport reminders, optional timer sound/vibration | S | FR-086–095 | F07,F09 | Backup reminders remain M |
| F22 | CSV export | S | DL-028 | F11,F16 | Plaintext warning and formula neutralization |
| F23 | Advanced reports, heatmap, tempo/ROM detail, skip reason | S | FR-031–050; FR-072–085 | F05,F11 | No false activation precision |
| F24 | Local animation and additional reviewed variants | C | DC-004; KB | F03 | Static fallback mandatory |
| F25 | Nutrition and optional health platform integration | C | PRD | F01,F16 | Separate future approval; no permissions in V1 |
| F26 | Advanced drills and other sports | C | TD; KB | F09,F10 | No default weighted/depth jumps |
| F27 | Cloud/account/ads/subscriptions/social/remote AI/telemetry/sync | W | OFF; DC-001–006 | - | Excluded, not implied future roadmap |
| F28 | Concurrent device merge, arbitrary DB import, autonomous policy learning | W | DL; TIG | - | Excluded |
| F29 | Diagnosis/rehab, injury prediction, guaranteed outcomes, child profiles | W | TD; TIG | - | Adult beginner nonclinical scope |

## Delivery sequence after sign-off
A: architecture/UX and approved synthetic feasibility spikes (encrypted SQLite, native key and backup interoperability, physical build/signing, memory, media pilot). B: co-design F13/F16/F17 foundation, test before real data. C: F01/F02/F03/F12/F15 onboarding and catalog; parallel reviewer/rights pipeline. D: F04/F05/F06/F07 training core and durable logger. E: F08/F09/F10 policy and sport. F: F11/F14 analytics and full recovery flows; backup crypto spike starts early. G: QA and release candidate all Must on both platforms. Android-first build order acceptable, not Android-only stable claim; each increment validates shared domain and native adaptations. No code before discovery/architecture authorization.

## UX and local success measures
Onboard -> verify gear/limitations -> review plan -> start within <=3 interactions -> readiness/warmup -> guide and muscles next to exercise -> per-set actual -> durable commit -> rest -> finish or partial -> summary -> recommendation explanation and approval if required. Alternate paths for skip/pain, gear missing, match change, crash/disk full, lock, restore/reset. Empty/error/unknown states, accessible large controls, numeric fields, screen reader/large text and non-color-only cues. Five tabs remain candidate Home/Program/Train/Progress/Profile. Local completion, load/reps, comparable quality, muscle coverage, backup age and proposal decisions; no telemetry. Formative owner/consenting adult reviewer test of core tasks; not statistically representative. Success not a promised physique or jump gain.

## NFR and budgets
Retain proposed cold startup <=3s, simple UI p95 <200ms, confirmed save p95 <=300ms, engine p95 <=200ms, typical analytics <=1s, 60fps target on reference devices, download <100MB/platform, media <=35MB candidate, 100k sets plus related rows, export <=2min/restore <=5min, >=90% engine line coverage plus all safety boundaries. Define workload, samples, cold/warm, release mode, OS/hardware and p50/p95/memory/frames/disk in architecture. Not measured. No weakening encryption/durability/safety to hit latency; explicit review if budget infeasible.

## Requirements
| ID | Requirement |
|---|---|
| PS-001 | Scope precedence |
| PS-002 | Mandatory feature trace |
| PS-003 | Optional feature deferral |
| PS-004 | Cross-platform parity |
| PS-005 | OS/native compatibility |
| PS-006 | Private owner device/build feasibility |
| PS-007 | Android distribution |
| PS-008 | iOS distribution/expiry |
| PS-009 | Identity and signing |
| PS-010 | Store-specific gates |
| PS-011 | Independent versioning |
| PS-012 | Controlled promotion |
| PS-013 | Reviewed catalog/media |
| PS-014 | Safety/approval gate |
| PS-015 | Durability and recovery gate |
| PS-016 | Privacy/security gate |
| PS-017 | Performance/capacity |
| PS-018 | Accessibility/usability |
| PS-019 | License/rights |
| PS-020 | Privacy/legal review |
| PS-021 | Manual update/support |
| PS-022 | Supply-chain/release evidence |
| PS-023 | Incident handling |
| PS-024 | Cost/feasibility |
| PS-025 | Public repo privacy |
| PS-026 | Sunset/data access |
| PS-027 | Release QA traceability |
| PS-028 | Change control |

Rules PSR-001 approved specific baseline prevails; 002 no silent Must waiver; 003 both platforms stable parity; 004 lock capability mandatory; 005 reviewed content only; 006 no clinical claim; 007 no real data before protection; 008 zero runtime networking; 009 scope change approval; 010 no unapproved store submission; 011 no unapproved costs/accounts/signing; 012 no open critical/high exploitable or safety risk release; 013 no destructive migration; 014 support/expiry transparent; 015 planned tests not passes; 016 preserve ownership on sunset.

DC-007 approved; pending actual owner devices, Mac/account, rights/license, equipment, professional reviewer and security reviewer availability, costs and exact architecture. See MASTER_PRD.md and DISCOVERY_AUDIT.md for v0.8 reconciliation and pending DC-008; no architecture or implementation yet.

## TF12 owner-approved V1 selective scope (2026-12-01)
[Scope approval](../feasibility/TF12_SCOPE_APPROVAL.md) records F18a/F18b/F19/F20a/F20b/F21a/F23a/F23b included and F18c/F21b/F22/F23c deferred. All F01–17 Must and F18–23 Should priorities remain; no removal or new functionality beyond approved scope. Enabled slices subject to acceptance and technical gates, deferred slices retained in backlog. No technical freeze or implementation permission.

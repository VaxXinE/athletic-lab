# Product Requirements — v0.1 (consolidated in baseline v0.2.1)

Status: historical consolidated draft; DC-001–006 and later specific approved governance override earlier conflicts. App lock capability mandatory, activation optional per DC-006; v0.3 seed supersedes older seed table. v0.7 scope proposed, final ID reconciliation Phase VIII. This is a public-safe consolidation of the discussion, not a verbatim chat transcript. All personal values are entered locally at onboarding.

## Vision and scope
A beginner-friendly personal adaptive trainer for full-body hypertrophy, strength, movement quality and volleyball performance. Android and iOS must have equivalent core capabilities, no runtime network dependency, and no mandatory registration. Default program is 12 weeks with continuous training thereafter. A configurable session time budget defaults to 60 minutes. User equipment, schedule, injury limitations and goals are configurable. No medical diagnosis, guaranteed physical outcome, online social functionality, cloud synchronization, ads or subscriptions.

Must: onboarding, equipment, library, program, workout logger, offline media, progression, recovery, volleyball, analytics, timer, encrypted backup/restore. Should: measurements, vertical jump analytics, custom programs, reminders, PRs, optional app lock. Could: animations, nutrition, optional local health integration. Explicitly excluded: backend, cloud AI and remote analytics.

## Functional requirements (original ID groups retained)
| IDs | Requirement and acceptance |
|---|---|
| FR-001–010 | Local profile, age/height/weight/experience/goals/schedule/sport/limitations, editable preferences. No email or account. Missing injury information remains unknown. Units and display preferences supported as secondary scope. |
| FR-011–018 | Add/remove equipment, capacity, handle/collar/plate mass and count, attainable configurations, exercise filtering and substitutes; shared plates cannot be allocated twice. Never prescribe unsupported configuration. |
| FR-019–030 | Bundled 12-week program, phased calendar, rescheduling, substitution, time cap, repeat/extend, missed sessions, deload, versioned plans. Custom program and muscle priorities secondary. Never silently stack missed volume. |
| FR-031–050 | Start from home, readiness, warm-up, exercise media and muscles, prescribed vs actual load/reps/sets, left/right per side when appropriate, RIR and form, timer, skip/add/reduce, pause/resume, autosave confirmed sets, crash recovery, cooldown, summary and corrections. Skip reason, tempo and ROM secondary. |
| FR-051–059 | Push-up board: grip, variation, tempo, reps, RIR, regressions, progression approval, separate history, scapular conditioning; no external-load assumption from body mass. |
| FR-060–071 | Volleyball role, schedule, warm-up, optional graded plyometrics, shoulder/knee/ankle work, duration, intensity, optional jumps, vertical-jump measurement, scheduling and important match mode. |
| FR-072–085 | Load, reps, volume, history, consistency, side comparison and muscle coverage. Secondary: records, measurements, jump analytics, recovery, heatmap, cycles and reports. |
| FR-086–095 | Rest timer after confirmed set; pause/resume/skip/adjust, optional sound and vibration, reconstruct from stored timestamps, local workout/sport/backup reminders, disable notifications. Denied permissions never block training. |

### Exercise knowledge base
Proposed initial target: at least 60 reviewed movements including regressions, warm-up, cooldown and conditioning; count is a content goal, not current inventory. Stable exercise and variation IDs; bilingual names, primary and secondary muscles, movement pattern, difficulty, equipment, execution mode, instructions, breathing, mistakes, limitations, progression/regression, rest, offline media, source and license. No unlicensed assets or internet hotlinks. Unknown metadata is not evidence of safety. Content must be reviewed before release.

### Default program seed (draft, subject to domain review)
| Day | Session | Candidate movements |
|---|---|---|
| Mon | Full Body A | Goblet squat, floor press, one-arm row, RDL, lateral raise, calf raise, dead bug |
| Tue | Recovery | Walk and mobility |
| Wed | Full Body B | Split squat, push-up board, bent-over row, shoulder press, hamstring walkout, lateral lunge, bent-knee calf raise, side plank |
| Thu | Conditioning | External rotation, wall slide, scapular push-up, wall sit, tibialis raise, balance |
| Fri | Light upper/accessory | Floor press, row, reverse fly, lateral raise, curl, hammer curl, triceps extension, farmer carry; reduce/skip if match readiness requires |
| Sat | Volleyball | Dynamic warm-up, skills/play, record duration and effort |
| Sun | Rest | Recovery |

All days configurable. Warm-up includes light movement, joint mobility, rehearsal and light movement-specific sets; cooldown optional gentle movement/stretching. Draft phase: weeks 1–2 adaptation, 3–4 foundation, 5–8 hypertrophy, 9–12 athletic development, then reassessment. Phase dates are guidance, not automatic promotion. Plyometrics are optional, approval-required and gated on recovery, technique, and exposure; not a mandatory calendar event. No default loaded neck exercises. No dynamic kettlebell work until equipment suitability and skill are confirmed.

### Dynamic workout forms
Bilateral: left/right load and shared reps; unilateral: per-side load and reps; shared load: total mass and reps; push-up: variant/grip/reps; timed: duration per relevant side; carry: load and duration/distance; jumps: contacts and landing quality; sport: duration/RPE/optional jump count. Distinguish zero from unknown. Store target snapshots and actual outcomes separately. Explicitly label warm-up, work, skipped and partial sets. Editing historical logs recalculates affected analytics and invalidates stale recommendations, not old decision records.

## UX requirements
UX-001–014: launch workout in <=3 interactions (after onboarding), large touch targets, numeric inputs, previous values prefilled as drafts, minimize repeated entry, guide next to exercise, dark/light, accessibility and screen reader, non-color-only status, limited dialogs, explicit destructive confirmation, responsive layout, empty/error states and Indonesian UI with international exercise names. Proposed navigation: Home / Program / Train / Progress / Profile.

## Offline and data requirements
OFF-001–012: airplane mode from first launch; all features, bundled assets, local engine and analytics, local backup; no remote config/auth/licensing, telemetry or required network service. Distribution/signing may require internet separately.

DATA-001–015: app-private database as source of truth, stable IDs, transactions, idempotent set confirmation, immutable target snapshots, versioned migration, correction/recalculation, partial/skipped sets, policy version, null vs zero, timestamps and zone, validation. Distinguish actual out-of-policy logging from invalid prescribed targets. Retention controlled by user, not the program duration.

Conceptual entities: profiles, equipment/inventory, exercises/muscles, program versions/days/targets, sessions/exercise logs/set logs, recommendations/approvals, recovery, volleyball, measurements, settings. Physical schema deferred.

## Backup and security
BK-001–014: full encrypted portable backup by default, version/integrity checks, preview, explicit replace confirmation, atomic restore/rollback, supported old versions, malformed file/size rejection, last-backup display, optional CSV with privacy warning. Passphrase must work across devices; no server recovery. One primary device; concurrent merge excluded from v1 proposal.

SEC-001–018: private storage, no embedded secrets, ads/tracking/remote crash reports, least privileges, parameterized SQL, validated input and import, optional biometric gate, platform key storage, authenticated encryption, redacted logs, signing, dependency audit, OS backup exclusion, user-controlled deletion, no unnecessary network client. Biometric gate is not a substitute for at-rest protection. Verify Android merged release manifest and platform backup rules; iOS file backup exclusion and runtime network behavior. No location/contact/camera/mic permissions for core features. Notifications optional; file picker instead of broad access. Export destination chosen by user may be cloud-backed; warn explicitly.

## Proposed nonfunctional targets (not measured)
NFR-001–018: startup <=3 s; simple UI P95 <200 ms; save P95 <=300 ms; engine P95 <=200 ms; typical analytics <=1 s; core offline 100%; long history; download <100 MB/platform; 60 FPS on agreed reference devices; confirmed set durability; cross-platform restore; no continuous polling; accessibility; maintainability; >=90% engine line coverage plus every safety rule and boundary; Indonesian; no automatic outbound data; stress test 100,000 sets. Device/OS matrix, workloads, performance measurement and storage budgets need agreement.

## Proposed stack and distribution
Flutter/Dart, SQLite/Drift, feature-based layered modular monolith, Riverpod/GoRouter if justified, local assets and notifications, platform secure storage, Git. Audit versions, maintenance, licensing and dependencies before selection. Android signed APK; iOS signing, provisioning and distribution route pending. Native iOS release requires appropriate build environment and physical testing. No implementation during Discovery.

## Evidence and release gates
Use traceable position stands, systematic reviews and relevant studies; distinguish conservative product policy from validated scientific thresholds. Validate media technique and licenses. See governance and QA documents. No clinical validation or implementation exists. Confirm equipment configuration privately, safety screening, device matrix, distribution and license before release.

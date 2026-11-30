# Data Lifecycle & Backup Governance — v0.5 discovery baseline (2026-12-01)

DC-001–004 approved, including Conservative Adaptive Program and Original-First Hybrid Media. v0.3/v0.4 are discovery baselines, not clinical validation or release approval. DC-005 B Balanced Data Protection approved 2026-12-01; technical details remain subject to validation. Extends DATA-001–015, BK-001–014, SEC-001–018, OFF-001–012 and TIG. No implementation or software tests.

## Ownership, scope and data classification
One local profile and one primary writable device (proposed v1); installations independent, no automatic sync, no server recovery, no online accounts, telemetry or cloud export. User controls external copies. Public repository synthetic data only; never real profile, measurements, history, notes, backup, signing or keys. Collect only necessary fields, health notes optional, unknown is not absence of symptoms.

| Class | Examples | Default proposed lifecycle |
|---|---|---|
| Bundled public | Catalog, policy, media | Versioned bundle; historic variant snapshots retained |
| Personal | Profile, goals, gear, schedule | Protected DB, current and necessary revisions until user deletion |
| Sensitive | Injury, pain, readiness, body measures | Protected DB, long-term user-controlled; selective deletion |
| Training | Sessions, sets, sides, sport | Until explicit deletion, no 12-week TTL |
| Decision | Recommendation/approval/event, rule versions | Retain alongside dependent history, no duplicated sensitive notes |
| Derived | Analytics/cache | Rebuildable, invalidate on changes, not authoritative |
| Draft | Active session and unconfirmed fields | Durable draft until resume/discard; not confirmed actual |
| Operational | Redacted local logs | 14 days or 1 MiB whichever first; user can clear |
| Temporary | Import/export/migration staging | Private protected; cleanup on completion/cancel/safe restart |
| Security | DB keys, lock configuration | Platform-protected nonportable; not in exports |
| Backup | Encrypted snapshot | Explicit destination, no silent external deletion |

Source of truth: committed facts and approved plan revisions. Correction supersedes actual revision; analytics use effective revision only; original targets and decision versions remain. Selective deletion (record/date/category/all) shows dependencies, removes personal data from old revisions, decision snapshots, derived caches and private rollback copies, invalidates future proposals. Audit is not a reason to retain deleted personal data. Preserve only truly nonpersonal structural metadata. If safety evidence deleted, mark relevant state unknown, require reassessment, no escalation; full reset returns to unknown onboarding. External backups may resurrect deleted data; warn before restore, no remote revocation. No physical secure erase guarantee on flash or OS snapshots; investigate secure_delete, WAL and key destruction in Phase VI. Full reset explicitly confirmed, clears DB, sidecars, keys, private backups, drafts, caches, notifications; external files remain. Resume interrupted reset before allowing training, verify success.

## Logical model and integrity
Entities: profile, gear/plate allocations, catalog/variant refs, program/cycle versions, prescribed sessions/exercises/sets, actuals and side results, readiness/restrictions, sport, measurements, recommendation/approval/application events, settings and revision. Stable logical IDs distinct from DB row IDs and installation ID. Foreign keys, uniqueness and business invariants. Historical snapshots contain exercise identity/revision/name, context, target, units and policy version; retired variant remains readable; unknown active variant held pending review. Actual/target/estimate/null/N/A distinct. Integer grams, seconds (timer precision separately), integer reps/sets, explicit units; bounded interoperable integer range, no nonfinite or coerced values. UTC instant, original local day, offset/IANA timezone when known; unknown sport start time explicit; timezone changes never rewrite history. Monotonic local revision sequence independent of wall clock. Truthful out-of-policy actuals flagged and excluded from escalation, structural invalids rejected. Local audit not cryptographic nonrepudiation.

## Durability and concurrency
Editing -> saving -> committed or failed/retry. Confirm UI and start post-set rest only after durable transaction: actual, side status, session progress, timer timestamp and invalidation/revision marker together. Stable idempotency key reused on double tap, retry after lost response or crash. Resume reconciles DB, not stale UI. One writer coordination, one active session; exclusive maintenance for restore/migration/reset, edit revision check. Derived analytics rebuild separately. Partial left/right saved without counting completed pair. Draft autosave on meaningful change, flush on navigation where possible; unconfirmed keystrokes may be lost, never marked confirmed. Save disk-full/I/O failure retains earlier data and visible retry. No false success.

SQLite candidate: foreign keys enabled per connection, parameterized queries, transactional migration. Evaluate encrypted SQLite integration and WAL + synchronous=FULL or equivalent durable configuration; NORMAL WAL can lose recent commit on power failure, FULL depends on hardware/OS honoring sync. Protect DB/WAL/SHM/journal/temp. Never copy active main file alone. Logical snapshot in consistent read transaction; supported SQLite backup API for internal snapshots if suitable; bound snapshot duration to avoid WAL growth. Validate integrity_check plus foreign_key_check and business invariants. No destructive fallback. Timer stores deadline/paused remaining; monotonic elapsed while running, wall time recovery across reboot; anomaly -> uncertain/reset, not fictitious duration. Generic local notifications optional, no continuous polling.

## Migration and recovery
Separate app, DB schema, backup envelope, payload schema, catalog and policy versions. Forward-only supported migrations from all shipped schema versions proposed; unknown future version safe recovery screen, no downgrade writes. Preflight keys, space and protected recoverable snapshot; transactional or staged generation, verify FK/integrity/counts/domain/history before activation. Failure preserves original; retry after cause fixed. Rollback app binary only if compatible; otherwise compatible verified snapshot with explicit newer-data-loss warning. One protected pre-maintenance generation proposed until verified startup and up to 7 days thereafter; never expire sole recoverable copy during failure. Selective deletion removes affected rollback generation or blocks pending explicit choice; full reset overrides. Local rollback is not independent backup.
On corruption/key unavailable/full disk/unsupported version distinguish cause; stop writes and recommendations, read-only recovery where safe, preserve originals and sidecars. Restore verified backup into staging; optional salvage future scope, quarantined and no progression use. No usable backup -> explain limits, explicit reset only. Lost device key/passphrase cannot be magically recovered. No automatic upload of diagnostics.

## Objectives, proposed not measured
- RPO ordinary app/process crash: zero acknowledged committed sets on healthy storage. Unconfirmed draft best effort. Hardware failure/device loss limited to last independent verified backup.
- Recommend backup every 7 days or 3 completed workouts, whichever first; if never exported count from first completed workout. In-app reminder and optional generic local notification; no background export. Track snapshot revision/time, changes since backup, verification scope. Reset reminder only when destination verified; receipt not proof user kept file.
- RTO target <=5 min restore and <=2 min export/verify for 100k sets plus representative side/revision/decision records, excluding transfer/passphrase entry; benchmark later on agreed devices. Capacity stress target not lifetime cap. Preflight measured staging/rollback/sidecar space plus margin, no guaranteed universal multiplier.
- Recommend two manually retained encrypted generations and an independent offline computer/USB copy. Same-phone copies vulnerable to loss/uninstall. No required cloud; OS picker can select cloud provider, warn explicitly before export; prefer local destination. Concurrent merge out of scope.

## Requirement register
All Must except indicated Should. New stable IDs extend prior requirements.
| ID | Requirement |
|---|---|
| DL-001 | Private authoritative store; single writer |
| DL-002 | Minimize data; zero automatic outbound traffic |
| DL-003 | Stable logical IDs, canonical units, null/zero/N/A |
| DL-004 | UTC/local day/zone and revision order |
| DL-005 | Separate prescriptions, actual revisions and decisions |
| DL-006 | Atomic idempotent set and timer commit |
| DL-007 | Draft/partial/skipped/resume |
| DL-008 | Explicit storage failure and retry |
| DL-009 | FK, constraints and domain invariants |
| DL-010 | Independent versions and forward migration |
| DL-011 | Protected rollback before maintenance |
| DL-012 | Recovery mode, no destructive fallback |
| DL-013 | Selective deletion and dependency preview |
| DL-014 | Purge deleted personal data from revisions/cache/snapshots |
| DL-015 | Explicit reset and key cleanup |
| DL-016 | Deleted safety evidence requires reassessment |
| DL-017 | User-controlled history and bounded diagnostics/staging |
| DL-018 | Versioned portable encrypted logical backup |
| DL-019 | Consistent snapshot and portable passphrase AEAD |
| DL-020 | Bounded hostile import validation |
| DL-021 | Nonmutating preview and explicit replace |
| DL-022 | Atomic activation and restart recovery |
| DL-023 | Cross-platform and historic variant restore |
| DL-024 | Revalidate restored future targets |
| DL-025 | OS backup exclusions and device key separation |
| DL-026 | Backup receipt, age and reminders |
| DL-027 | Independent copies and user control |
| DL-028 | Optional safe CSV export (Should) |
| DL-029 | Capacity and recovery performance |
| DL-030 | Redacted diagnostics and public repo privacy |
| DL-031 | Timer reconstruction and clock anomalies |
| DL-032 | Exclusive maintenance, cancellation and stale preview |
| DL-033 | Accessible status and recovery instructions |
| DL-034 | Replace-only restore, repeat import |

## Business rules
| ID | Rule |
|---|---|
| DBR-001 | Committed store wins over UI/cache |
| DBR-002 | No acknowledgement before durable commit |
| DBR-003 | Same idempotency key = same logical result |
| DBR-004 | Partial side remains partial |
| DBR-005 | Actual correction never rewrites historic target |
| DBR-006 | Unknown != zero; estimated != measured |
| DBR-007 | Timezone does not rewrite historical day |
| DBR-008 | Clock anomaly never fabricates time |
| DBR-009 | No silent reset on error |
| DBR-010 | Migration activates only after verification |
| DBR-011 | Unsupported future version never silently downgraded |
| DBR-012 | Never delete sole recoverable copy |
| DBR-013 | Deletion supersedes audit retention |
| DBR-014 | Missing safety evidence -> unknown/reassess |
| DBR-015 | External copies independent; no remote erase |
| DBR-016 | Snapshot at one consistent revision |
| DBR-017 | Authenticate before parsing/trusting payload |
| DBR-018 | Header/KDF limits checked before expensive work |
| DBR-019 | No untrusted SQL/files/executable content |
| DBR-020 | Preview is nonmutating |
| DBR-021 | Explicit confirmation for replacement |
| DBR-022 | No concurrent writes during activation |
| DBR-023 | Crash recovers old or new complete generation, never mixture |
| DBR-024 | Repeated restore never appends duplicates |
| DBR-025 | Restored future recommendations revalidated |
| DBR-026 | Local key/passphrase never exported |
| DBR-027 | Verify destination before claiming verified backup |
| DBR-028 | Reminder is not export |
| DBR-029 | No automatic cloud/OS transfer; warn about provider |
| DBR-030 | No primary-device merge or last-write-wins |

DC-005 B approved: durable local data, manual encrypted portable backup, local reminders, protected maintenance rollback; user-controlled retention, no automatic external sync or merge. Exact cryptographic integration, limits, cadence, expiry, device matrix and benchmarks still proposed. See PORTABLE_BACKUP_SPEC.md, DATA_LIFECYCLE_REFERENCES.md and ../qa/DATA_LIFECYCLE_ACCEPTANCE.md. See SECURITY_PRIVACY_GOVERNANCE.md for Phase VI extension.

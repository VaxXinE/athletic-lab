# Security & Privacy Governance — v0.6 discovery baseline (2026-12-01)

DC-001–006 approved. Owner chose DC-005 B Balanced Data Protection; v0.5 is discovery baseline, candidate crypto, limits, RPO/RTO and native platform details remain subject to validation. DC-006 B approved 2026-12-01; technical verification pending. Extends SEC-001–018, OFF, DATA, DL/BK, TD/TIG/KB; no implementation, penetration test, certification or release. No server, remote account, online auth, telemetry, ads, runtime cloud AI or automatic external sync. Scope one local athlete and primary installation, not multi-user RBAC.

## Security goals and scope
Protect confidentiality of health/training data, integrity of history and recommendations, availability/recovery, authentic distribution and privacy by default. Defense in depth: OS isolation, encrypted persistence, optional app lock, privileged action step-up, service-level validation, safe recovery, trusted build and signing. App lock not equivalent to encryption; device credential possession is not proof of identity of a specific athlete; approval of exercise changes is separate from authentication. Safety always overrides permissions. Compromised OS, rooted/jailbroken device, unlocked process memory, user-authorized external copies, physical damage and determined local tampering remain risks. No claims of forensic erasure, absolute anti-tamper, clinical data integrity or nonrepudiation.

## Security profile and authority
Mandatory encrypted persistence irrespective of app lock setting; optional native biometric/device credential app lock recommended during onboarding, no account or app PIN by default. When app lock enabled, all private views and domain read/write operations guarded by local session capability, not just navigation; locked state permits generic timer display/notifications without personal details and recovery/help only. New process starts locked. Lock on OS/device lock and background timeout proposed 60s configurable immediate/60s/5min; obscure recents immediately, always relock after OS lock. Foreground workouts remain usable, no prompt every set. In-flight commit may finish atomically while backgrounding; UI/result stays concealed, no new privileged operation. Never discard committed set because auth changes. Step-up via native OS authentication immediately before sensitive action: export backup/CSV, verify/preview backup with private content, restore activation, full reset, disabling app lock, changing security policy/key rotation and exporting diagnostics. Auth bound to action and data revision, single-use, expires on background/OS lock or proposed 60s; revalidate before irreversible mutation. Long export after authorization may finish to explicitly approved destination only if safe; interruption cancels or pauses without false success, no disclosure on resume. Restore/delete requires separate explicit scope confirmation. If no secure device credential, explain lower protection, offer OS setup; normal local logging can continue with mandatory encryption if supported, but sensitive export/restore/disable-lock/rotation requires secure credential enrollment, no fake auth. Recovery on device without credential may guide setup; explicit destructive reset only after clear irreversible warning and native auth if available; if key inaccessible and credential unavailable use OS app-data removal as last resort, no app bypass. No destructive auth retry lockout. Native OS manages biometric lockout and fallback. Emergency stop/safety help remains available without unlock, no personal data displayed. Device credential changes/invalidation never automatically wipe data. See KEY_MANAGEMENT_AND_APP_LOCK.md.

## Privacy and platform
Data inventory follows v0.5; optional health notes and measurement fields, no location/contact/mic/camera, ad ID, persistent device fingerprint, remote identifier or analytics SDK. Only relevant file picker grants, optional notifications and biometric capability; no HealthKit/Health Connect in v1 unless explicit later scope approval. Android release manifest: no INTERNET permission, no debug flags, explicitly non-exported components except justified launcher/OS integration, narrow FileProvider URI grants, no broad storage or cleartext transport configuration reliance. Validate every external intent; no automatic import or sensitive navigation while locked. iOS: minimal entitlements, no unnecessary app groups, iCloud/keychain sharing or network capabilities, no arbitrary URL schemes, use scoped document picker access, release provisioning and privacy manifest/required-reason API review. iOS lacks an Android-style universal Internet permission; dependency/static/dynamic checks required. No webview, remote fonts, remote assets, dynamic policy downloads or runtime update checker. Treat OS file provider and store as external boundary; explicit user selection may use internet outside app; no automatic uploads. Test actual release app-attributable traffic, not just airplane mode. No TLS/pinning for absent runtime connections; reassess if scope changes.

Private storage includes encrypted DB, journals/sidecars, temporary SQLite storage, migration/restore rollback and sensitive drafts. Keep only nonsensitive settings outside encrypted database. Stage plaintext only in protected bounded memory or appropriately encrypted private temporary storage if reviewed, never public path. Verify backup exclusions for Android cloud/device-transfer rules and iOS file attributes after replacement. Screen recents obscured immediately; Android FLAG_SECURE candidate for sensitive screens (user-visible tradeoff), iOS redact app-switcher snapshots and respond to supported capture state; cannot universally prevent screenshots. No automatic clipboard of health or key material; generic notification text; user-controlled exports with explicit warning. No raw logs, SQL values, passphrase, health text, file path or identifiers; local diagnostics capped per v0.5; no automatic crash upload. Redacted export preview only after step-up. No real data in repository, issues, CI, screenshots or fixtures.

Privacy notice bundled offline Indonesian, explain data categories/purpose, no account/server, external provider/OS/store distinction, retention/deletion, backup key loss, device limitations and contact route if distributed. User may correct/delete/export per v0.5; selective deletion overrides local audit retention, removes dependent personal copies and rollback; no guarantee of physical erase or deleting external copies. Full reset clears database and associated keys; interrupted reset resumes safely. Do not claim legal compliance: distribution/controller role, jurisdiction and store declarations reviewed Phase VII; no personal data sent to developer by default.

## Secure import, business integrity and code
Apply v0.5 PORTABLE_BACKUP_SPEC: bounded private copy, allowlisted header/KDF limits before allocation, AEAD authentication before parse, strict UTF-8 logical schema, duplicate keys/IDs, checked arithmetic and lengths, version compatibility and domain/FK constraints, no raw SQLite/SQL/ZIP/code, no remote URLs or executable policy. Authenticated data is still untrusted. Only bundled reviewed policies/catalog may prescribe; historical unknown variant read-only snapshot; future target requires current policy, gear, readiness and approval. Never carry old approval as automatically active. Use parameterized SQL, strict types, no eval/webviews, sanitized SVG only, bounded assets, no external resource loading. Reject impossible values but preserve factual out-of-policy training with flags; local auth does not turn unsafe target into valid prescription. Transaction/idempotency, exclusive maintenance, protected rollback, no destructive fallback. Separate error classes (auth, unsupported, storage, key unavailable) without sensitive detail. Dependency and release governance in SUPPLY_CHAIN_RELEASE_SECURITY.md.

## OS support and update policy
Define supported OS/API and patch expectations at Phase VII/architecture; do not claim all devices are secure. Unsupported environments must not receive unverified prescriptions; allow protected recovery/export when feasible. Do not implement time-based lockout or automatic deletion. Manual signed releases, release notes and trusted distribution are the update mechanism; local incompatible schema/content holds prevent unsafe operation but cannot learn about new vulnerabilities offline. MASVS-CODE-2 remains a partial/gap assessment, not automatically N/A. Document residual risk and review before release. See MASVS_CONTROL_MAPPING.md for the 24-control applicability matrix.

## MASVS/MASTG verification approach
OWASP MASVS control groups map to SP register. SUPPLY is project SDLC extension, not ninth MASVS group. Use MASVS controls and MASTG tests/techniques with applicable testing profiles at architecture/QA; freeze exact version/commit and test IDs then, record applicability, evidence and reviewer. No legacy MASVS L2 certification claim. Network TLS/pinning N/A conditional on proven no runtime networking; remote login/backend API controls N/A to current scope, local auth applicable. Resilience proportionate: OS signing, code integrity, no debug in release, optional local compromised-device warning; no mandatory remote attestation, invasive root detection or anti-debug arms race. No bypass of training safety. Verify applicable controls through static analysis, physical Android/iPhone tests, controlled instrumentation of own app, storage/backup review, traffic capture, malformed import fuzzing and known-answer crypto vectors. No production user data used. All planned, no tests executed.

## Requirement register
All Must except optional app lock activation itself; app must support it. SP IDs extend existing SEC requirements, not replace them.
| ID | Control family | Requirement |
|---|---|---|
| SP-001 | STORAGE | Encrypt all sensitive persisted data, including DB, journal/WAL, staging and rollback |
| SP-002 | STORAGE | Exclude private data from OS backups and transfer; verify actual platform behavior |
| SP-003 | STORAGE | Redact logs, crash reports, diagnostic exports and preferences |
| SP-004 | CRYPTO | Device-specific random 256-bit database data key, protected by OS key service |
| SP-005 | CRYPTO | Separate DB, wrapping, portable backup and release signing keys |
| SP-006 | CRYPTO | Evaluate encrypted SQLite integration and prove actual encryption is active |
| SP-007 | CRYPTO | Versioned key metadata and recoverable rotation |
| SP-008 | CRYPTO | Missing/invalidated keys fail closed without silent data deletion |
| SP-009 | CRYPTO | Use reviewed primitives and bounded approved parameters |
| SP-010 | CRYPTO | Fresh salt/nonce and exact authenticated header; no plaintext on failure |
| SP-011 | AUTH | Use native OS authentication for optional app lock; no app-stored biometric template or PIN |
| SP-012 | AUTH | Separate app lock session from device key availability; deny service operations while locked |
| SP-013 | AUTH | Relock on cold start, OS lock and configured background timeout; obscure recents |
| SP-014 | AUTH | Require fresh step-up for restore replace, full reset, export sensitive data, disable lock and key rotation |
| SP-015 | AUTH | Authentication cannot override domain safety or erase history automatically |
| SP-016 | AUTH | Biometric enrollment/passcode changes and fallback do not silently discard database |
| SP-017 | PLATFORM | Minimize permissions and exported components; allowlist entry points |
| SP-018 | PLATFORM | Treat external intents/URLs/file provider input as untrusted |
| SP-019 | PLATFORM | Use narrow file picker grants and private staging; prevent path traversal/TOCTOU |
| SP-020 | PLATFORM | Avoid sensitive screenshots/recents/clipboard/notifications where platform supports |
| SP-021 | PLATFORM | No embedded WebView/remote content or external script execution in V1 |
| SP-022 | NETWORK | Zero app-initiated network runtime including SDKs, analytics, DNS or update polling |
| SP-023 | NETWORK | No hidden cloud sync/remote config/auth; external provider user choice explicitly warned |
| SP-024 | CODE | Authenticate backup before parser; strict versioned logical schema and bounds |
| SP-025 | CODE | Validate imported records even if authenticated; never import arbitrary SQL/DB/code |
| SP-026 | CODE | Parameterize SQL and validate canonical units/IDs at service boundary |
| SP-027 | CODE | Exclusive maintenance and stale preview detection; atomic restore |
| SP-028 | CODE | Bound parser/crypto/storage resources and cancellation; fuzz |
| SP-029 | CODE | Version and validate bundled catalog and policy; no executable content imports |
| SP-030 | CODE | Pin dependencies, audit transitive/native artifacts and licenses |
| SP-031 | CODE | No debug/test secrets, debug bridges or unnecessary logs in release |
| SP-032 | RESILIENCE | Signed authentic releases, verify signer and artifact digest |
| SP-033 | RESILIENCE | Document root/jailbreak and tampering limitations; local signals non-authoritative |
| SP-034 | RESILIENCE | Keep safety/approval checks in domain/service layer; reject stale approvals |
| SP-035 | PRIVACY | Collect only necessary fields; optional sensitive fields and no device fingerprinting |
| SP-036 | PRIVACY | Selective deletion removes dependent personal copies; full reset cleans keys and files |
| SP-037 | PRIVACY | Offline clear privacy notice and meaningful export/restore confirmation |
| SP-038 | PRIVACY | No third-party tracking, ads, remote crash SDK or silent external sharing |
| SP-039 | SUPPLY | Least-privilege GitHub access, MFA and repository review gate |
| SP-040 | SUPPLY | Pin CI actions full SHA, restrict untrusted PR execution and secrets |
| SP-041 | SUPPLY | Generate SBOM, artifact digest and build provenance tied to reviewed source |
| SP-042 | SUPPLY | Separate signing credentials from source and untrusted build jobs; verify recovery |
| SP-043 | SUPPLY | Release signing and distribution platform requirements |
| SP-044 | SUPPLY | Vulnerability disclosure and incident response without private data |
| SP-045 | SUPPLY | No unapproved privileged repository changes or production release |
| SP-046 | PRIVACY | Verify app lock and deletion behavior with accessibility and interrupted flows |

| SP-047 | CODE | Supported OS and security patch policy; minimum OS/API matrix with outdated-device warning and recovery path |
| SP-048 | CODE | Manual authentic update process, local compatibility holds and explicit offline enforced-update gap |

## Security rules
SR-001 mandatory encryption independent of lock. SR-002 no plaintext or weak fallback. SR-003 key unavailable -> preserve encrypted data, recovery. SR-004 no embedded keys or credentials. SR-005 unique key purpose. SR-006 auth does not equal user approval. SR-007 locked denies private service calls. SR-008 fresh action-bound step-up. SR-009 no automatic wipe from auth failure. SR-010 no auth bypass of safety. SR-011 validate authenticated import. SR-012 no untrusted executable content. SR-013 unknown policy or variant holds future prescription. SR-014 no hidden network. SR-015 user chooses external destination. SR-016 no personal data in logs/repo. SR-017 deletion supersedes audit. SR-018 no false security/compliance claim. SR-019 no release unsigned/unverified. SR-020 no secrets in untrusted CI. SR-021 no unresolved critical/high exploitable release risk. SR-022 no admin changes without authorization. SR-023 no forced root/jailbreak wipe. SR-024 no automatic key recreation over existing data.

Decision DC-006 B approved: mandatory at-rest encryption, optional native app lock, step-up for sensitive actions, no mandatory remote attestation, minimal permissions/no runtime network, reviewed supply chain. Security defaults, timeout, no-credential tradeoff, library, platform API matrix, key rotation protocol, capture behavior and distribution pending validation. Phase VII product scope/release next. All tests planned.

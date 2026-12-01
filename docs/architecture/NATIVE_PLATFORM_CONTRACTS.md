# Native platform contracts — Phase IV design
No Kotlin/Swift/Dart interfaces created. Typed ports expose opaque handles/results, no raw secrets to UI; composition root owns adapters. Platform versions and actual capabilities not frozen.

| Port | Android candidate | iOS candidate | Contract |
|---|---|---|---|
| KeyProtection | Android Keystore AES-GCM wrap, inspect KeyInfo | Keychain device-only item | Create/open/rewrap/delete owned key, missing vs invalid typed, generation binding |
| AuthBroker | BiometricPrompt auth-per-use CryptoObject | LAContext + ACL-protected key operation | Native scope-bound opaque one-use capability, no boolean authority |
| ProtectedStore | App-private no-backup directory, native DB provider | Application Support, file protection and exclusion | Key before DB, close on protection unavailable, verify all sidecars |
| ControlPublisher | Native file sync/atomic replace/directory durability candidate | Native file coordination/sync and replacement candidate | Durable control/barrier state, fail if capability unproven |
| DocumentIO | SAF ACTION_OPEN_DOCUMENT / ACTION_CREATE_DOCUMENT | UIDocumentPickerViewController import/export, security-scoped access balanced | Narrow grants, bounded stream, no trusted path/length, readback capability |
| Lifecycle | Activity/process/OS lock state | Scene lifecycle/protected data unavailable | Conceal immediately, revoke pending private results, preserve in-flight atomic commit |
| Notifications | Optional local generic notification | UNUserNotificationCenter local generic | No health data, timer source DB, permission denial nonblocking |
| Diagnostics | Bounded local redacted status | Same | No external paths, key, identifiers or private text |
Android no INTERNET in merged release manifest, no broad storage, exported components minimal, allowlisted intents, cloud/D2D/cross-platform transfer rules where supported; allowBackup false alone not proof. Android 12–14 unlocked-device-required key caveat must be tested; actual OS auth combinations require device verification including credential fallback and lockout. No native tests have been executed. iOS no general internet permission; inspect entitlements, static/dynamic traffic, no iCloud/app-group or shared keychain; isExcludedFromBackup reapply and verify after creation/replacement; file protection class measured. No private pasteboard, generic notifications, Android FLAG_SECURE candidate; iOS app switcher conceal and capture response but cannot guarantee screenshot prevention. User provider choice may involve internet outside app; no app-originated outbound traffic. No persistent grant unless explicit reviewed need; release grant/stopAccessing on completion/cancel. Provider readback unavailable -> unverified, never claim success.
Error contract: canceled, permission_denied, credential_missing, auth_failed/expired, key_unavailable, protection_unavailable, provider_unsupported, resource_limit, io_failure, integrity_failure, unsupported_version, stale_context, maintenance_busy. No raw native exception or private path in logs. Native method invocation validates caller/session/operation scope, callbacks one-use and checked on return. No service-level auth bypass from route or direct platform channel.


2026-12-01: [native desk review](../feasibility/DATABASE_NATIVE_FEASIBILITY_DESK_REVIEW.md) clarifies lock-time file protection and key binding rotation; actual native proof/durability pending, no exact platform class or provider selected.


2026-12-01: [FV08](../feasibility/FV08_PLATFORM_FEASIBILITY_REVIEW.md) reconciles permission minimization, deferred notifications, backup/D2D, privacy manifest and distribution policy; no native implementation or physical evidence.

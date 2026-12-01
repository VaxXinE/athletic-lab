# Portable backup contract — v0.5 baseline contract; technical parameters proposed

DC-005 B approved 2026-12-01. DC-006 security overlay: require fresh native step-up before any sensitive decrypted preview/verification or export, and action-bound revalidation plus explicit confirmation before restore activation. No private disclosure on lock/background; no-credential policy per SECURITY_PRIVACY_GOVERNANCE.md. Discovery only, not final byte protocol or crypto implementation. Finalize exact serialization, library, test vectors and independent review in architecture/security. One primary device, full replace only, no merge, arbitrary SQLite/SQL/ZIP import.

## Logical payload
Strict UTF-8 JSON candidate (RFC8259): stable IDs, explicit units, schema version; include profile, gear, preferences except secrets, plan versions, actual history/revisions/partial session, recovery/restrictions, sport, measurements, decision events, historical exercise metadata and policy versions. Exclude user-deleted data, derived caches, logs, DB keys, passphrases, biometrics, install-specific identity/lock state, OS notification handles, bundled media/catalog binaries. Preserve retired variant history; hold unsupported active target. Timer semantic state may be restored paused, never stale notification. No personal metadata outside encrypted payload; generic filename .athleticbackup, extension not trust boundary.

## Crypto envelope candidate
| Layer | Proposed |
|---|---|
| Header | Magic/version/suite, bounded KDF params, salt, nonce, ciphertext length; authenticate exact header bytes as AAD |
| KDF | Argon2id RFC9106 memory-constrained profile: 64 MiB, t=3, p=4, random 16-byte salt, 32-byte key |
| AEAD | ChaCha20-Poly1305 RFC8439, 32-byte key, 12-byte nonce, full 16-byte tag |
| Random | Platform CSPRNG fresh salt/nonce per export; never reuse key/nonce |
| Payload | One authenticated snapshot, no compression in v1 |
| Passphrase | Long unique multiword phrase recommended; confirm twice; exact UTF-8 normalization specified/tested later, no silent trimming/case change |
Use vetted library, no homemade primitive. Backup key independent of at-rest DB key. No plaintext fallback or silent KDF downgrade. Allowlist suite and exact supported parameters before expensive work; benchmark on low-memory devices. Wrong passphrase/auth corruption generic error; bounded UI retry, no destructive lockout. Offline password guessing possible; no server/backdoor, lost passphrase means no decrypt. No secrets in logs/storage/clipboard automation; best effort buffer cleanup, no managed-runtime zeroization guarantee. AEAD does not prove provenance against someone with passphrase; authenticated payload still untrusted.

## Untrusted import
Candidate limits: 256 MiB encrypted and plaintext each, nesting <=32, string <=16 KiB UTF-8, aggregate <=1m records; validate representative 100k set workload and lower supported memory ceiling as needed. Single-message AEAD may be memory-heavy: require reviewed bounded implementation or lower measured cap; no unauthenticated bytes consumed by parser. Reject overflow/mismatched lengths/trailing bytes, duplicate JSON keys/IDs, unknown critical fields/enum/schema, invalid UTF-8, units/timestamps/FK, nonfinite numbers, arbitrary SQL or code. No compression/archive extraction or paths. Read one bounded private protected staged copy from picker (avoid provider mutation/TOCTOU), authenticate then parse/schema/domain checks. Preflight staging + new DB + rollback + journals; cancel safely. Private preview only after verification and native step-up; don't trust header metadata. No untrusted file opened as database.

## Export
User chooses backup, passphrase and destination, explicit warning about cloud provider; consistent read snapshot revision; validate serialization; encrypt in private staging; verify authentication/decode/counts; write new filename (no automatic overwrite); destination readback verification if available; otherwise written/unverified status, no reset of reminder. Record verified snapshot revision/time/counts/scope, not secret or external path in logs. Changed records after snapshot shown. Cancel/error/short write not success; warn partial external file may remain, clean staging. Verify Backup flow checks file/passphrase without modifying live data. No automatic export.

## Restore
Select -> bounded staging -> authenticate -> validate schema/migrate supported payload -> build protected staging DB -> integrity/FK/domain/count checks -> native step-up and private preview -> fresh activation step-up and explicit replace -> exclusive activation -> verify startup -> complete/rollback.
Preview authenticated snapshot time (not trusted clock), profile, counts, date range, incoming/current differences, newer local data at risk, active session, content gaps and deletion resurrection. With current data require verified protected rollback before replace, offer independent encrypted export first; if insufficient space refuse. Fresh install also confirms. Cancel before activation leaves live data unchanged. Changed revision after preview requires re-preview or freeze. No concurrent readers/writers during generation switch; recoverable activation journal/pointer protocol to be specified, no assumption simple rename is durable across multiple files. At all crash boundaries recover complete old or new verified generation with matching key and sidecars. Keep sole recoverable copy. Repeat import explicit replacement, never append. Preserve logical IDs; new install identity. Invalidate stale future approvals and revalidate current policy, gear and readiness; historic events retained. Active workout paused, timer and notification reset/reconfigured, no fabricated duration. Reconfigure local app lock. Report counts and gaps only after verification. No destructive fallback.

## Threat considerations
| Threat | Mitigation / residual |
|---|---|
| Phone loss/theft | Protected storage and separate backup; unlocked/compromised device residual |
| Leaked backup | KDF + AEAD; weak passphrase offline guessing residual |
| Hostile backup | Bounded parser, auth, schema and staging; fuzz/dependency review needed |
| Stale backup | Preview, explicit replace and rollback; intentional newer data loss possible |
| Interrupted restore | Recoverable activation; hardware failure not guaranteed |
| Full disk | Preflight/checked writes; capacity races remain |
| OS cloud or transfer | Explicit platform exclusions, verify actual behavior; user export/provider outside app control |
| Deleted data reappears | Warn before restore; no revocation of external copies |
| Lost key | Independent passphrase backup; no server rescue |
| CSV disclosure/injection | Explicit plaintext warning and formula neutralization; recipient outside control |

Android app-private internal storage; legacy fullBackupContent and current dataExtractionRules as applicable, exclude cloud/D2D and supported cross-platform transfer; inspect merged manifest and real vendor/device behavior; allowBackup=false alone may not disable D2D. iOS app-private Application Support, isExcludedFromBackup for DB/sidecars/staging/rollback, verify after replacement; evaluate Data Protection class and Keychain ThisDeviceOnly policy in Phase VI. No unnecessary iCloud entitlements/broad storage. OS exclusions not guarantee against compromised device. Encryption at rest protection outcome mandatory; encrypted SQLite implementation and key lifecycle not selected. Picker may expose network provider; prefer local and warn before explicit choice.

## CSV (Should)
Subset/date range, preview sensitive fields, plaintext warning, quote/escape and neutralize leading formula triggers including whitespace/control chars. UTF-8, explicit units and sides/date; no keys. No CSV restore in v1; portable encrypted snapshot is primary migration path.

# Technology feasibility and dependency admission — Phase I
Targeted official/upstream documentation reviewed 2026-12-01. No dependency installed, scripts executed, binaries downloaded, source audited exhaustively, benchmark or device test. Exact versions below are observed candidates, not lockfile. Runtime no network; build-time network separately controlled.

## Framework comparison (qualitative design judgment)
| Criterion | Flutter/Dart | Kotlin Multiplatform + Compose | React Native | Kotlin + Swift native |
|---|---|---|---|---|
| Shared domain/UI | High | High (Compose stable iOS/Android) | High | Low |
| Native security/file integration | Kotlin/Swift adapters | expect/actual/native adapters | Native modules | Direct OS API |
| Local relational stack | Drift + native sqlite candidate | Room/SQLDelight options require review | SQLite native modules need review | Native DB per platform |
| Test parity | Pure Dart fixtures + native tests | Shared Kotlin fixtures | TS fixtures + native tests | Two domain implementations or separate shared core |
| Solo maintenance | Favorable, judgment | Viable, more native toolchain coupling | Viable, JS/native ecosystem review | Highest duplicate effort |
| Risks | Native assets, release signing, plugin gaps | iOS interop/build/crypto parity | native dependency compatibility, runtime bridge/SDK surface | Divergent safety logic and duplicated QA |
Recommend Flutter-first, not because measured faster. KMP strong fallback; dual-native if native platform constraints justify duplicated UI; RN viable but no specific advantage for this scope. Do not assume team skills or device availability. Avoid web/PWA for V1 due to native key/backup and install requirements.

## Candidate stack / observed facts
| Component | Candidate | Observation and admission blocker |
|---|---|---|
| Flutter/Dart | Flutter 3.50 stable family / Dart 3.14 | Official docs matrix Android API24–37, iOS15–27; product Android12/API31, iOS18 candidate, not native dependency or owner support proof |
| Drift | 2.35.4 observed | Reactive relational mapping; verify exact SDK, generated code, transaction/migration, native source |
| sqlite3 | 3.9.2 observed | 3.x build hooks select bundled binary; ordinary SQLite default is unencrypted |
| SQLCipher | hook source sqlcipher candidate | Upstream hook docs list community edition builds; Drift encrypted NativeDatabase docs prefer sqlite3mc and warn direct SQLCipher setup no longer straightforward; prove ABI, initialization, crypto, iOS linking and native binary provenance |
| SQLite3MultipleCiphers | hook source sqlite3mc candidate | Drift documented preferred integration; separate cipher/format/license/security review, not automatic substitute for SQLCipher |
| Legacy sqlcipher_flutter_libs | reject for new 3.x approach | 0.7.0+eol; older package no longer required with Drift 2.32+/sqlite3 3.x |
| State | Riverpod 3.5.0 observed or SDK ChangeNotifier | No provider/domain coupling; compare code size, lifetimes, testability and dependencies Phase V |
| Navigation | go_router 18.1.5 observed or Navigator | Auth gate at service, not route alone; decide Phase V |
| Backup crypto | cryptography package candidate | Documents Argon2id and ChaCha20-Poly1305; native vs Dart behavior, exact RFC vectors, memory and security review pending; no homemade crypto |
| Local auth | local_auth candidate, native Kotlin/Swift | Native OS auth UI; not by itself cryptographic action binding; evaluate native separate auth-bound capability |
| File import/export | file_selector for open only if validated; native document APIs for save | Package support table lacks save location on Android/iOS; use scoped Android SAF create/open and iOS document export/picker; provider readback may be unavailable, label unverified |
| Media | bundled WebP / sanitized SVG, renderer to review | No remote or executable SVG; size/rights review |
| Notifications/time | native adapters, optional plugin later | Delivery best effort; no background polling or personal data in payload |

No fixed minimum supported OS claim until actual physical devices and dependencies checked. Mac/Xcode/Apple account and Android installation route unresolved. Package/bundle IDs not registered. No product license selected.

## Native database provider gate
Do not use deprecated libraries or standard SQLite as fallback. Upstream sqlite3 hooks document downloadable precompiled binaries, hashes and native SBOM/attestation; assess exact artifact and builder, OpenSSL native dependency on Android for SQLCipher build, license notices, SQLite version and CVEs, iOS packaging/linking, 16 KiB Android page alignment, no duplicated wrong SQLite symbols. Verify release build actual provider-specific probe (SQLCipher cipher_version or reviewed sqlite3mc probe), key set before any sensitive DB/schema read, correct key and wrong-key read, stock SQLite cannot read actual synthetic canary, journal/WAL/temp/rollback inspection, encrypted file on disk, re-open and migration. Fail-closed runtime check in release, not debug assert only. No plaintext conversion/temp dump. Phase III/IV select format and provider only after evidence and approval; portable backup independent. If neither works, reconsider native adapter or framework, do not weaken requirements.

## Feasibility experiments (plan only, require later explicit permission)
| ID | Experiment | Pass evidence | Risk |
|---|---|---|---|
| FS-01 | Confirm intended devices, OS patch, Mac/Xcode, signing route and budget privately | Supported candidate matrix and owner evidence, no IDs in repo | R10,R11,R12,R20 |
| FS-02 | Minimal synthetic release build on both OS with pinned native encrypted provider | Correct provider, wrong key/plain SQLite fail, encrypted DB/WAL/temp, release ABI verified | R08,R09 |
| FS-03 | Native key create/open/lock/invalidated and auth-bound step-up | No bypass, no automatic key recreation, old ciphertext preserved | R06,R09,R24 |
| FS-04 | RFC crypto vectors and logical backup Android/iOS roundtrip incl file-provider readback | Same logical values, tamper rejected, scoped grant, no verified claim without readback | R07,R16 |
| FS-05 | 100k synthetic set dataset, IO/KDF/parse under memory budget | Measure p95, peak memory and disk, no weakened durability | R18 |
| FS-06 | Inspect signed release network/permissions/backup rules | No attributed runtime traffic; actual OS transfer exclusions | R09,R14,R21 |
| FS-07 | Content/media pilot with synthetic sample | Rights and reviewed technique, size/accessibility budget | R02,R23 |
| FS-08 | Dependency/build provenance and signing feasibility | Source/version/licenses/scripts reviewed, pinned toolchain, artifact digest and native SBOM | R14,R20 |
All not run; no code or test artifacts created. Feasibility is a later authorization gate, not a task started now.

## Reference register
| Ref | Source | Use |
|---|---|---|
| AFREF-01 | [Flutter architecture guide](https://docs.flutter.dev/app-architecture/guide) | view model/repository separation |
| AFREF-02 | [Flutter supported platforms](https://docs.flutter.dev/reference/supported-platforms) | framework vs product support |
| AFREF-03 | [Flutter release notes](https://docs.flutter.dev/release/release-notes) | stable SDK family |
| AFREF-04 | [KMP platform stability](https://kotlinlang.org/docs/multiplatform/supported-platforms.html) | viable alternative |
| AFREF-05 | [React Native native platform](https://reactnative.dev/docs/native-platform) | native integration alternative |
| AFREF-06 | [Drift encryption](https://drift.simonbinder.eu/platforms/encryption/) | encrypted native executor, migration caveat |
| AFREF-07 | [sqlite3 hooks](https://github.com/simolus3/sqlite3.dart/blob/main/sqlite3/doc/hook.md) | native binaries, source choices, SBOM and provenance |
| AFREF-08 | [sqlcipher_flutter_libs](https://pub.dev/packages/sqlcipher_flutter_libs) | EOL |
| AFREF-09 | [Drift versions](https://pub.dev/packages/drift/versions) | observed version |
| AFREF-10 | [sqlite3 versions](https://pub.dev/packages/sqlite3/versions) | observed version |
| AFREF-11 | [Riverpod](https://pub.dev/packages/flutter_riverpod) | state candidate |
| AFREF-12 | [go_router](https://pub.dev/packages/go_router) | navigation candidate |
| AFREF-13 | [cryptography](https://pub.dev/packages/cryptography) | candidate primitives |
| AFREF-14 | [local_auth](https://pub.dev/packages/local_auth) | native prompt candidate |
| AFREF-15 | [file_selector](https://pub.dev/packages/file_selector) | mobile save API gap |
| AFREF-16 | [Flutter isolates](https://docs.flutter.dev/perf/isolates) | worker limits |
| AFREF-17 | [Flutter platform channels](https://docs.flutter.dev/platform-integration/platform-channels) | native adapters |
| AFREF-18 | [SQLCipher upstream](https://github.com/sqlcipher/sqlcipher) | native cryptographic provider candidate |
Reference review is not package security audit. Verify pinned source, maintainer, licenses, transitive/native scripts and advisories before executing anything. No untrusted scripts run.

## EG01 update 2026-12-01
Read-only source review supersedes older observed version candidates where different: see [candidate matrix](../feasibility/CANDIDATE_VERSION_MATRIX.md) and [native comparison](../feasibility/NATIVE_PROVIDER_COMPARISON.md). Flutter3.50.1 exact template inspected; sqlite3 3.9.2 recipe says SQLite3MC 2.7.1 vs changelog 2.7.0, SQLCipher4.20.0/OpenSSL4.1.0; both provider paths held pending provenance/advisory evidence. No install, no pin, no executable test.

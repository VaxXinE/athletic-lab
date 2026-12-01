# Dependency admission evidence — EG01 partial
DA01–09 retained. Selected read-only source/manifest review; no exhaustive line-level audit, no complete OSV query or resolved graph, no admission. All candidates remain candidate/partial source review, trial authorization none. 
## Selected manifest dependency edges (source versions, not resolved graph)
| Component | Declared direct dependencies / constraints |
|---|---|
| drift 2.35.4 | async ^2.10, convert ^3.1.1, collection ^1.15, meta ^1.3, stream_channel ^2.1, sqlite3 ^3.4, path ^1.9, stack_trace ^1.11.1, web ^1.0 |
| sqlite3 3.9.2 | collection ^1.15, ffi ^2.1, meta ^1.3, path ^1.8, web ^1.1, typed_data ^1.3.2, hooks ^2.2, code_assets >=1 <3, native_toolchain_c >=0.17.5 <0.20, crypto ^3.0.6 |
| drift_dev 2.35.3 | drift >=2.30 <2.36, sqlite3 ^3.0, sqlparser ^0.45, analyzer >=13 <15, build >=3 <6, source_gen >=3 <5, dart_style >=2.3.7 <4, yaml ^3.1, plus codegen/CLI helpers in source manifest |
| cryptography 2.9.0 | collection ^1.17, crypto ^3.0.3, ffi ^2.1, meta ^1.8, typed_data ^1.3 |
| flutter_riverpod 3.5.0 | riverpod =3.5.0, flutter/flutter_test SDK, collection ^1.15, material_ui ^1.0, meta ^1.15, state_notifier >=0.7.2 <2 |
| go_router 18.1.5 | collection ^1.15, cupertino_ui ^1.0, flutter/flutter_web_plugins SDK, logging ^1.0, material_ui ^1.0, meta ^1.7 |
Dart 3.14 falls within observed core SDK constraints, Drift's sqlite3 range admits 3.9.2 and drift_dev's Drift range admits 2.35.4; not solver proof. Review SDK-pinned package constraints, platform-specific federated plugins, generator and hook graph separately. flutter_test in riverpod declared dependencies and material_ui/cupertino_ui introduced graph surface; justify each before admission. Do not infer actual web/runtime traffic from package names; inspect reachable packaged code. No codegen needed for simple Riverpod or GoRouter use; avoid riverpod_generator/go_router_builder until demonstrated need. 
## Admission checks
| DA | Evidence obtained | Remaining |
|---|---|---|
| DA01 | candidate comparison and minimal stack rationale | owner review of exact trial graph |
| DA02 | 8 tag commits, official publishers, selected licenses/manifests, release activity | exact archive/source mapping, contributor/maintenance/security response history, notices for all |
| DA03 | four native release metadata hashes match tagged constants | actual archive/binary bytes, full lock graph, trusted attestations |
| DA04 | sqlite3 tagged build/description/download/workflow/SBOM source read | all transitive hooks and generators, native compile scripts and platform plugins; no script executed |
| DA05 | official SQLite WAL/CVEs, SQLite3MC known issues, OpenSSL November advisories | full version-specific GHSA/OSV/vendor advisory review and reachability/patch evidence |
| DA06 | Flutter template and published platform matrix, manifest constraints | actual SDK resolution, ABI/16KiB, both native targets and host inventory |
| DA07 | exact MIT Drift/sqlite3/SQLite3MC, BSD SQLCipher; package metadata other lanes | full distribution/license/NOTICE inventory including static OpenSSL, SDK and owner license |
| DA08 | planned FV03–08 only | no trials or tests |
| DA09 | no trial or pin approval | explicit decision after evidence |
## Crypto library lane
cryptography 2.9.0 documents Argon2id and ChaCha20-Poly1305; manifest and tag read, algorithm internals not exhaustively reviewed. Candidate production wrapper only after exact CV-001/002/009 including full ciphertext/tag, Argon2 version/lanes/optional secret+AD semantics, Unicode passphrase and resource bound. cryptography_flutter native platform delegation may not implement every primitive; determine concrete backend and fallback, do not treat same upstream wrapper as independent. PointyCastle 4.0.0 documents Argon2 and ChaCha20-Poly1305, separate candidate oracle only after independent source/algorithm/version/license review; exact release tag unresolved. An independently reviewed RFC9106 reference Argon2 implementation and RFC8439 library path are alternative oracle choices; exact versions deferred, no added native library without DA review. Do not bundle second library solely for tests in production. Preserve suite1 exact framing and CV-009 pending, no custom crypto or downgrade. Native Keychain/Keystore action-bound proof distinct from portable backup crypto. 
## State and routing
Riverpod leading trial candidate for scoped DI/reactivity, compare SDK ChangeNotifier and explicit DI for dependency and lifetime complexity. Use-case state tokens/generation and authorization enforced in service, not provider callback. GoRouter leading trial candidate with five-tab shell; compare Navigator, allowlisted routes, no unauthorized deep link bypass, no redirect write, destroy private state on lock. Both source manifests reviewed, not lifecycle behavior. Avoid codegen packages initially; review material_ui and cupertino_ui transitive needs. 
## Native auth/file/media
local_auth documents on-device prompt; result alone not cryptographic action proof. Prefer native narrow adapters; optional plugin only if exact proof contract met. file_selector 1.1.0 documents save location unsupported Android/iOS; cannot fulfill backup export by itself. Use Android SAF and iOS document export/picker with explicit scoped permission/readback and fail-unverified; no broad storage permission. No HealthKit/Health Connect/cloud/analytics SDK or remote assets. Prefer SDK image decoding, static WebP/PNG; no SVG dependency until reviewed. 
## Security dispositions
No claim zero vulnerabilities. No installed version graph, no application binary. Reported upstream defect may not be reachable in local-only typed-data design; never assert N/A without actual build/config evidence. Run comprehensive version+transitive advisory lookup and manual reachability as separate approved review before trial/production. No externally supplied SQL/database/WAL/archive imported; authenticated JSON still hostile, strict typed schema and limits. Hold source/provenance/license uncertainty and any relevant unresolved security blocker. See native comparison and blocker register.


[Controlled readiness source delta](EG01_CONTROLLED_READINESS_SOURCE_REVIEW.md): exact additional manifests, selected crypto/auth/picker source and license evidence; both providers HOLD; no dependency admitted, no runtime proof.


2026-12-01: Provider source consolidation: mandatory MAC verification, no sensitive debug, exact artifact/config and ancillary evidence; both providers HOLD. SDK-first dependency comparison candidate only, no admission. [Review](TF02_TF03_PROVIDER_CONSOLIDATION.md)


2026-12-01: Three exact source candidates and selected license/API blobs, direct Dart edges and Libsodium release archive metadata reviewed; full graph and actual binary proof pending, no admission. [Review](H0_H1_SOURCE_AND_HOST_PREFLIGHT.md)

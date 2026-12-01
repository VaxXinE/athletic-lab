# Candidate version matrix — snapshot 2026-12-01, not dependency freeze
Exact observed versions are candidates; latest tags may change. No resolver run, no SDK downloads, no dependency graph lock or artifact acquisition. SDK range compatibility is necessary, not sufficient. Source commit dates are not publication dates. 
| ID | Component | Exact observed candidate | Publisher / upstream | License evidence | Compatibility / disposition |
|---|---|---|---|---|---|
| CVM01 | Flutter | 3.50.1 | Flutter team / flutter/flutter | BSD-3-Clause (upstream license family, full notices pending) | tag ae9b586f; candidate |
| CVM02 | Dart | 3.14.0 bundled | Dart team | BSD-3-Clause (SDK notices pending) | use bundled SDK, not independent upgrade |
| CVM03 | Gradle | 9.5.0 | Gradle / Flutter template | Apache-2.0, distribution notice pending | tagged template; wrapper hash and JDK review |
| CVM04 | AGP | 9.3.1 | Google / Flutter template | Android SDK/tool terms and component notices pending | AGP 9.3 requires Gradle 9.5.0, JDK17 minimum; actual selected host JDK pending |
| CVM05 | Kotlin Gradle plugin | 2.4.20 | JetBrains / Flutter template | Apache-2.0 family | built-in Kotlin vs legacy plugin integration review |
| CVM06 | Android NDK | 28.2.13676358 | Google / Flutter template | SDK terms / component notices pending | r28; 16KiB prebuilt checks mandatory |
| CVM07 | Android SDK | compile36 / target36 / min31 candidate | Google | SDK terms | Flutter framework min24 differs from product min31; target policy recheck |
| CVM08 | Xcode | 26 or 27 family, exact patch deferred | Apple | proprietary developer terms | actual host/device SDK support; Xcode27 macOS26.6+; choose supported stable patch after inventory |
| CVM09 | drift | 2.35.4 | simonbinder.eu / simolus3/drift | MIT exact tag | Dart >=3.10 <4, sqlite3 ^3.4.0 |
| CVM10 | sqlite3 | 3.9.2 | simonbinder.eu / simolus3/sqlite3.dart | MIT exact tag | Dart >=3.10 <4; native provider and hooks HOLD |
| CVM11 | drift_dev | 2.35.3 | simonbinder.eu / simolus3/drift | MIT repo, exact package notices pending | dev-only; drift >=2.30 <2.36, sqlite3 ^3.0, analyzer >=13 <15 |
| CVM12 | build_runner | 2.17.1 observed | Dart publisher / dart-lang/build | license exact tag pending | dev-only; exact analyzer/build solver review |
| CVM13 | SQLCipher CE | 4.20.0 | Zetetic / sqlcipher/sqlcipher | BSD-3-Clause exact LICENSE.md | SQLite 3.54.1; Android OpenSSL hold |
| CVM14 | SQLite3MC | 2.7.1 upstream | Ulrich Telle / utelle/SQLite3MultipleCiphers | MIT exact tag | SQLite 3.54.1, package metadata mismatch hold |
| CVM15 | OpenSSL | 4.1.0 source recipe; patched version/backport TBD | OpenSSL project | Apache-2.0 per SBOM recipe | hold bundled Android SQLCipher until advisory review |
| CVM16 | cryptography | 2.9.0 | dint.dev / dint-dev/cryptography | Apache-2.0 package metadata | Dart >=3.3 <4; Argon2id/ChaCha20-Poly1305 candidate only |
| CVM17 | cryptography_flutter | 2.3.4 | dint.dev / dint-dev/cryptography | package license/notice verify exact tag | optional; native delegates may fall back, not independent oracle |
| CVM18 | pointycastle | 4.0.0 | bouncycastle.org / bcgit/pc-dart | MIT publisher metadata | comparison/oracle candidate only; release tag lookup 4.0.0 failed; exact source and algorithm independence unresolved |
| CVM19 | flutter_riverpod | 3.5.0 | rrousselGit/riverpod | MIT package metadata | Dart ^3.12, Flutter >=3.0, riverpod exactly 3.5.0; material_ui and state_notifier review |
| CVM20 | go_router | 18.1.5 | flutter.dev / flutter/packages | BSD family, exact package license pending | Dart ^3.12, Flutter >=3.44; material_ui and cupertino_ui review |
| CVM21 | local_auth | 3.0.2 | flutter.dev / flutter/packages | BSD family, exact package notice pending | optional prompt only, cannot prove action-bound authorization |
| CVM22 | file_selector | 1.1.0 | flutter.dev / flutter/packages | BSD family, exact package notice pending | open only candidate; mobile save unsupported per documented feature table |
| CVM23 | native adapters | SDK Kotlin/Swift, exact OS API/toolchain deferred | Google/Apple | SDK terms | scoped auth/key and document API, not generic plugin substitution |
| CVM24 | media | SDK WebP/PNG, SVG optional deferred | Flutter SDK | SDK notices | no new renderer needed before pilot |
| CVM25 | SQLCipher 5.0.0-beta.1 | pre-release comparison only | Zetetic | upstream terms | reject for baseline: incompatible format/defaults, upstream beta warning |
| CVM26 | sqlcipher_flutter_libs | legacy EOL lane | simolus3 | not reviewed for admission | reject new sqlite3 3.x integration |
## Tagged source identity (retrieved via GitHub read API)
| Upstream tag | Commit SHA | Commit date UTC |
|---|---|---|
| flutter/flutter 3.50.1 | ae9b586f34a8443573f82ef57c3bf914a908cbf7 | 2026-11-19 |
| simolus3/drift drift-2.35.4 | 7e8d7c262ba3858377d9d1464eec1160ad31cf2c | 2026-11-08 |
| simolus3/sqlite3.dart sqlite3-3.9.2 | ba8a8f13cdd8eb1507df66ba0a23b9b4c9e3c48d | 2026-11-22 |
| sqlcipher/sqlcipher v4.20.0 | 355d4db92d3404e71faa8088d071a71d767807f4 | 2026-10-26 |
| utelle/SQLite3MultipleCiphers v2.7.1 | 1bc3b686f5306cd110d364b253a30c3b0bf80b32 | 2026-11-15 |
| rrousselGit/riverpod flutter_riverpod-v3.5.0 | 7a02bedc149ef35311d856993e5bb76e528dd036 | 2026-11-06 |
| flutter/packages go_router-v18.1.5 | fe573ec21fea7002da893964bec02025f7535c23 | 2026-11-30 |
| dint-dev/cryptography cryptography-v2.9.0 | 87f42fad6f7f120feb8e47854164016ceac3dfd0 | 2025-11-21 |
Release activity is a maintenance signal, not maintainer vetting, independent audit or security warranty. PointyCastle last observed package 4.0.0 (older release), no inference of abandonment. Resolve exact tags and publisher archive/source correspondence, hashes, NOTICE and full transitive licenses for all rows before trial. No project source license selected.


2026-12-01: five additional exact candidate tag manifests (CVM11/12/17/21/22) located; [source delta](EG01_CONTROLLED_READINESS_SOURCE_REVIEW.md) records commit/blob identities and constraint overlap. No archive identity, resolved graph or pin approval.

# DEV06.2 — Provider compatibility matrix
2026-12-02; review baseline 9041856dcb0203b038694e49b61e7dd32a759256; authorization DEV06_2_OWNER_AUTHORIZATION.md. Read-only, not new selection. Exact versions below are archived candidates from 2026-12-01 CVM09/10/13–15, not a claim of newest versions or reverified artifact identities. ADR-006 remains open. Sources pinned in ../feasibility/TF02_TF03_PROVIDER_CONSOLIDATION.md, NATIVE_PROVIDER_COMPARISON.md, NATIVE_BINARY_PROVENANCE_REVIEW.md, CANDIDATE_VERSION_MATRIX.md, DEPENDENCY_ADMISSION_EVIDENCE.md and DATABASE_NATIVE_FEASIBILITY_DESK_REVIEW.md.
## Candidate matrix (P01–P08 existing provider gates)
| Dimension | SQLCipher CE 4.20.0 | SQLite3MC 2.7.1 | Disposition / gate |
|---|---|---|---|
| Integration | sqlite3 3.9.2 explicit sqlcipher hook | same package explicit sqlite3mc hook | Both conceptual FFI fit, no hook executed; P01/02 |
| Drift 2.35.4 | same candidate relational API | same | Archived constraints compatible on paper; no resolved graph; P01 |
| SDK | archived candidate Dart >=3.10 for sqlite3/Drift | same | Sandbox declares >=3.6 and Flutter >=3.27; cannot infer minimum compatibility; no manifest edit; P01 |
| Native source | archived commit 355d4db92d3404e71faa8088d071a71d767807f4 | archived commit 1bc3b686f5306cd110d364b253a30c3b0bf80b32 | actual linked identity absent; P01/03 |
| SQLite base | 3.54.1 per archived metadata | 3.54.1 per archived metadata | actual patch mapping absent incl WAL-reset fix; P03 |
| Cipher candidate | SQLCipher4 AES-256-CBC + per-page HMAC | nonlegacy chacha20 + Poly1305 verification | exact config/raw-key semantics and page settings unapproved; P02 |
| Keying | independent random 32-byte generation DEK, verified raw-key/salt semantics | same DEK policy, provider-specific raw extraction | no key material, no passphrase/URI/log; P02/07 |
| Header/MAC | plaintext header 0, HMAC enabled | plaintext header 0, nonlegacy, hmac_check enabled; debug data macros off | read effective per-connection settings; never disable integrity for speed; P02/04 |
| Cipher integrity | cipher_integrity_check + structural/FK/semantic checks | authenticated reads + corruption negatives + structural/FK/semantic checks | not interchangeable pragmas; P04 |
| Android crypto recipe | archived OpenSSL 4.1.0 advisory reachability unresolved (EB08) | bundled cipher/config/recipe verification; no claim no crypto dependencies | P01/03/08 |
| Version discrepancy | exact artifact still unknown | archived changelog 2.7.0 vs recipe 2.7.1 (EB07) | reconcile actual attested build; P01/03 |
| Stable transaction | SQLite relational transactions, FK/uniqueness candidate | same | both need actual WAL/FULL, writer, receipt/crash oracles; P05 |
| Ancillary data | DB/WAL/journal/SHM/temp/stage verification | same | SHM metadata not presumed encrypted; inspect actual files and VFS; P04 |
| Native targets | Android arm64 4/16 KiB; iOS arm64 | same | actual binary alignment/linkage/runtime absent; P06 |
| Backup/rekey | protected generation replacement and logical backup | same | no raw DB interchange, no in-place rekey assumption; P07 |
| License | BSD-3-Clause archived exact source + transitive notices | MIT archived exact source + embedded notices | no distribution clearance; P08 |
| Performance | no representative measurements | no representative measurements | same valid workloads/resource budgets, not raw binary sizes; P08 |
| Admission | HOLD | HOLD | no P gate closed, no winner |
## Evidence strength
Existing E0 source/metadata: four arm64 asset digest texts matched tagged constants, not independently hashed bytes. E1 exact archive/graph/notices; E2 source/builder/materials/SBOM/attestation/effective build defines; E3 packaged and actual loaded identity; E4 adverse security/durability/resource tests; E5 independent QA/security and owner selection remain pending. No artifact acquired in this review. Do not use metadata sizes as performance evidence. Do not accept a generic SQLite version string alone or assume an unknown pragma worked. Explicitly reject default/plain/system fallback, unsupported external link, legacy sqlcipher_flutter_libs, SQLCipher beta baseline, disabled MAC/debug keys or unknown cipher. Neither provider inherits portable AEAD validation; K-DB independent of K-BACKUP. No FIPS claim.
## Public API cross-check (2026-12-02, documentation only)
- https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html — explicit source choices, default plain sqlite3; digest checks described, not executed; latest docs not exact pinned tag.
- https://www.zetetic.net/sqlcipher/sqlcipher-api/ — provider-specific cipher_integrity_check, compatibility, HMAC and header options.
- https://utelle.github.io/SQLite3MultipleCiphers/docs/configuration/config_sql_pragmas/ and https://utelle.github.io/SQLite3MultipleCiphers/docs/ciphers/cipher_chacha20/ — distinct cipher selection and verification settings; confirm exact version registry, do not copy SQLCipher configuration.
- https://www.sqlite.org/pragma.html — integrity_check excludes FK errors; FULL WAL adds commit sync, not device durability proof.
- https://www.sqlite.org/wal.html and https://www.sqlite.org/tempfiles.html — sidecars, checkpoint, transaction/temporary file limitations; no multi-file generation atomicity.
- https://developer.android.com/guide/practices/page-sizes — ELF/packaging alignment plus runtime on 16 KiB; native OS page size distinct from database page size.
This cross-check verifies API-level semantics only; no fresh full advisory sweep, package/version upgrade, binary identity, or source audit. Existing advisory blockers require exact candidate-specific revalidation at separately approved acquisition/trial.
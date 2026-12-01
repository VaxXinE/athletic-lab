# Dependency admission execution plan — no packages admitted
DA01–09 from Phase VII binding. Read-only planning first; exact versions observed in historical TECHNOLOGY_FEASIBILITY are not pinned. No repository scripts, package hooks, package installation, dependency resolver or native build executed. Exact upstream commit, maintainer activity, LICENSE, advisories and graph need review at EG01; do not infer package security from docs or popularity.
| Candidate lane | Compare | Critical admission evidence |
|---|---|---|
| Flutter/Dart | pinned supported stable, fallback KMP only if blocker | official support/actual device, toolchain compatibility, SDK provenance |
| Relational | Drift + sqlite3 native | migration/transaction semantics, generated code, lockfile and build hooks |
| Encryption A | SQLCipher via reviewed native integration | upstream crypto format/license, actual native patch/source, ABI, provider probe, full encrypted sidecar |
| Encryption B | SQLite3MultipleCiphers via sqlite3 hook | explicit chosen cipher/settings, native upstream patch/source, format compatibility/security review, same tests as A |
| Backup | reviewed Argon2id + ChaCha20-Poly1305 library candidates | independent vectors, actual implementations not just wrappers of same library, memory/bounds, no weaker fallback |
| State | Riverpod vs SDK ChangeNotifier/explicit DI | scoped lifetimes, no policy logic in providers, minimal graph |
| Navigation | go_router vs Navigator | guarded route lifecycle, service authorization separate |
| Auth | native Kotlin/Swift vs plugin where sufficient | exact cryptographic proof/capability semantics, enrollment/credential recovery |
| File | SAF / iOS document APIs; picker plugin where suitable | bounded scoped grants/readback, no provider automatic upload |
| Media | bundled WebP/PNG; sanitized static SVG if admitted | no executable path, rights, decode/memory cap |
## Candidate admission stages
DA01/02 necessity, alternatives, canonical repository/package publisher, exact tagged source, license/NOTICE, maintenance evidence and owner. DA03 exact version+commit/hash, dependency graph incl native libraries, resolved lockfiles later; inspect provenance and actual download origin. DA04 review hooks, shell/native build scripts, generated code, network/permissions/SDK and artifacts before executing anything. DA05 dated advisory check (upstream security, OSV/GHSA and native source), actual SQLite linked source ID and backport patch; verify actual binary in FV03. DA06 actual SDK/ABI/16KiB and both platforms. DA07 license obligations, no assumed license for own public repo; review distribution. DA08 scoped trial evidence, synthetic regressions and security; actual delivered binary checks deferred. DA09 owner-approved exact dependency and review date, rollback/replacement plan, revalidate on change. 
Status transitions: candidate -> source-reviewed -> trial-approved -> trial-evidence-reviewed -> pinned/admitted for implementation -> release-verified. Every transition requires evidence and authorization where applicable. Unresolved source/license/script/security/compatibility = hold/reject, not score offset. No weighted score can waive mandatory gate. Compare providers only after both meet same hard gates; then weigh maintenance, performance, size, native complexity and migration. No automatic provider replacement for existing encrypted data; logical portable backup remains independent.
## Official references rechecked 2026-12-01 (selected)
- [Drift encryption](https://drift.simonbinder.eu/platforms/encryption/): documents sqlite3mc native integration; this does not establish comparative security or provider admission. SQLCipher still candidate.
- [SQLite WAL](https://www.sqlite.org/wal.html): WAL-reset bug and fixed/backported releases; exact linked fork source evidence required, not package version inference.
- [Flutter platforms](https://docs.flutter.dev/reference/supported-platforms), [Android 16KiB](https://developer.android.com/guide/practices/page-sizes): framework support vs actual native ABI.
- [RFC9106](https://www.rfc-editor.org/rfc/rfc9106.html): memory-constrained recommended Argon2id profile; actual production profile interoperability and resource evidence pending.
- [MASTG tests](https://mas.owasp.org/MASTG/tests/): living catalog; exact immutable revision/profile not selected.
Other source links retained in baseline; no exhaustive source/license/advisory audit or versions selected in this turn. At execution recheck date and exact upstream commits; no download or run of suspicious script. 

EG01: read-only review approved; see DEPENDENCY_ADMISSION_EVIDENCE.md, CANDIDATE_VERSION_MATRIX.md and NATIVE_BINARY_PROVENANCE_REVIEW.md. No package admitted or trial-authorized, full graph and advisories pending.

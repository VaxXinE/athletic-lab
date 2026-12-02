# CP-A2 — Exact artifact/configuration readiness (read-only)
2026-12-02; baseline 70b0c67b132726d768bd62003531575fe000180f; scope CP_A2_B3_B5_OWNER_AUTHORIZATION. No acquisition or execution. Existing CVM, DEV06.2/2A and TF02/03 remain authoritative candidate records, no version upgrades.
## Pinned source re-read
| Candidate | Pinned commit/path | Observed blob SHA | Delta |
|---|---|---|---|
| sqlite3 3.9.2 | ba8a8f13cdd8eb1507df66ba0a23b9b4c9e3c48d sqlite3/lib/src/hook/compile/description.dart | fab7efb3bdf9e6714b560115e94198e99a515347 | explicit sqlcipher/sqlite3mc branches 68–71; reject test and default/plain paths |
| SQLCipher CE4.20.0 | 355d4db92d3404e71faa8088d071a71d767807f4 src/sqlcipher.c | 2d474b5ef4c761a10c0afe4647ae4f98222149b7 | flags 119–127 HMAC+LE page; defaults 299–302 header0/HMAC SHA512/KDF SHA512, memory security default off; backend selection conditional 86–90 |
| SQLite3MC2.7.1 | 1bc3b686f5306cd110d364b253a30c3b0bf80b32 src/cipher_chacha20.c | 2a16f829c27c2fd5f938ecb9a568ee3e5356c74a | conditional legacy default, raw extraction at 164, page tag check conditional 300, sensitive debug at 305–312 |
| SQLite3MC2.7.1 | same commit src/cipher_common.h | ac7eedafeedd12fab0058124d8f1fe9286bb5f68 | exact archived source identity matched; effective compile flags unproven |
All four connector-reported blob SHAs match archived records; not binary hashing or independent signature verification. Source defaults not effective profile. SQLCipher memory security flag requires separate review of allocation coverage and overhead; not a substitute for native key lifetime controls. Explicit nonlegacy, MAC on, header zero, sensitive debug off for MC. No executable PRAGMA/key profile; exact page size, raw-key syntax, per-connection ordering, VFS and effective settings remain open.
## Exact artifact metadata (unchanged archive evidence)
| Asset | Expected SHA256 metadata | Bytes |
|---|---|---:|
| libsqlcipher.arm64.android.so | 56c2becb045f23c4b0c168a3dae8ff2f560a90e3284bf551ee40d7d574af5faa | 5942968 |
| libsqlcipher.arm64.ios.dylib | 95cc87d197794eacecb4d5d1c2b424183a4a5ec31874f0e97690427c77ffadc9 | 1757904 |
| libsqlite3mc.arm64.android.so | 3ab76d9fea855e7499e960d9dd9bd68bc0343a148c6e302bbfdd62dd51726ea4 | 2151792 |
| libsqlite3mc.arm64.ios.dylib | 0ca442c8314bfa1499f07ddb4097156d634cc56d0ff65048a039c0c865b55dc1 | 1947296 |
Expected bytes not independently fetched/hashed; origin redirect policy, archive identity, approved acquisition caps, verified attestation/SBOM and exact graph remain unset. No allowlist authorization. Candidate Drift2.35.4/sqlite3 3.9.2 SDK compatibility still requires exact graph.
## Targeted advisory check (public source, 2026-12-02)
SQLite https://www.sqlite.org/changes.html and https://www.sqlite.org/wal.html confirm upstream 3.51.3 WAL reset fix; linked fork patch/actual source proof absent. OpenSSL https://www.openssl-library.org/news/vulnerabilities-4.1/index.html search index includes affected 4.1.0 before 4.1.1; direct page fetch failed (cache miss). Do not claim complete CVE enumeration or applicability; EB08 stays open, require exact linked patch/config/reachability and advisory text review. SQLite3MC https://github.com/utelle/SQLite3MultipleCiphers/blob/main/CHANGELOG.md public index describes rekey issue #309 fix; moving main not proof exact candidate contains fix. EB07 version discrepancy and rekey semantics still open. No provider upgrade or choice. 
## Admission disposition
A01 archived partial with four pinned source matches; A02–A08 open; A09 not run; A10 open. P01–08 HOLD. Next actual evidence: independently reviewed graph/archive/origin and caps, signed provenance and actual artifact digest, exact advisory matrix, exact config and oracle approval, then separate scoped trial authority under original EG gates. No new paper phase required solely to repeat these gaps. H0–H2 deferred; no diagnostics; no source runtime/manifest change, native code, install, resolver, hook, trial, CI/signing, production freeze or expense. 20 TF/14 EB/10 DD/6 EC/R17 open, 0/950 product checks. Independent review not obtained.
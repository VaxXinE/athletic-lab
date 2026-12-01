# TF04/TF05 native security and durable control — exact candidate v0.2
2026-12-01; pinned b7b2a038c3b860a70c4eb29aa86478862cfaf320. EA-CONTRACT only. Existing Balanced Native Protection baseline, zero cost and both OS scope preserved. This is a proposed byte-layout and failure contract for independent review, not implemented protocol, validated native primitive, code, generated binary record or freeze.
## Key/authorization separation
K-DB random32 per generation; Android nonexportable K-WRAP AES-GCM wrapping with fresh IV, iOS device-only Keychain DEK; K-META independent control MAC; K-AUTH per-use scoped proof; K-BACKUP suite1 ephemeral; K-SIGN external developer custody. No shared keys or device ID/PIN-derived DEK. Native CSPRNG, verified immutable provider metadata and lifecycle, no raw key across UI channels or logs. Android CryptoObject auth-per-use distinct from timeout key; exact API/device support incl device credential fallback must be proved, not inferred from boolean. setUnlockedDeviceRequired caveats API31–34 require reviewed alternative/hold, no silent disable or security equivalence. iOS userPresence access-control can allow biometric or passcode; Secure Enclave signing candidate is not DEK storage and not automatically equivalent to Keychain read + native broker. Distinguish optional lock activation and mandatory encryption. Without supported native credential, sensitive operation held; no custom PIN, forced reset or UI success fallback.
Candidate action descriptor exact typed identity: action code, installation/generation ID, deletion epoch, snapshot revision, operation ID, immutable preview/scope digest, destination-selection ID nullable only nonexport, fresh challenge, foreground/session epoch and native monotonic expiry. Native canonical encoding and challenge size proposed32 random bytes, expiry60s candidate; exact action enum/encoding still pending. Native broker owns proof and one-use in-memory handle; UI cannot construct proof. Validate exact action/owner/epoch/context before consumption; consume once even on failed admitted action. Late callbacks discarded; lock/background/OS lock/restart invalidate handle and private result; no wall-clock expiry extension. Scope and expected revision rechecked within writer admission. L2 domain approval independent of auth. Urgent public guidance available even when store inaccessible.
## Durable control format gap
Baseline ALCTRL01 proposed fields total166 bytes incl MAC, but contains no explicit predecessor digest or referenced barrier identity. Highest valid sequence alone cannot prove newest record when later record is torn/missing. Propose review-only ALCTRL02 v2 (not a shipped migration) and separate ALBARR01 v1. All unsigned BE; IDs canonical16 raw UUID bytes, all-zero reserved only allowed absent sentinel; checked seq/epoch monotonic and no overflow; flags0; unknown versions/op/phase reject. MAC full HMAC-SHA256 via vetted native/library, domain separation via distinct magic and version, K-META independent. Hash SHA256 of complete authenticated record incl MAC for linking; no keys or personal facts. No crypto generated.
| Control v2 offset | Bytes | Field |
|---:|---:|---|
|0|8| ALCTRL02 |
|8|2| version2 |
|10|8| sequence |
|18|16| installation ID |
|34|16| operation ID |
|50|1| op (baseline0–6) |
|51|1| phase (baseline0–4) |
|52|16| active generation |
|68|16| candidate generation or zero |
|84|16| rollback generation or zero |
|100|8| deletion floor |
|108|8| active epoch |
|116|8| candidate epoch (0 iff absent) |
|124|8| rollback epoch (0 iff absent) |
|132|2| flags0 |
|134|32| predecessor full-record digest (zero only explicit bootstrap) |
|166|8| referenced barrier sequence |
|174|32| referenced full barrier digest |
|206|32| MAC over first206 bytes |
Total238 bytes. Barrier record proposal:
| Barrier offset | Bytes | Field |
|---:|---:|---|
|0|8| ALBARR01 |
|8|2| version1 |
|10|8| barrier sequence |
|18|16| installation ID |
|34|16| operation ID |
|50|1| kind 0 genesis,5 delete,6 reset |
|51|1| state 0 genesis,1 committed |
|52|16| sanitized candidate ID or zero for reset/genesis |
|68|8| deletion floor |
|76|8| target epoch |
|84|32| previous barrier digest (zero only genesis) |
|116|32| digest of prepared control (old barrier bound; zero only genesis) |
|148|32| immutable verified candidate metadata digest (zero for reset/genesis) |
|180|32| MAC over first180 bytes |
Total212 bytes. Genesis must be explicitly verified bootstrap with both expected slots initialized and authenticated; exact bootstrap op ID/zero semantics and generation metadata record format still require review. Candidate metadata must bind installation/generation/epoch/provider suite, key version/alias and immutable generation identity; never arbitrary path. Digest not of mutable DB content; stage verification evidence needs own immutable binding and write exclusion. No circular dependency: prepared control references old barrier; committed barrier references prepared control; subsequent switch references new barrier. No raw data or selected deleted-record IDs. These proposed records stay local, excluded from portable payload. No claim replay resistance against complete authentic state rollback by compromised OS. Missing, torn or unexplained slot cannot be treated as blank/safe; design needs durable anchor/initialization and independent fault proof. If OS semantics cannot establish expected latest state, recovery-only, not guessed old Ready.
## Publication protocol and recovery rules
Single serialized maintenance gate: close admission, drain writes/readers, close and checkpoint verified DB per provider, stage independent generation and key, verify encrypted structure/domain/deletion scope and immutable stage identity, persist and read back PREPARED. Publish via reviewed same-directory temporary, file sync, atomic replace, directory durability where supported, readback exact authenticated bytes. API docs alone not proof of power-loss durability. Ordinary switch preserves old barrier and matching eligible rollback; deletion/reset independently commit new barrier BEFORE selecting candidate/retiring keys. Point of no return is durable barrier; uncertainty about commit => recovery-only, cannot cancel or disclose old data. After barrier, switch/cleanup can resume; old epoch below floor never selected even if only readable copy. No key retirement before verified allowed replacement and barrier. Ready only after required cleanup and protected active startup; reset cleanup must retain enough authenticated marker/key until verified complete; OS uninstall/reinstall/orphan Keychain cases require exact native lifecycle, cannot claim perfect detection when all markers gone. Never silently recreate existing data on missing key/marker.
| Fault boundary | Candidate disposition |
|---|---|
| Before verified prepare, old control and barrier fully coherent | old authoritative; discard only nonsole staging after review |
| Prepared, barrier unchanged and no ambiguous newer write | explicit resume/cancel, old eligible; no private stage disclosure |
| Barrier publish torn/missing/unexplained | recovery-only until verified state, no old assumption |
| New committed delete barrier + old control | verify bound sanitized stage, complete switch; otherwise protected recovery |
| New reset barrier, partial cleanup | continue reset cleanup, no onboarding/old generation |
| Ordinary switch, new invalid | only explicit reviewed eligible rollback with matching complete key+DB and epoch >= floor; fresh operation namespace, no automatic resurrect |
| Active valid, cleanup pending | no training/private disclosure until verified cleanup required by policy |
| Both authentic slots reverted by compromised OS | outside baseline guarantee, document residual; no hardware monotonic counter claim |
Record sequence/predecessor only covers retained adjacent slots; cannot prove missing later record, full authentic rollback, key loss or durability. Independent barrier redundant copies and trusted platform durability must be proven, not asserted; if not, redesign or block. No actual sync/rename/key API exercised. Existing seven-day ordinary rollback retention candidate not applied to deletion; external backup resurrection only explicit warned restore with new generation. 
## Trace and evidence
TF04/05, SP011–016/027/034/036, DL011–016/021–024, UC41–47, SAT/DBT/AST existing planned cases: test actual authenticator combinations, foreground expiry, duplicate/mismatch intent, staged control/barrier tears at every write/sync/replace/readback/key operation, ambiguous epoch, old-valid/new-invalid, reset/orphan and credential removal. Independent security and QA review must resolve descriptor encoding, generation metadata, genesis, exact per-kind phase/flags and publication anchor before executable plan or freeze. Public references: https://developer.android.com/reference/android/hardware/biometrics/BiometricPrompt.CryptoObject ; https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder ; https://developer.apple.com/documentation/security/secaccesscontrolcreateflags/userpresence ; https://developer.apple.com/documentation/security/restricting-keychain-item-accessibility ; https://developer.apple.com/documentation/Security/protecting-keys-with-the-secure-enclave . All gates open.

2026-12-01: Native v0.3 decision review proposes ALGEN001/ALANCH01 and ALCTRL03 direct metadata binding; ALBARR01 retained. Exact descriptors, genesis/anchor durability and independent review remain blocked. [Decision review](TF04_TF05_NATIVE_METADATA_ANCHOR_DECISION.md)

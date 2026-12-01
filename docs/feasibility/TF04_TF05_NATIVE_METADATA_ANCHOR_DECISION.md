# TF04/TF05 native metadata and initialization anchor — candidate v0.3
2026-12-01; pinned a756fe98846b182d1df3a45ec0d7ff0d55bbe45d. EA-READ/EA-CONTRACT documentation only. Refines ALCTRL02 (238 bytes) and ALBARR01 (212 bytes) candidate, no shipped predecessor/migration. Preserve independent K-DB/K-WRAP/K-META/K-AUTH/K-BACKUP/K-SIGN. No native operation, crypto, diagnostic, binary record or test executed. These layouts and stop conditions are proposed for review, not approved technical decisions.
## Alternatives and recommended boundary
A: highest authenticated A/B sequence only — reject, cannot distinguish lost/torn newer deletion. B: authenticated file records plus independently published expected-state anchor and durable intent, with protected key witness — recommended candidate under uncompromised OS and independently verified durability; fail closed on ambiguity, not a monotonic hardware counter. C: assume hardware monotonic counter/key-store multi-file transaction — reject unsupported assumption; reconsider only if exact cross-platform primitive and evidence exist. Android Keystore stores/uses cryptographic keys, not a general transaction journal; iOS ThisDeviceOnly prevents migration to other devices but may restore to same device. Neither proves atomic sync with application files or rollback resistance. A key witness cannot detect complete authentic state rollback. If B cannot meet crash safety under realistic power-loss/storage faults, hold or redesign, not relax deletion protection.
## Immutable per-generation metadata (ALGEN001 v1 candidate, 236 bytes)
All unsigned BE, UUID16 raw, nonzero installation/generation UUID, no arbitrary path or user data. K-META HMAC-SHA256 full tag, distinct magic/version. SHA256 digests are exact bytes of independently specified reviewed descriptors/records, not arbitrary JSON reserialization.
| Offset | Length | Field |
|---:|---:|---|
| 0 | 8 | ALGEN001 |
| 8 | 2 | version1 |
| 10 | 16 | installation ID |
| 26 | 16 | generation ID |
| 42 | 8 | local generation epoch (positive) |
| 50 | 2 | provider family candidate 1 SQLCipher,2 SQLite3MC |
| 52 | 2 | provider format profile ID (1 candidate per family, no selected cipher configuration) |
| 54 | 4 | K-DB/wrapping binding version positive |
| 58 | 1 | key storage kind 1 Android wrapped,2 iOS device-only |
| 59 | 1 | flags0 |
| 60 | 8 | staged source revision (portable safe integer domain) |
| 68 | 32 | exact provider configuration descriptor digest |
| 100 | 32 | creator build/provenance evidence descriptor digest |
| 132 | 32 | key binding descriptor digest (NOT DEK hash) |
| 164 | 8 | sealed staging DB ciphertext length, positive within reviewed device limit |
| 172 | 32 | sealed staging DB ciphertext SHA256 |
| 204 | 32 | HMAC over first204 bytes |
Total236. Key alias/item derived from installation+generation+key version in private native namespace, not import or metadata path. Android digest binds authenticated wrapped-key record (IV/ciphertext/tag/AAD identity), iOS digest binds canonical private key item locator/expected accessibility class, not key bytes. Correct key proven by native retrieval and provider integrity, not locator digest. Descriptor byte encoding, exact provider format/config registry and wrapping-record layout must be agreed independently; no generic digest of unspecified structure at implementation. Creator artifact evidence is historical identity, NOT a requirement that future admitted readers have same executable digest; reader must explicitly support exact format/config and pass migration/compatibility contract.
Stage seal is creation-time identity only. Exclusive writer, checkpoint/close under admitted provider, no residual required WAL/journal; validate protected DB and semantic data, close read-only verifier without modifying stage, inspect sidecars, sync DB and relevant directory; if verification changes bytes reseal and revalidate before PREPARED. If cannot safely reduce to one closed DB file, revise seal to exact bounded file roster before admission; never delete required WAL merely to fit spec. Bind SHA256(full authenticated metadata) to barrier and prepared control via reviewed generation reference check; ordinary switch also checks immutable metadata and seal before activation. Do not recompute creation seal against active mutable DB or require it match after legitimate writes; runtime uses provider integrity/current store_meta binding. Existing ALCTRL02 lacks direct metadata digest; recommend control v2 extension below before freeze.
## Control metadata binding correction (proposed ALCTRL03)
ALCTRL02 fields offsets0..205 unchanged except magic ALCTRL03/version3; add active_metadata_digest at206..237, candidate_metadata_digest at238..269, rollback_metadata_digest at270..301 (zero iff corresponding generation absent), full MAC at302..333 over first302. Total334 bytes. Do not silently change v2 semantics or accept both unreviewed. Previous digest chain hashes full record including MAC. Active may be zero only explicit bootstrap-prepared/reset phases; exact phase matrix below. Barrier ALBARR01 unchanged; its prepared-control digest and sanitized candidate metadata digest now bind the exact prepared stage. No circular reference: PREPARED references current barrier; barrier references PREPARED and stage metadata; SWITCH references new barrier. Immutable metadata digests remain stable for generation. Ordinary rollback uses existing metadata and current integrity, not original stage seal.
## Publication anchor (ALANCH01 v1, 246 bytes candidate)
Two expected anchor copies in protected app-owned excluded storage, independently authenticated with K-META; not a trusted hardware counter. Steady state both exact same bytes; no largest-valid-wins on disagreement. Anchor protects expected record identity and in-flight intent. Sequence increments for new intent and stable publication, checked no overflow. Fixed intent holds exact old and proposed new control/barrier pairs; no arbitrary filename or health data. Anchor itself requires reviewed file durability and retained key witness. No infinite chain of anchors claimed.
| Offset | Length | Field |
|---:|---:|---|
| 0 | 8 | ALANCH01 |
| 8 | 2 | version1 |
| 10 | 8 | anchor sequence |
| 18 | 16 | installation ID |
| 34 | 16 | operation ID |
| 50 | 1 | state 0 stable,1 pending,2 reset_cleanup |
| 51 | 1 | transition 0 bootstrap,1 ordinary/control,2 deletion,3 reset |
| 52 | 8 | old control sequence |
| 60 | 32 | old control full-record digest |
| 92 | 8 | old barrier sequence |
| 100 | 32 | old barrier full-record digest |
| 132 | 8 | new control sequence |
| 140 | 32 | new control full-record digest |
| 172 | 8 | new barrier sequence |
| 180 | 32 | new barrier full-record digest |
| 212 | 2 | flags0 |
| 214 | 32 | MAC over first214 bytes |
Total246. Stable old/new pairs identical; pending pairs bind exact authenticated bytes, not mtime. Ordinary control transition leaves barrier pair equal; delete/reset transition advances barrier and monotonic floor; genesis old pairs zero only explicit initialization intent, new pairs valid. Native anchor sequence not portable, no user identifier other than random local installation ID. Exact copy placement/atomic replacement/directory durability on each OS unresolved; two files on same storage are not independent failure domains. Do not claim redundancy suffices.
## Bootstrap and phase matrix
| Phase | Required state | Recovery |
|---|---|---|
| Verified empty | no owned keys, protected files, marker, unexplained error or pending removal; all supported checks successful; no proof possible after complete OS removal | explicit first onboarding only; old backup restore separately |
| Bootstrap intent | explicit operation, fresh installation ID, native K-META witness, protected initialization record; create genesis barrier seq0 floor0 and candidate epoch1; active absent before first switch | interrupted known intent resumes reviewed bootstrap, never creates second generation; orphan/unexplained key/file recovery-only |
| PREPARED create | active absent, candidate+metadata nonzero, rollback absent, genesis barrier verified, no private Ready | stage seal verified; bind first switch anchor |
| READY | active+metadata nonzero, candidate absent; rollback optional only ordinary retention, active epoch >= floor; control/barrier/anchor exact | verify active DB/key/current store metadata, credential/privacy gates before Ready |
| PREPARED normal | active and distinct candidate known, rollback only eligible by policy, old barrier | old selectable only when exact stable anchor confirms no pending barrier ambiguity, resume/cancel reviewed operation |
| SWITCH_COMMITTED | active selected candidate, candidate absent, rollback if eligible; committed barrier matches | verify active, cleanup/Ready transition |
| CLEANUP_PENDING | active selected (delete sanitized only), old below floor not rollback; cleanup list derived from owned namespace not personal row IDs | no private disclosure until mandatory cleanup; finish then publish Ready |
| RESET_COMMITTED | active/candidate/rollback absent, reset barrier and floor durable; anchor reset_cleanup | complete owned cleanup, no training/onboarding; retire final witness only after verified no prior data |
Bootstrap genesis: ALBARR01 seq0, kind0/state0, operation ID = explicit bootstrap operation, candidate zero, floor0,target_epoch0, previous/prepare/stage digest zero; candidate ALCTRL03 first seq1 with predecessor zero and genesis digest; initial anchor pending old pairs zero, new expected genesis+first control; no ordinary old state. Both anchor copies stable only after successful publication and readback. Exact bootstrap intent record before K-META creation still needed: a crash between key creation and first authenticated marker may be indistinguishable from orphan; recovery-only is acceptable, automatic fresh onboarding is not. If all witnesses lost via uninstall/OS reset, cannot prove historical deletion; disclose limitation. No separate retained personal tombstone.
## Publish/reconcile protocol (candidate, no executable operations)
1. Serialize maintenance and close private admission; derive complete exact candidate records and verify stage/metadata; old expected control/barrier and both stable anchors coherent. Before any changed control/barrier, publish pending anchor copies via reviewed same-directory temp, file sync, atomic replace, directory durability, readback. If either copy fails, STOP, no changed pair published. Pending is not permission for additional mutation.
2. For ordinary transition publish exact control; for deletion/reset publish independent barrier FIRST, verify durable readback, then exact control referencing it. Do not retire keys below floor before committed barrier and verified sanitized generation (reset exception explicit scope). Never cross irreversible boundary while approval stale or lock revoked before admission. In-flight admitted irreversible completion follows recovery protocol, never broadens scope.
3. Verify new pair, stage/key/current generation and required cleanup. Publish stable anchor copies binding new pair. Each cleanup/Ready control change requires own anchor transition. No Ready until exact copies and active state coherent. Readback alone not proof power-loss durability.
4. If copies differ, missing, invalid, pending or pair mismatches: recovery-only; verify all retained authenticated records, exact pending intent, floor and current key/stage. If new barrier authenticated and valid, treat deletion irreversible, only finish exact bound operation; if old only and uncertainty about attempted publication, no automatic old activation or cancellation. If independent evidence establishes no irreversible barrier was committed, explicit fresh auth and reviewed resume/cancel may be offered. If evidence insufficient preserve ciphertext and recovery help. Do not reconstruct lost expected records from guesses. Exact native durable anchor/intent evidence remains blocker.
5. Ordinary valid rollback is explicit, reviewed, eligible generation epoch >= committed floor, matching key and DB; new command namespace and fresh authorization. Reset cleanup retains enough authenticated key/witness to finish; no final marker/key deletion until verified absence; final retirement crash ambiguity held. No promised hardware anti-rollback or physical erase.
## Acceptance criteria / residual gates
FE013–016 and existing SAT/DBT/AST: verify exact descriptor/key identity and supported credential combinations; stale/late/duplicate action denied; every metadata/anchor/slot write, sync, replace, readback, barrier and key retirement fault; missing/mismatched copies even if old authenticated; old valid/new invalid after delete never ready; prepared stage ciphertext mutation rejected; active legitimate writes not compared to creation seal; unsupported version/provider/metadata never plaintext; bootstrap orphan and reset marker ambiguity recovery-only; verify actual OS no-backup/file protection after replacements and no real data. Independent security/data/QA must validate phase matrix, descriptor formats, anchor durability and recovery liveness before provider/native experiments or freeze. More records do not prove safety. 
Source recheck: https://developer.android.com/privacy-and-security/keystore ; https://developer.apple.com/documentation/security/restricting-keychain-item-accessibility ; https://developer.apple.com/documentation/security/ksecattrsynchronizable . Key-store semantics only, no publication guarantee. All TF04/05 open.
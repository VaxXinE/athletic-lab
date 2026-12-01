# Phase IV threat refinement — planned
Extend, not replace, existing TH-001–020 and 24-control MASVS mapping. These are threat scenarios, not observed vulnerabilities. All open verification; no certification. STRIDE S spoofing/T tampering/R repudiation/I disclosure/D denial/E elevation. MASVS family mapping is planning, Phase VII current MASTG starting IDs mapped in ../qa/MASVS_MASTG_VERIFICATION.md; immutable catalog/profile freeze still required; MASVS-CODE-2 offline update gap remains.
| ID | STRIDE | Scenario | Mitigation / residual | Source | MASVS family |
|---|---|---|---|---|---|
| TS01 | S | Forged local auth callback | Native crypto operation + scoped broker; service verifies | SP-011/014 | AUTH |
| TS02 | T | Swap wrapped DEK across generation | AAD binding, authenticated metadata and DB generation check | SP-004/007 | CRYPTO |
| TS03 | T | Modify cipher/provider or select plaintext | Pinned provider and fail-closed probe | SP-001/006 | STORAGE |
| TS04 | I | Leak keys via managed memory/logs | Minimal lifetime, no logs/bridge raw key to UI; residual process compromise | SP-003/005 | CRYPTO |
| TS05 | D | Biometric re-enrollment invalidates key | Separate auth key and DEK; native fallback/recovery | SP-008/016 | AUTH |
| TS06 | T | Replay step-up for different destination or revision | Action descriptor, one use, monotonic expiry, generation/epoch | SP-014 | AUTH |
| TS07 | I | Background callback discloses preview | Conceal, revoke, stale callback rejected | SP-013/020 | PLATFORM |
| TS08 | T | Provider mutates file after preview | Single immutable staging copy, bind preview and revision | SP-019/027 | CODE |
| TS09 | D | Attacker header triggers extreme KDF/alloc | Exact suite and checked limits before work | SP-024/028 | CODE |
| TS10 | T | Authenticated malicious logical data | Strict schema/domain constraints; current trusted catalog only | SP-025/029 | CODE |
| TS11 | I | Backup destination leaks plaintext or false verified | AEAD before external write, readback receipt only | SP-010/019 | STORAGE |
| TS12 | T | Crash during control publication mixes keys/DB | Authenticated generation selection, fault matrix, no guessing | SP-007/027 | STORAGE |
| TS13 | T | Deleted data resurrected via rollback | Durable deletion floor, fail closed, explicit external restore | SP-036 | PRIVACY |
| TS14 | D | Cleanup deletes sole key or copy | Verify candidate and recovery before retirement; no auto wipe | SP-008 | STORAGE |
| TS15 | I | OS backup/transfer copies private files | Exclude all generations/sidecars and verify actual devices | SP-002 | PRIVACY |
| TS16 | R | Misleading audit of auth/progression | Decision events separate, local audit not nonrepudiation | SP-015/034 | RESILIENCE |
| TS17 | E | Untrusted intent bypasses authorization | Allowlisted routes, native service validates scope | SP-017/018 | PLATFORM |
| TS18 | I | Dependency/runtime outbound traffic | No INTERNET Android; iOS traffic and dependency review | SP-022/038 | NETWORK |
| TS19 | T | Old authentic metadata rollback by compromised OS | Document residual, no absolute rollback resistance; ambiguous state fail closed | SP-033 | RESILIENCE |
| TS20 | D | Provider memory pressure during single AEAD | Measured smaller cap, cancellation, no KDF downgrade | SP-028 | CODE |

## Reference register (review 2026-12-01)
- [Drift encryption](https://drift.simonbinder.eu/platforms/encryption/) and [SQLCipher API](https://www.zetetic.net/sqlcipher/sqlcipher-api/index.html): provider candidates, not pinned native validation.
- [SQLite WAL](https://www.sqlite.org/wal.html): native patch and sync constraints.
- [Android KeyGenParameterSpec](https://developer.android.com/reference/android/security/keystore/KeyGenParameterSpec.Builder): key restrictions and Android 12–14 caveats.
- [Android biometric auth](https://developer.android.com/identity/sign-in/biometric-auth): auth-per-use candidate.
- [Android Auto Backup](https://developer.android.com/identity/data/autobackup): cloud/D2D and supported transfer rules.
- [Android DocumentsProvider](https://developer.android.com/reference/android/provider/DocumentsProvider): picker boundary.
- [Apple device-only Keychain](https://developer.apple.com/documentation/security/ksecattraccessiblewhenunlockedthisdeviceonly), [Apple Keychain authentication](https://developer.apple.com/documentation/localauthentication/accessing-keychain-items-with-face-id-or-touch-id), [Secure Enclave](https://developer.apple.com/documentation/security/protecting-keys-with-the-secure-enclave): key storage and auth constraints.
- [Apple document picker](https://developer.apple.com/documentation/uikit/uidocumentpickerviewcontroller): scoped resources.
- [RFC9106](https://www.rfc-editor.org/rfc/rfc9106), [RFC8439](https://www.rfc-editor.org/rfc/rfc8439), [RFC8259](https://www.rfc-editor.org/rfc/rfc8259): primitives and JSON.
- [OWASP MASVS](https://mas.owasp.org/MASVS/): control families, not compliance.
No exhaustive source/native binary audit or device experiment.

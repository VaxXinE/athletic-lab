# Phase IV native security acceptance — planned only
58 checks; CV-001–010 are fixture definitions referenced by checks, not extra executed tests. Synthetic data, both physical platforms and release builds required. Evidence source/native version/device/OS, action, expected/actual, reviewer, redacted artifacts; no software tests run.
| ID | Scenario | Expected | Trace |
|---|---|---|---|
| SAT-001 | Prove encrypted provider and ancillary files | Wrong key/provider fails closed; synthetic plaintext canary inaccessible | ARQ-094 |
| SAT-002 | Independent random DEK per generation, distinct key purposes | No reused DEK, backup/signing not local keys | ARQ-095 |
| SAT-003 | Bind wrapped key and metadata to generation | Cross-generation substitution rejected; ciphertext preserved | ARQ-096 |
| SAT-004 | Optional lock capability independent of mandatory encryption | Lock off still encrypted; locked service denies private calls | ARQ-097 |
| SAT-005 | Conceal and revoke lifecycle capability | Late private callback after background cannot disclose | ARQ-098 |
| SAT-006 | Fresh native cryptographic step-up and scoped one-use capability | Wrong action/revision/destination/replay denied | ARQ-099 |
| SAT-007 | Credential/enrollment changes preserve data | Auth key invalidation does not recreate DEK | ARQ-100 |
| SAT-008 | No-credential path requires enrollment for sensitive operations | No fake success or wipe | ARQ-101 |
| SAT-009 | Recoverable rewrap and DEK rotation | Crash retains matching usable generation/key | ARQ-102 |
| SAT-010 | Verify OS exclusions and private staging | Cloud/D2D/transfer fixture contains no private canary | ARQ-103 |
| SAT-011 | No runtime networking or hidden provider access | Release traffic and manifest/entitlement review | ARQ-104 |
| SAT-012 | Exact allowlisted envelope and KDF/AEAD | Header length/suite validated before KDF; standard vectors pass | ARQ-105 |
| SAT-013 | Fresh salt/nonce and exact passphrase bytes | No repeat nonce on fresh encryption, no implicit normalization | ARQ-106 |
| SAT-014 | Bound untrusted file, authenticate before parser | Oversize/overflow/tampered tag rejected | ARQ-107 |
| SAT-015 | Strict payload allowlist and semantic checks | Authenticated duplicate/orphan/unknown fields rejected | ARQ-108 |
| SAT-016 | Immutable staged file and revision-bound preview | Provider changes or stale preview do not mutate live DB | ARQ-109 |
| SAT-017 | Destination verification scope accurate | No readback -> unverified and reminder not reset | ARQ-110 |
| SAT-018 | Portable replacement preserves history, invalidates approvals | Cross-platform repeat restore no duplication or auto apply | ARQ-111 |
| SAT-019 | Recoverable exclusive generation switch | Fault matrix yields complete old/new or protected recovery | ARQ-112 |
| SAT-020 | Independent deletion/reset barrier | No automatic recovery below committed deletion floor | ARQ-113 |
| SAT-021 | Deleted safety or dose evidence held unknown | No resurrection or extra progression headroom | ARQ-114 |
| SAT-022 | Narrow native entrypoints and document grants | Untrusted intent/channel cannot bypass auth | ARQ-115 |
| SAT-023 | No private data in logs/control records | Inspect synthetic canary and error paths | ARQ-116 |
| SAT-024 | Measured resource cap on both devices | 100k workload fits or revise design; no weaker crypto | ARQ-117 |
| SAT-025 | Explicit residual risk and independent safety gate | Auth cannot override domain; no absolute anti-tamper claim | ARQ-118 |
| SAT-026 | Optional CSV plaintext warning and safe encoding | No formula injection or import path | ARQ-119 |
| SAT-027 | Review native source provenance, patch and licenses | Actual release binary verified before admission | ARQ-120 |
| SAT-028 | Accessible security/recovery confirmation | Lockout and error flows usable without private disclosure | ARQ-121 |
| SAT-029 | WAL native patch unknown | Reject admission | ARQ-094 |
| SAT-030 | iOS orphan item after uninstall | No silent key reuse | ARQ-096 |
| SAT-031 | Background occurs between picker and auth | Fresh scope-bound auth after return | ARQ-099 |
| SAT-032 | Callback boolean forged | No capability | ARQ-099 |
| SAT-033 | Token expires mid-preview | No private disclosure until reauth | ARQ-099 |
| SAT-034 | Android 12–14 unlocked-device-required caveat | Verify supported behavior; no silent loss | ARQ-100 |
| SAT-035 | No OS credential and key inaccessible | Recovery guidance; no bypass reset | ARQ-101 |
| SAT-036 | Kill after new alias creation | Retain sole usable key | ARQ-102 |
| SAT-037 | Replacement loses exclusion attribute | Block protected ready until reverified | ARQ-103 |
| SAT-038 | CV-001/CV-002 standard vectors | Full match | ARQ-105 |
| SAT-039 | CV-003 64-byte header | Exact bytes and total length | ARQ-105 |
| SAT-040 | CV-009 independent full suite | Pending generation, no release until verified | ARQ-105 |
| SAT-041 | Unicode composed/decomposed passphrase | Distinct bytes | ARQ-106 |
| SAT-042 | Truncated, extra bytes or oversized length | Reject before allocation/KDF | ARQ-107 |
| SAT-043 | Tag invalid | No parser access | ARQ-107 |
| SAT-044 | Imported reviewed flag for unknown variant | History only, hold prescription | ARQ-108 |
| SAT-045 | Duplicate escaped key or exponent number | Reject | ARQ-108 |
| SAT-046 | Preview then new committed workout | Repreview required | ARQ-109 |
| SAT-047 | Provider partial write | No verified receipt; warn partial file | ARQ-110 |
| SAT-048 | Imported active timer | Paused/reset, no stale OS handle | ARQ-111 |
| SAT-049 | Kill after PREPARED | Old valid generation remains | ARQ-112 |
| SAT-050 | Kill after switch | Matching new or eligible old only | ARQ-112 |
| SAT-051 | Barrier durable, old control selected | Complete sanitized switch or recovery, never old | ARQ-113 |
| SAT-052 | Ambiguous/missing barrier state | Fail closed | ARQ-113 |
| SAT-053 | Reset interrupted after key deletion | Resume cleanup | ARQ-113 |
| SAT-054 | Deleted dose ledger | Unknown budget; no positive additions | ARQ-114 |
| SAT-055 | Untrusted deep link while locked | No private action | ARQ-115 |
| SAT-056 | Native exception contains path | Redacted error only | ARQ-116 |
| SAT-057 | KDF memory exhaustion | Reject/cancel safely without downgrade | ARQ-117 |
| SAT-058 | Authorized unsafe load | Safety hold wins | ARQ-118 |
No release with unresolved safety/critical/high exploitable risk. Exact MASTG test IDs, full wire vectors, native crash protocol, crypto library and benchmark remain open. Independent review before implementation/release as appropriate. 

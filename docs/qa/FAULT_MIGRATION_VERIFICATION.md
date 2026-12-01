# Fault injection, database migration and recovery verification — planned
Use only synthetic databases and owned test devices. No code or experiments now. Test before/after each explicit durability boundary with controlled failpoint harness, plus externally induced process kill in signed RC; never inject production private data. Distinguish app process crash from power loss, storage corruption and OS compromise. RPO zero acknowledged commits under ordinary crash on healthy storage only; actual hardware/power loss not universally guaranteed. Confirm receipt and expected logical snapshot after reopen with provider/key verification, FK, integrity and semantic checks. No false claim fsync proved by kill test alone.
| ID | Boundary | Fault | Expected oracle |
|---|---|---|---|
| FI01 | Before transaction / after begin | process kill | No committed mutation; previous actual intact |
| FI02 | After actual row before components/timer/receipt | kill/IO failure | Whole transaction rollback, no partial phantom |
| FI03 | After durable commit before UI receipt | kill/lost response | One committed effect, same intent reconciled |
| FI04 | During partial side confirm and draft race | kill/reorder | Last committed side retained; no duplicate or stale draft |
| FI05 | Busy/full disk/long reader/checkpoint | bounded fault | No false ack, bounded queue/WAL, preserve valid history |
| FI06 | Before stage create or during encrypted copy | kill/full disk | Old valid store retained; safe cleanup |
| FI07 | Migration step after partial transform | kill/constraint failure | Stage rejected, old generation intact |
| FI08 | After staged integrity/semantic verification | kill | Old selected until publication; no mixed key |
| FI09 | Control temp write/sync/replace/directory sync each | kill/torn record | Authenticated complete selection or safe recovery |
| FI10 | After prepared, before switch | kill | Old valid authoritative unless deletion barrier committed |
| FI11 | After switch, before startup check | kill/corrupt candidate | New verified or eligible reviewed old; no automatic deletion rollback |
| FI12 | Barrier publication at each slot boundary | kill/torn/missing | Once durable floor committed, no old selection; ambiguity fail closed |
| FI13 | After deletion barrier before sanitized activation | kill | Complete verified sanitized switch or recovery only |
| FI14 | Cleanup old DB/sidecar/keys/cache each | kill/permission error | Cleanup pending; no private display or resurrection |
| FI15 | Reset intent before/during key removal | kill | Resume verified reset; no new onboarding until cleanup |
| FI16 | Auth key invalidation/DEK loss/KEK rewrap | OS change/kill | Separate auth, preserve sole usable key/ciphertext |
| FI17 | Backup partial write/readback failure | provider short IO | Unverified/failed, reminder unchanged |
| FI18 | Restore stale preview or source changed | race | Reject activation, original unaffected |
| FI19 | Memory limit during KDF/parse/decode | pressure/cancel | Bounded failure, no crypto downgrade |
| FI20 | Clock/reboot/timezone during timer | time anomaly | Uncertain or paused/reset, no fabricated elapsed |
| FI21 | Old worker publishes after deletion/lock/restore | reorder | Discard token; no stale private display |
| FI22 | Control records authentic but old (lab simulated rollback) | controlled replay | Residual compromised OS limitation documented; ambiguous state recovery, no false hardware antirollback claim |
Run every relevant boundary on both actual platforms/provider, repeatedly with deterministic seeds (candidate 10 per boundary/device plus targeted worst-case), record exact failpoint, acknowledged operation ledger, before/after logical digest and private synthetic canary, recovery classification. Fault hooks excluded from production artifact; for real signed build external interruption, disk pressure and ordinary OS lifecycle separately. Do not turn off FULL durability, modify auth, disable OS security or assume emulator file semantics. No destructive test on real profile. 
## Migration matrix
First schema 1 proposed, zero shipped schemas; do not invent historic DB v0.1–0.8. Before shipping retain immutable schema fingerprints, versioned migration registry, signed artifact/source and synthetic historical fixture for every shipped version. For every supported old schema/payload version -> latest, exercise all forward steps and cumulative path; same version reopen; unsupported future read blocked; downgrade refuses write; malformed and missing key fail closed. Test oldest/current, retired catalog/unknown comparison, corrections, side outcomes, unknown/zero, historical local days, decisions and dose budget, deleted evidence, app-lock setting, timer, stale receipts, optional fields. Verify stable logical IDs, effective actual, frozen targets, provenance, expected record transformations, order and date, no accidental policy change. Validate schema fingerprint + user_version consistency + provider integrity + FK + domain and logical roundtrip oracle. Row counts may change only per reviewed transform; independent exact expected mapping. No destructive fallback, no real-data migration until gate.
Cross-platform portable matrix: each supported envelope/payload version Android->iOS and reverse, same-platform restore, wrong passphrase, tag/header corruption, duplicate keys/IDs, size/memory cap, unsupported future, repeat replace, stale preview, external backup older than deletion (warn, explicit consent), active session paused. CV-009 end-to-end vector still open, two independently reviewed implementations and exact nested schema required before freeze. 
Rollback distinction: app binary rollback only when platform signer/version policy permits and schema compatibility explicitly proven, otherwise signed forward fix. Protected previous DB generation is local recovery, not independent backup; deletion/reset barrier overrides retention. No mixing DB/WAL/key, no automatic old data resurrection, no raw SQLite import. Full disk preflight and cleanup, independent recovery copy not discarded as sole usable. 

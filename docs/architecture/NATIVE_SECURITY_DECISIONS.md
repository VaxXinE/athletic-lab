# Phase IV decision register — approved direction
ARD-003 explicitly approved 2026-12-01; Phase III approved design baseline. ARD-004 approved 2026-12-01: Balanced Native Protection: mandatory encryption, optional native app lock, action-bound step-up, portable passphrase backup and deletion-aware generation recovery; provider and exact versions open. No application code/spike.
| ID | Decision candidate | Freeze gate |
|---|---|---|
| SD-01 | Independent generation DEK, separate wrap/meta/auth/backup keys | Native key lifecycle review |
| SD-02 | SQLCipher vs sqlite3mc remain candidates | Source/provenance/cipher config/ABI tests |
| SD-03 | Android native auth-per-use and iOS access-controlled key operation | OS combinations and credential fallback |
| SD-04 | One-use action/revision/epoch/destination bound handle | Native service integration proof |
| SD-05 | 64-byte v1 envelope, Argon2id + ChaCha20-Poly1305 | Memory cap, independent full vectors |
| SD-06 | Exact UTF-8 passphrase, no normalization | Interoperability tests |
| SD-07 | Portable logical allowlist, strict nested schema | Freeze all typed shapes and enum registry |
| SD-08 | Authenticated generation control and independent deletion floor | Native durability/marker design and fault injection |
| SD-09 | Scoped document I/O and verified readback | Device/provider matrix |
| SD-10 | No plaintext fallback, no auto wipe, no silent downgrade | Security review |
| SD-11 | OS exclusions and zero runtime traffic | Actual signed release checks |
| SD-12 | Residual compromised-OS/rollback and offline update limitations | Independent risk review |
Phase IV approved design baseline; SD-01–12 technical proposals subject to review, not final wire/implementation approval. Open exact cipher profile, full payload schema, full suite golden vector, control barrier native durability, final auth combinations, actual devices and memory. R06/R07/R08/R09/R16/R17/R18/R21/R24 remain open. Phase V design authorized by owner; no executable feasibility spikes.

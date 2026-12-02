# DEV06.2A WP04/WP06 — Provider configuration and artifact checklist
2026-12-02; 870ac401bf75d0695a63d97ab090d7e1b9b03b1e. Inherit TF02_TF03_PROVIDER_CONSOLIDATION, NATIVE_BINARY_PROVENANCE_REVIEW, CVM09/10/13–15, DEV06.2. Archived candidates only: Drift 2.35.4, sqlite3 3.9.2 (ba8a8f13cdd8eb1507df66ba0a23b9b4c9e3c48d), SQLCipher CE4.20.0 (355d4db92d3404e71faa8088d071a71d767807f4), SQLite3MC2.7.1 (1bc3b686f5306cd110d364b253a30c3b0bf80b32). No new source-version or current advisory claim.
| Control | SQLCipher | SQLite3MC | Verification |
|---|---|---|---|
| Hook | explicit sqlcipher | explicit sqlite3mc | no default/plain/system/external fallback |
| Cipher | SQLCipher4 AES-256-CBC + HMAC | nonlegacy chacha20 + Poly1305 check | exact provider config, readback |
| Key | independent random 32-byte test DEK, reviewed raw key/salt | same, reviewed raw extraction | correct ordering before first sensitive read, no logs |
| Header | plaintext header zero | plaintext header zero | effective setting |
| Integrity | cipher_integrity_check + structural/FK/semantic | authenticated page read/corruption negatives + structural/FK/semantic | no assumption identical pragmas |
| Build | EB08 Android OpenSSL 4.1.0 recipe | EB07 2.7.0 changelog/2.7.1 recipe; debug-data flags off | actual source/patch/defines and advisory reachability |
| Connections | WAL/FULL candidate, FK on | same | effective mode/sync/FK for each connection, single writer |
| VFS/sidecars | DB/WAL/SHM/journal/temp/stage | same | inspect protected artifacts, not canary-only proof |
Open: trusted actual provider/source/ABI probe, explicit disposable-create vs existing-only path, provider-specific pre-key settings/key before sensitive page access, sentinel + effective config + integrity/structural/FK/semantic checks. Wrong/missing key, wrong provider, ambiguous store or unsupported setting fails closed, preserves ciphertext. Exact page size, raw key syntax, HMAC algorithm, cipher compatibility/config order and VFS are unresolved; executable config not specified or authorized. No legacy WAL pragma assumed, no key literal, no native auth. DB page size distinct from OS memory page alignment.
## Artifact admission checklist
| ID | Required evidence | Status |
|---|---|---|
| A01 | exact tag/SHA, publisher archive mapping, maintenance/notices | archived partial |
| A02 | exact SDK and locked runtime/dev/hook graph, archive hashes | open |
| A03 | exact allowlisted origin/redirect, caps and hook-free acquisition plan | open |
| A04 | independently hashed actual artifact, verified signed provenance subject/builder/materials | open |
| A05 | native/static SBOM, licenses, notices, reviewed scripts/toolchain/defines | open |
| A06 | current exact candidate GHSA/OSV/vendor and fork patches incl WAL-reset fix; EB07/08 | open |
| A07 | Android arm64 ELF and package 4/16KiB alignment/runtime, iOS arm64 Mach-O/runtime | open |
| A08 | actual loaded provider/source/backend/key-path and effective settings | open |
| A09 | same approved FE009–012 fixtures and adverse oracles on both targets | not run |
| A10 | independent QA/security, owner decision and original downstream P07/P08 gates | open |
Four prior asset metadata digests matched constants (E0 only). No actual bytes, package acquisition, resolver, install, build, device access, new advisory sweep or artifact verification. Exact graph/config/patch evidence must be collected under future separate scope. Both providers HOLD.
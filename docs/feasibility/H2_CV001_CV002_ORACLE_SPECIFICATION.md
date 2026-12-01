# H2 primitive independent oracle specification — exact public RFC vectors
2026-12-01; input fac8f19113b3eb2cd8da270140f500a908cae214. EA-CONTRACT, paper review only. Existing FE-017/CV-001/CV-002, no additional test IDs. Exact expected values transcribed from public RFCs, not computed, no crypto run, no executable fixture or harness. All input/output values are public synthetic standards data; never reuse keys/nonces in production. Reviewer must independently transcribe/compare exact byte inputs and expected outputs from original RFCs, consider applicable errata before execution, not use candidate implementation as oracle. RFC source: https://www.rfc-editor.org/rfc/rfc9106.html#section-5.3 and https://www.rfc-editor.org/rfc/rfc8439.html#section-2.8.2 ; errata review entry https://www.rfc-editor.org/info/rfc9106/ and https://www.rfc-editor.org/info/rfc8439/ ; full errata disposition still independent review task.
## CV-001 Argon2id
| Field | Exact literal |
|---|---|
| Variant | Argon2id, type2 |
| Version | 19 decimal / 0x13 |
| Memory | 32 KiB (fixture only) |
| Passes | 3 |
| Parallelism | 4 lanes; reference candidate threads4, scheduler not output parameter |
| Password | 32 bytes 0x01 repeated |
| Salt | 16 bytes 0x02 repeated |
| Optional secret | 8 bytes 0x03 repeated |
| Associated data | 12 bytes 0x04 repeated |
| Output length | 32 bytes |
Expected raw tag hex (RFC9106 §5.3): 
```text
0d640df58d78766c08c037a34a8b53c9d01ef0452d75b65eb52520e96b01e659
```
Reference candidate argon2_ctx + Argon2_id with explicit context m_cost,t_cost,lanes,threads,version,pwd/salt/secret/ad and lengths; default vetted allocation, checked status ARGON2_OK; no encoded hash string or secret/AD omitted. Header/source inspection confirms fields and context implementation, not actual conformance. Dart candidate explicit DartArgon2id (not global backend dispatch), deriveKey receives optionalSecret and associatedData and forwards to new state; nonce parameter denotes salt in KDF. Source state v19 and prehash includes both sequences. No modification or custom implementation. Compare exact 32 raw bytes for BOTH independent candidate paths and published expected. One path success alone is partial. If API cannot supply all inputs, BLOCKED not substituted zero or CV009; never reduce production m65536KiB. 
## CV-002 IETF ChaCha20-Poly1305 AEAD
All hex is raw bytes, no text recoding, no trailing newline, no truncation. Key32:
```text
808182838485868788898a8b8c8d8e8f909192939495969798999a9b9c9d9e9f
```
Nonce12 (fixed-common part 07000000 concatenated with IV 4041424344454647, no endian reversal):
```text
070000004041424344454647
```
AAD12:
```text
50515253c0c1c2c3c4c5c6c7
```
Plaintext114 (RFC byte sequence, hex only):
```text
4c616469657320616e642047656e746c656d656e206f662074686520636c617373206f66202739393a204966204920636f756c64206f6666657220796f75206f6e6c79206f6e652074697020666f7220746865206675747572652c2073756e73637265656e20776f756c642062652069742e
```
Expected ciphertext114:
```text
d31a8d34648e60db7b86afbc53ef7ec2a4aded51296e08fea9e2b5a736ee62d63dbea45e8ca9671282fafb69da92728b1a71de0a9e060b2905d6a5b67ecd3b3692ddbd7f2d778b8c9803aee328091b58fab324e4fad675945585808b4831d7bc3ff4def08e4b7a9de576d26586cec64b6116
```
Expected detached tag16:
```text
1ae10b594f09e26a7e902ecbd0600691
```
Combined ciphertext+tag length130; compare ciphertext and tag separately in entirety, not only tag. Use published AAD and exact nonce. No padding supplied by caller, no manual Poly1305 or custom cipher; AEAD internal counter semantics per RFC. Dart candidate explicit DartChacha20.poly1305Aead, reviewed pure Dart MAC/cipher path. Libsodium IETF detached encrypt/decrypt (not original 8-byte nonce variant, not XChaCha). Header/source confirms key32, nonce12, tag16 and separate IETF implementation; exact full source closure/backend dispatch and actual artifacts still pending. Expected encrypt outputs match published bytes for both, reciprocal decrypt returns exact plaintext only on authenticated success. Independent QA reviews negative variants as existing oracle checks: change first byte of AAD, ciphertext, tag, nonce, key separately; require authenticated failure/no returned plaintext or downstream use; buffer contents not treated as valid. Invalid length rejected by adapter before native call; do not pass undersized pointer to C. No need to generate new golden values; all variants public synthetic, future procedure reviewed. No timing side-channel guarantee from these checks.
## Independence and evidence
RFC is independent expected-data source; candidate Dart and C repos distinct but actual linked implementation, primitive subdependencies/license lineage and compiler artifacts require independent review. The same underlying implementation via FFI or Flutter wrapper is not independent. Review selected Dart Argon2/chacha source and MAC/BLAKE2 paths, C reference core/Blake2 and Libsodium IETF stream/Poly1305 dispatch and binary identity before use. No full code audit in this review. Source identities in H0_H1_SOURCE_AND_HOST_PREFLIGHT.md. 
Proposed first H2 scope strictly CV001/002 plus these existing-case verification substeps; no CV003–010, P1/P2, parser, DB, actual backup, native device or performance stress. Proposed single supervised session <=2h, one isolated host/workspace, no network during H2, cash0, public vector input ceiling1MiB, process-tree peak resident memory target cap512MiB (hard enforcement mechanism and host memory availability not verified; need approved measurement/containment), no production data. Actual vector inputs tiny (68 input bytes CV001; CV002 plaintext114+AAD12+key32+nonce12=170). KDF memory fixture32KiB distinct from process cap. Exact harness/procedure/source and executable hash must be reviewed and separately approved; no harness written now. If test-only build required, separate authority, never silently expand H2.
Record future observed raw outputs, return/status and both comparison results, exact source/tool/fixture/artifact IDs, approved resource limits and actual results incl failures, reviewer/date. Status NOT RUN now; mismatch, missing tool, ambiguous dispatch, output leakage, unexpected hook/network or resource overrun stop; preserve redacted evidence, no retuning expected output. Passing H2 later validates only these primitive vectors, not suite1 production profile, independent CV009, native parity, full security, performance or technical freeze. No actual results recorded.

[H2 source delta](H2_HOST_INDEPENDENT_SOURCE_DELTA.md): Dart native FFI allocation and isolate path, MAC and C reference source evidence expanded. Aggregate resource ceiling must include native allocation/workers; independent lineage/errata and actual artifact evidence pending, no vector execution.

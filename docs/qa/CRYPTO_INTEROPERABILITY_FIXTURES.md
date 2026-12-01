# Cryptographic known-answer and protocol fixtures — planned, not executed
Public standards vectors, no app keys, no crypto run or generated app ciphertext. RFC known-answer tests validate primitives, not end-to-end application. Do not use fixed fixture salt/nonce or low memory in production.
| ID | Fixture | Expected |
|---|---|---|
| CV-001 | RFC9106 §5.3 Argon2id v19, m=32KiB,t=3,p=4, 32-byte password 0x01 repeated, 16-byte salt 0x02 repeated, 8-byte secret 0x03 repeated, 12-byte AD 0x04 repeated, output 32 | 0d640df58d78766c08c037a34a8b53c9d01ef0452d75b65eb52520e96b01e659 |
| CV-002 | RFC8439 §2.8.2 exact key, nonce, plaintext, AAD from source | Full ciphertext must match RFC and tag 1ae10b594f09e26a7e902ecbd0600691 |
| CV-003 | Header fixture: magic ATHLBK01, version/suite 1, size 64, flags0, m65536,t3,p4, salt bytes 00..0f, nonce bytes 10..1b, N=2 | Exactly 64 bytes: 4154484c424b30310001000100400000000100000000000300000004000102030405060708090a0b0c0d0e0f101112131415161718191a1b0000000000000002; expected total 82 bytes; framing only, '{}' invalid payload |
| CV-004 | Unicode passphrase "é" U+00E9 vs e + U+0301 | UTF-8 c3a9 vs 65cc81; distinct exact byte input |
| CV-005 | Passphrase with leading/trailing spaces | Preserve exact bytes, no trimming |
| CV-006 | Mutate each header field, ciphertext, tag; append/truncate | Unsupported header or generic auth/length failure, no parser/live mutation |
| CV-007 | Same synthetic snapshot twice with fresh salt/nonce | Distinct encrypted files, same logical content; randomness reviewed |
| CV-008 | Android export -> iOS import and reverse; exact logical revision and frozen targets | Equivalent values, no device-key dependence, new local generation |
| CV-009 | Full suite1 known-answer with no KDF secret/AD and fixed synthetic payload | Golden ciphertext/tag pending independent generation and verification after authorization; not claimed complete |
| CV-010 | Authentication correct, payload hostile/duplicate keys | Strict schema rejects, no live change |
CV-001 uses optional secret/AD not exposed by some high-level library APIs; verify upstream native primitive against vector or documented independently tested conformance plus separate production-profile vector CV-009. No reduction of production KDF params. CV-002 source includes complete ciphertext; compare all bytes, not tag alone. CV-009 requires two independent reviewed implementations and exact independently reviewed pinned test fixture (not project technical freeze). Do not call crypto verification complete until both native platforms pass. 
Sources: [RFC9106 section 5.3](https://www.rfc-editor.org/rfc/rfc9106.html#section-5.3), [RFC8439 section 2.8.2](https://www.rfc-editor.org/rfc/rfc8439.html#section-2.8.2), [RFC8259](https://www.rfc-editor.org/rfc/rfc8259).


2026-12-01: CV-009 remains pending. Candidate empty-input and representative semantic subparts documented, no new test IDs or generated ciphertext/key/tag, independent implementations and exact wire review still required. [Review](../feasibility/TF08_TF09_CV009_SPECIFICATION.md)


2026-12-01: CV-009 populated paper subparts P1/P2 added as specification, no new IDs, independent outputs or runtime tests; exact registry and P2 bytes remain pending. [Decision review](../feasibility/TF09_POPULATED_CV009_REVIEW_SPECIFICATION.md)


2026-12-01: CV001/002 exact public RFC inputs and expected full outputs documented in H2 specification. Source cryptography2.9.0 explicitly supports optionalSecret/associatedData. No crypto run or new tests, CV009 pending. [Review](../feasibility/H2_CV001_CV002_ORACLE_SPECIFICATION.md)

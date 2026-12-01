# Atomic Phase IV security requirements — proposed
Derived IDs, not reconstruction of old individual ranges. RF-010/011/012/013/014 security portions; RF-009 and remaining UX/NFR/integration details open. R17 open. ARD-003/004 approved design baselines; derived requirements and technical contracts subject to review. All prior requirements preserved.
| ID | Package | Source | Requirement | Priority | Planned oracle |
|---|---|---|---|---|---|
| ARQ-094 | RF-013 | SP-001/006; AF-009 | Prove encrypted provider and ancillary files | Must | SAT-001, SAT-029 |
| ARQ-095 | RF-013 | SP-004/005 | Independent random DEK per generation, distinct key purposes | Must | SAT-002 |
| ARQ-096 | RF-013 | SP-007/008 | Bind wrapped key and metadata to generation | Must | SAT-003, SAT-030 |
| ARQ-097 | RF-013 | SP-011/012 | Optional lock capability independent of mandatory encryption | Must | SAT-004 |
| ARQ-098 | RF-013 | SP-013/020 | Conceal and revoke lifecycle capability | Must | SAT-005 |
| ARQ-099 | RF-013 | SP-014 | Fresh native cryptographic step-up and scoped one-use capability | Must | SAT-006, SAT-031, SAT-032, SAT-033 |
| ARQ-100 | RF-013 | SP-016 | Credential/enrollment changes preserve data | Must | SAT-007, SAT-034 |
| ARQ-101 | RF-013 | SP-014/016 | No-credential path requires enrollment for sensitive operations | Must | SAT-008, SAT-035 |
| ARQ-102 | RF-013 | SP-007; DL-011 | Recoverable rewrap and DEK rotation | Must | SAT-009, SAT-036 |
| ARQ-103 | RF-013 | SP-002/019 | Verify OS exclusions and private staging | Must | SAT-010, SAT-037 |
| ARQ-104 | RF-010 | SP-022/023; OFF | No runtime networking or hidden provider access | Must | SAT-011 |
| ARQ-105 | RF-012 | SP-009/010; DL-018 | Exact allowlisted envelope and KDF/AEAD | Must | SAT-012, SAT-038, SAT-039, SAT-040 |
| ARQ-106 | RF-012 | SP-010 | Fresh salt/nonce and exact passphrase bytes | Must | SAT-013, SAT-041 |
| ARQ-107 | RF-012 | SP-024/028 | Bound untrusted file, authenticate before parser | Must | SAT-014, SAT-042, SAT-043 |
| ARQ-108 | RF-012 | SP-025; DL-020 | Strict payload allowlist and semantic checks | Must | SAT-015, SAT-044, SAT-045 |
| ARQ-109 | RF-012 | SP-019/027 | Immutable staged file and revision-bound preview | Must | SAT-016, SAT-046 |
| ARQ-110 | RF-012 | DL-026; SP-019 | Destination verification scope accurate | Must | SAT-017, SAT-047 |
| ARQ-111 | RF-012 | DL-023/024/034 | Portable replacement preserves history, invalidates approvals | Must | SAT-018, SAT-048 |
| ARQ-112 | RF-011 | DL-022/032; SP-027 | Recoverable exclusive generation switch | Must | SAT-019, SAT-049, SAT-050 |
| ARQ-113 | RF-011 | DL-014/015; SP-036 | Independent deletion/reset barrier | Must | SAT-020, SAT-051, SAT-052, SAT-053 |
| ARQ-114 | RF-011 | DL-016; ARQ-069/073/074 | Deleted safety or dose evidence held unknown | Must | SAT-021, SAT-054 |
| ARQ-115 | RF-013 | SP-017/018 | Narrow native entrypoints and document grants | Must | SAT-022, SAT-055 |
| ARQ-116 | RF-013 | SP-003/035 | No private data in logs/control records | Must | SAT-023, SAT-056 |
| ARQ-117 | RF-014 | SP-028; DL-029 | Measured resource cap on both devices | Must | SAT-024, SAT-057 |
| ARQ-118 | RF-013 | SP-033/034 | Explicit residual risk and independent safety gate | Must | SAT-025, SAT-058 |
| ARQ-119 | RF-012 | DL-028 | Optional CSV plaintext warning and safe encoding | Should | SAT-026 |
| ARQ-120 | RF-014 | SP-030; R08 | Review native source provenance, patch and licenses | Must | SAT-027 |
| ARQ-121 | RF-013 | SP-037/046 | Accessible security/recovery confirmation | Must | SAT-028 |

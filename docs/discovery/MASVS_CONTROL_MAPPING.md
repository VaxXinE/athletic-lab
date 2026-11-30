# MASVS control applicability — v0.6 planning
Source: [OWASP MASVS control groups](https://mas.owasp.org/MASVS/) reviewed 2026-12-01; [MASTG test index](https://mas.owasp.org/MASTG/tests/). Control IDs below reflect the 24 published controls observed. All controls unverified; applicability assessment is provisional, not compliance or certification. Revisit exact version/commit, individual MASTG test status and MAS profiles L1/L2/P and threat-specific resilience during architecture/QA. Public standard statements summarized, not reproduced.

| Control | Applicability | Requirement trace | Internal test trace | Rationale / planned evidence |
|---|---|---|---|---|
| MASVS-STORAGE-1 | Applicable | SP-001,004,006 | ST-001,004,006 | Encrypted sandbox, key and sidecar inspection |
| MASVS-STORAGE-2 | Applicable | SP-002,003,020 | ST-002,003,020 | Logs, OS backup, UI leakage |
| MASVS-CRYPTO-1 | Applicable | SP-009,010,024 | ST-009,010,024 | Reviewed primitives and vectors |
| MASVS-CRYPTO-2 | Applicable | SP-004–008 | ST-004–008 | Native key generation, separation, rotation and recovery |
| MASVS-AUTH-1 | Partial scope | SP-011–016 | ST-011–016 | No remote protocol; local service authorization still verified |
| MASVS-AUTH-2 | Applicable | SP-011,012,013,016 | ST-011,012,013,016 | Native auth and actual bypass resistance |
| MASVS-AUTH-3 | Applicable | SP-014,015 | ST-014,015 | Fresh action-bound native step-up; cryptographic binding design pending |
| MASVS-NETWORK-1 | Conditional N/A | SP-022,023 | ST-022,023 | Prove no app-initiated traffic; if any, reopen network controls |
| MASVS-NETWORK-2 | Conditional N/A | SP-022,023 | ST-022,023 | No endpoints to pin; verify zero-network boundary |
| MASVS-PLATFORM-1 | Applicable | SP-017–019 | ST-017–019 | Manifest, entitlements, URI and IPC |
| MASVS-PLATFORM-2 | Conditional N/A | SP-021 | ST-021 | Prove no embedded WebView or remote active content |
| MASVS-PLATFORM-3 | Applicable | SP-020,046 | ST-020,046 | Recents, notifications, sensitive UI and accessibility |
| MASVS-CODE-1 | Applicable; pending matrix | SP-047 | ST-078 | Supported OS/security update policy and native API matrix |
| MASVS-CODE-2 | Partial / gap | SP-048 | ST-079,080 | Manual signed update and local compatibility hold; no reliable remote forced update offline; assess residual risk explicitly |
| MASVS-CODE-3 | Applicable | SP-030,039–041 | ST-030,039–041 | SCA, native library and supply-chain evidence |
| MASVS-CODE-4 | Applicable | SP-024–029 | ST-024–029 | Strict parser, validation, fault injection |
| MASVS-RESILIENCE-1 | Partial / risk-based | SP-033,047 | ST-033,078 | Local signals and supported OS; no remote attestation guarantee |
| MASVS-RESILIENCE-2 | Partial / risk-based | SP-029,032,034 | ST-029,032,034 | OS signing and policy validation, no claim runtime tamper proof |
| MASVS-RESILIENCE-3 | Deferred / risk-based | SP-031,033 | ST-031,033 | No mandatory obfuscation; review release metadata and no embedded secrets |
| MASVS-RESILIENCE-4 | Deferred / risk-based | SP-031,033 | ST-031,033 | No mandatory anti-hook/anti-debug arms race; debug interfaces disabled in release |
| MASVS-PRIVACY-1 | Applicable | SP-017,035,038 | ST-017,035,038 | Minimize permissions and collection |
| MASVS-PRIVACY-2 | Applicable | SP-022,035,038 | ST-022,035,038 | No tracking/fingerprinting or remote identifiers |
| MASVS-PRIVACY-3 | Applicable | SP-023,037,038 | ST-023,037,038 | Offline privacy notice and accurate platform declarations |
| MASVS-PRIVACY-4 | Applicable | SP-036,037,046 | ST-036,037,046 | Control of deletion/export, explicit confirmation |

## Specific MASTG starting points
- [MASTG-TEST-0216](https://mas.owasp.org/MASTG/tests/android/MASVS-STORAGE/MASTG-TEST-0216/) Android backup runtime verification; SP-002/ST-002.
- [MASTG-TEST-0262](https://mas.owasp.org/MASTG/tests/android/MASVS-STORAGE/MASTG-TEST-0262/) Android backup config inspection; SP-002/ST-002. OEM/device transfer additional testing needed.
- [MASTG best practices](https://mas.owasp.org/MASTG/best-practices/): MASTG-BEST-0036 cryptographic biometric binding (SP-011/014); MASTG-BEST-0037 biometric key invalidation (SP-016; use separate auth key, never destroy sole DB DEK); MASTG-BEST-0031 stronger biometric controls for sensitive actions (assess OS credential fallback as explicit threat-based tradeoff). These are best-practice IDs, not executed tests.
- Use current Android/iOS MASTG test catalog to freeze applicable tests; do not rely on deprecated generic biometric test IDs. For iOS backup/keychain and all other cases use exact current IDs and evidence at QA. Independent review must assess auth binding, fallback, offline update gap and resilience scope; no blanket N/A for controls due to offline nature.

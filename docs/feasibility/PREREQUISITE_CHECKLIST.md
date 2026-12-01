# Prerequisite checklist — all pending evidence unless explicitly documented
No real device identifiers or credentials requested in public repository. Actual device/environment facts not inferred. Status: P pending, D documented only. A qualified review or permission cannot be replaced by self-attestation.
| ID | Prerequisite | Required evidence | Owner role | Gate | Status |
|---|---|---|---|---|---|
| PR01 | ARD-008 design sign-off | explicit owner instruction 2026-12-01 | Owner | EG00 | D |
| PR02 | execution authorization | EA-READ/EA-CONTRACT approved; executable host/build scope pending; zero incremental cash ceiling | Owner | EG01+ | D (read-only/design-contract only) |
| PR03 | intended Android device | OS/API, patch month, arm64, RAM range, page size, supported install route; private | Owner | EG01 | P |
| PR04 | intended iPhone | model family, OS, patch support, RAM class, native credential availability; private | Owner | EG01 | P |
| PR05 | available development computer | OS/arch, RAM/storage, available Mac/Xcode compatibility and access | Owner/architect | EG01 | P |
| PR06 | reference physical device access | min/current classes PM01–05, second OEM and 16KiB capability, PM08 owner; no purchase inferred | QA | EG04 | P |
| PR07 | Apple development account route | free Personal Team candidate for test only, paid membership not authorized; eligibility/expiry | Owner | EG04 | P |
| PR08 | Android development installation route | owner-controlled lab device, developer verification rules, normal supported workflow | Owner | EG04 | P |
| PR09 | isolated environment | disposable workspace and restricted permissions, separate app identity, no production secrets | Engineer | EG03 | P |
| PR10 | budget | incremental cash ceiling, person-days, contingency, explicit spend approvals | Owner | EG01 | P |
| PR11 | toolchain inventory | SDK/Flutter/Dart/JDK/Gradle/AGP/NDK/Xcode/macOS versions, source and compatibility, no install yet | Architect | EG01 | P |
| PR12 | dependency source review | DA01–07 evidence incl scripts, licenses, native source IDs and advisories | Security/architect | EG03 | P |
| PR13 | synthetic data policy | fixed fictional fixtures, no external backup or real profile, data cleanup and evidence privacy | QA | EG03 | P |
| PR14 | provisional physical contract | minimal test schema + actual/receipt/partial invariants, typed bounds; not production DDL | Data/domain | EG03 | P |
| PR15 | provisional portable contract | exact candidate field registry, fixture bytes, UTF-8, independent vector method | Security/data | EG03 | P |
| PR16 | qualified exercise reviewer | verified competency and scope, review plan for DD/content, no identity in public without consent | Owner | EG02/05 | P |
| PR17 | independent security reviewer | actual reviewer access and scope, exact MASTG revision/profile | Owner/security | EG04/06 | P |
| PR18 | fault lab | expendable synthetic installation, consent for process kill/disk pressure/reinstall; never actual data | QA | EG04 | P |
| PR19 | native auth lab | approved enrolled/credential-only/cancel scenarios, non-destructive simulator where possible; no changes to personal device credential | Security QA | EG04 | P |
| PR20 | file provider lab | local synthetic path and explicitly approved provider boundary; no cloud upload by default | QA | EG04 | P |
| PR21 | performance lab | device classes, thermal/battery/storage conditions, workload validity and independent oracle | QA | EG04 | P |
| PR22 | content sample scope | approved original/rights-verified source, no real athlete image, sample size and reviewer | Content | EG05 | P |
| PR23 | repository settings evidence | read-only access or owner-provided sanitized settings; no admin change | Maintainer | EG01/06 | P |
| PR24 | evidence custody | private restricted raw logs and redacted public summaries, retention and deletion review | Security | EG03 | P |
| PR25 | teardown plan | exact disposable paths, revoke test grants, remove test keys/artifacts only; confirmation for irreversible action | QA | EG03 | P |
| PR26 | release boundary | no production signing key, CI trigger or distribution; final RC evidence deferred | Owner/release | EG03–06 | P |
| PR27 | R17 semantic review | 150 direct citation rows +14 supplemental mappings, every RF and priority reviewed | Product/QA | EG02/06 | P |
| PR28 | source/media licensing | source license owner decision, rights obligations, privacy notice scope, distribution review | Owner/rights | EG05/06 | P |
## Owner capability intake (answer privately; no secret)
Android model family and OS, iPhone model family and OS, development computer operating system and RAM/storage class, access to Mac/Xcode, existing developer program membership yes/no/unknown, spare test devices yes/no, available monthly/one-time spending ceiling, desired reviewer access. Do not supply IMEI, serial, UDID, PIN, passphrase, key or Apple/Google credentials. Unknown is valid and blocks only affected gate. No current questions repeated if already supplied with evidence; no actual capability verified in this planning turn. 

EG01: PR11/12/23 partial source/metadata review, not verified actual inventory/settings; PR03–10 actual owner evidence pending. See DEVICE_PREREQUISITE_ASSESSMENT.md. No executable prerequisite considered passed.


2026-12-01: EA-READ and EA-CONTRACT authorized; no executable scope. PR01/02/10/13/26 document design/scope/zero-cash/synthetic/release boundary only. Private actual facts not published; remaining PR evidence in matrix. [Readiness review](GATE_EVIDENCE_READINESS_MATRIX.md)

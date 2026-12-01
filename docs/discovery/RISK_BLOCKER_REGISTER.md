# Integrated risk & blocker register — v0.8
Design risks, not observed software vulnerabilities. All open/planned except R22 closed by owner approval 2026-12-01; severity C critical, H high, M medium; role assignments proposed, actual named reviewers/owner availability not verified. See TH-001–020 for security-specific threats (all retained). Gate stages A architecture decision, I before real-data implementation/pilot as specified, R stable release, D Discovery sign-off. Closure requires evidence, not elapsed time. No waiver of safety, integrity or privacy.

| ID | Risk / blocker | Initial | Owner role | Needed by | Control / closure evidence |
|---|---|---|---|---|---|
| R01 | Unsafe recommendation or missing restriction | C | Domain engineer + qualified reviewer | R; before real pilot | TD/TIG gates, all safety cases, independent review G03/G09 |
| R02 | 79 drafts, zero reviewed or media approved | H | Content reviewer | R; before real pilot | >=60 reviewed plus seed mapping/rights and technique G03 |
| R03 | Actual plate/board/KB capacities unknown | H | Owner + content reviewer | Before affected prescription | Private inventory and manufacturer evidence; unknown holds |
| R04 | Beginner RIR/self-report uncertainty | H | Domain engineer | R | Conservative D2 and form/readiness checks; no diagnostic inference |
| R05 | Session duration/cumulative fatigue/jump dose | H | Domain reviewer | R | Validate time and exposure, review conservative policy, DT/AT |
| R06 | Loss of device/history or invalid key | C | Data/security engineer | I/R | DL/SP restore and crash/key fault injection G04/G05 |
| R07 | Backup parser/crypto compromise | C | Security engineer + independent reviewer | I/R | Bounded import, vectors, fuzz, review and native interoperability |
| R08 | SQLCipher/Drift/native provider incompatible | H | Architect | A | Synthetic spike, actual encryption proof, licensing; no plaintext fallback |
| R09 | App lock/step-up binding or OS backup leakage | H | Security engineer | A design; I/R verify | native matrix and SP cases, no app egress |
| R10 | OS/device compatibility and memory unknown | H | Owner + architect | A | privately confirm intended devices, minimum matrix, benchmarks |
| R11 | No Mac/iPhone build or paid provisioning path confirmed | H | Owner + release engineer | A feasibility; R install | supported Mac/Xcode access, actual iOS renewal/installation evidence |
| R12 | Android verification route changes | H | Release engineer | A/R | recheck current requirements, certified-device install/update |
| R13 | Source/license/third-party media rights not settled | H | Owner + rights reviewer | Before external distribution; R | explicit code license decision or documented private rights, asset manifest |
| R14 | Public repo settings/CI/signing custody unverified | C | Maintainer | Before implementation/release | owner-approved settings, MFA/least privilege, isolated signing, G07 |
| R15 | Platform/store/privacy/legal scope unclear | H | Owner + legal reviewer | R / before public route | applicable policy and declaration review, no blanket exemption |
| R16 | Backup expiry/old format or app downgrade | H | Data engineer | R | migration/version and restore testing, no destructive fallback |
| R17 | Legacy ranges lack per-ID definitions | H | Product/QA engineer | A before implementation | derive new stable IDs with grouped crosswalk, test oracles, no invented originals |
| R18 | Performance/size estimates unmeasured | M | Architect/QA | A target freeze; R benchmark | PS-017 and NFR representative workload; revise via owner |
| R19 | Independent professional/security reviewers not assigned | H | Owner | Before real pilot/R | confirm qualified independent reviewers and scope |
| R20 | Scope/cost/effort overrun | M | Owner + architect | A | staged feasibility and revised estimate, no unauthorized spend |
| R21 | Offline app cannot learn new vulnerabilities automatically | H | Security/release engineer | R | explicit MASVS-CODE-2 gap and review, manual signed update, accepted residual only if release gate satisfied |
| R22 | Final approval absent (CLOSED 2026-12-01) | H | Product owner | D | DC-008 explicit sign-off and architecture design authorization recorded |
| R23 | Evidence claim or source access incomplete | H | Content/security reviewer | Before applicable implementation decision/R | full-text/native primary source review per evidence audit |
| R24 | Sensitive step-up no-credential recovery usability | H | Architect + security reviewer | A/I | test credential setup and safe recovery, no fake auth or destructive fallback |
| R25 | Maintenance/incident channel not staffed | M | Owner/maintainer | R | support ownership and renewal/sunset plan; no promised SLA |

DC-008 approval closes R22 only; other risks remain open. A-stage open feasibility issues are architecture tasks, not authorization to build. I/R risks block real-data use and release until relevant gates. No actual private device/equipment/health values in this public file.
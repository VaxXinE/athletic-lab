# STRIDE threat model — v0.6 discovery
Scope: Athletic Lab Android/iOS offline single local profile, public GitHub development, portable backup and release pipeline. Design-time model, no evidence of exploited vulnerabilities. Threat owner roles proposed: domain/security engineer for runtime, maintainer for repo/build, product owner for acceptance; actual people/independent reviewer assigned later.

## Assets and actors
A1 health/profile/recovery and measurements; A2 actual workout/target/approval records; A3 DB/wrapping keys, backup passphrases; A4 encrypted backups and rollback generations; A5 bundled policy/catalog/media; A6 build source, dependencies, CI tokens and signing keys; A7 signed artifacts/provenance; A8 availability and safe recommendation state.
Actors: legitimate owner, casual person with unlocked phone, thief, other app/file provider, attacker with leaked backup, malicious package/PR contributor, compromised maintainer/build agent, compromised OS. Trust only validated data, not external actor claims; no remote backend. Assumptions: supported patched OS, secure device credential recommended, trusted native services within their model; user can choose external destination. Root/jailbreak or unlocked memory may defeat controls.

## Data flows and boundaries
```mermaid
flowchart TD
 U[User] -->|B1 local input / auth| UI[UI and app lock]
 UI -->|B2 authorized commands| D[Domain and validation]
 D -->|B3 transaction| DB[Encrypted private store]
 D --> E[Backup service]
 E -->|B4 explicit file picker| F[External file provider]
 DB --> K[Key manager]
 K -->|B5 native API| OS[OS Keystore / Keychain]
 UI --> OS
 G[Source and reviewed catalog] -->|B6 build inputs| C[CI / signing boundary]
 C --> A[Signed APK / iOS distribution]
 A --> UI
```
B1 person/device interaction; B2 UI/service authorization; B3 database and sidecars; B4 external files/exports; B5 platform APIs, IPC, snapshots, OS backups and key service; B6 source/CI/signing/distribution. Build internet is distinct from runtime network. No app-initiated runtime network flow permitted.

## Risk scoring
Qualitative impact and likelihood on design assumptions; C critical (severe disclosure/unsafe policy/compromised release, plausible), H high (substantial data/confidentiality/recovery impact), M medium (limited or more conditional impact), L low. Initial priorities not CVSS or measured probabilities; all controls planned. Reassess residual likelihood/impact after evidence. No unresolved critical or high exploitable risk at release; medium/low require documented owner acceptance, compensating control and review date. Risk acceptance cannot waive mandatory safety/privacy/integrity constraints. Owners: B1–B5 security/domain engineer, B6 maintainer/security reviewer.

| ID | STRIDE | Boundary | Threat | Impact | Initial priority | Control trace | Residual / limitation |
|---|---|---|---|---|---|---|---|
| TH-001 | S | B1/B5 | Unattended unlocked phone or spoofed local authentication | Private history exposed or unauthorized export | H | SP-011, SP-012, SP-013, SP-014, SP-016 | Known device credential holder or compromised OS can access |
| TH-002 | S | B6 | Fake APK or substituted artifact | Malicious app impersonates release | C | SP-032, SP-041, SP-042, SP-043 | First-install trust depends on distribution and verified signer |
| TH-003 | T | B2/B3 | Altered database or sidecar | False records, unsafe progression | H | SP-001, SP-006, SP-025, SP-026, SP-029, SP-034 | Authenticated user or compromised runtime can still alter facts |
| TH-004 | T | B4 | Tampered backup envelope/payload | Corruption or malicious import | H | SP-009, SP-010, SP-024, SP-025, SP-027, SP-028 | Passphrase holder can create valid AEAD with malicious content |
| TH-005 | T | B3/B4 | Restore stale backup or replay prior approval | Newer data loss or unsafe target | H | SP-025, SP-027, SP-029, SP-034, SP-037 | Owner may intentionally replace history |
| TH-006 | T | B6 | Malicious package, build action, native binary or catalog | Compromised release | C | SP-029, SP-030, SP-039, SP-040, SP-041, SP-042, SP-043 | Trusted maintainer/build platform compromise remains |
| TH-007 | R | B2/B3 | Correction or approval history ambiguous | Cannot explain recommendation | M | SP-026, SP-029, SP-034, SP-036 | Local events not cryptographic nonrepudiation |
| TH-008 | R | B6 | Untraceable artifact/source | Cannot attribute release | H | SP-041, SP-042, SP-043, SP-044 | Provenance only as trustworthy as builder |
| TH-009 | I | B3/B5 | Readable DB/WAL, temporary files or orphan keys | Health/training disclosure | H | SP-001, SP-002, SP-003, SP-004, SP-005, SP-006, SP-007, SP-008 | Unlocked memory/root forensic risk |
| TH-010 | I | B4 | Leaked backup and weak passphrase | Offline guessing of health data | H | SP-005, SP-009, SP-010, SP-024, SP-037 | No remote revoke or online rate limit of attacker |
| TH-011 | I | B1/B5 | Recents, screenshots, notification, clipboard or log leak | Private values visible | H | SP-003, SP-013, SP-020, SP-046 | iOS screenshots cannot be universally prevented |
| TH-012 | I | B5 | OS backup or transfer includes files | Unexpected off-device copies | H | SP-001, SP-002, SP-004, SP-019, SP-023 | OEM/OS/provider variations; user external export |
| TH-013 | I | B6 | Public repo issue, fixture, CI artifact or secret exposure | Private data or credentials public | C | SP-003, SP-030, SP-039, SP-040, SP-042, SP-044 | Public copies/forks cannot reliably be recalled |
| TH-014 | I | B5/B6 | SDK telemetry or runtime update call | Privacy breach | H | SP-017, SP-021, SP-022, SP-023, SP-035, SP-038 | OS/provider network outside app attribution |
| TH-015 | D | B4 | Oversize file, excessive KDF, parser nesting, resource exhaustion | App unusable/data loss | H | SP-024, SP-028 | Hardware and OS resource failures remain |
| TH-016 | D | B3/B5 | Key invalidation, disk full, crash during rotation | History inaccessible | H | SP-007, SP-008, SP-016, SP-027, SP-028, SP-036 | Independent backup required after key loss |
| TH-017 | D | B6 | Signing key lost or compromised | Unable to update trusted install | H | SP-042, SP-043, SP-044 | Platform recovery varies; no guarantee |
| TH-018 | E | B1/B2/B5 | App lock bypass through callback/IPC/intent | Unauthorized access or mutation | H | SP-011, SP-012, SP-013, SP-014, SP-017, SP-018, SP-019, SP-046 | Compromised OS can bypass local checks |
| TH-019 | E | B4/B2 | Authenticated import injects executable policy/SQL | Unauthorized engine control | C | SP-021, SP-024, SP-025, SP-026, SP-029, SP-034 | Parser/library vulnerabilities need testing |
| TH-020 | E | B6 | Fork PR reaches write token or signing credentials | Release or repo takeover | C | SP-039, SP-040, SP-041, SP-042, SP-045 | Authorized maintainer compromise remains |

All threats open pending implementation/testing. Revisit on new permissions, network, OS minimum, dependency, import format, content update, distribution, key/lock policy or incident. Record mitigation evidence, residual rating, owner and acceptance date; never mark mitigated from design alone.

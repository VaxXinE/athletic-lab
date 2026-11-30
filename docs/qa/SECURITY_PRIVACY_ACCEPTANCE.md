# Security & privacy acceptance plan — v0.6
80 planned scenarios, no app tests executed. All synthetic. SP requirements, threat controls and MASVS control family trace; exact MASTG revision and test IDs selected at architecture/QA. Evidence per case: commit/artifact digest, OS/device/version, test method, expected/actual, redacted evidence, reviewer, status and residual risk. Not a certification.

| ID | Scenario | Expected | Requirement |
|---|---|---|---|
| ST-001 | Inspect release sandbox with synthetic canary in DB, WAL, SHM, temp, rollback and cache | No readable canary; encrypted integration verified; no plaintext fallback | SP-001 |
| ST-002 | Android cloud/D2D and iOS backup/restore including replaced files | No private user data or key copied through supported channels; exceptions block privacy claim/release | SP-002 |
| ST-003 | Trigger validation, crypto and disk errors with synthetic secret canaries | No private values, keys, passphrase, path or raw payload in logs | SP-003 |
| ST-004 | Inspect fresh installs and persisted key metadata | Distinct keys, no hardcoded key, no raw key on disk or in export | SP-004 |
| ST-005 | Inspect key usage and portable export | No reuse across domains, no device key in backup | SP-005 |
| ST-006 | Open encrypted DB with stock SQLite and wrong key; inspect native linked libraries | Open fails safely; correct provider identified; no destructive recreation | SP-006 |
| ST-007 | Interrupt rewrap/rekey at each commit and activation boundary | Matching recoverable DB/key generation; no mixed or orphaned active state | SP-007 |
| ST-008 | Invalidate key, remove credential, simulate reinstall orphan | Recovery screen; preserve ciphertext; no new empty DB | SP-008 |
| ST-009 | Run RFC vectors and cross-platform Unicode passphrase tests | Exact known-answer results; no downgraded or custom crypto | SP-009 |
| ST-010 | Export twice, alter header/ciphertext/tag | Different salt/nonce, auth rejects tampering, no partial activation | SP-010 |
| ST-011 | Test biometric, OS credential fallback and unavailable enrollment | OS result only; unavailable explained; no custom insecure bypass | SP-011 |
| ST-012 | Attempt navigation, file intent, async callback and background operation while locked | No private disclosure or protected mutation | SP-012 |
| ST-013 | Background/resume, process kill and screen lock | No exposed screen before reauth; timer metadata generic | SP-013 |
| ST-014 | Invoke each sensitive action with expired or missing auth | Native auth and explicit confirmation required where available; documented no-credential fallback | SP-014 |
| ST-015 | Approve unsafe exercise after valid OS auth; fail multiple auth attempts | Safety still blocks; no destructive lockout | SP-015 |
| ST-016 | Enroll/remove biometrics, lockout and passcode changes on devices | Reauthenticate or recovery; no plaintext fallback | SP-016 |
| ST-017 | Inspect merged Android manifest and iOS entitlements/release plist | Only justified capabilities; no unnecessary Internet or sensitive permissions | SP-017 |
| ST-018 | Send malformed URI, forged extras and unexpected deep link | No unauthorized navigation/mutation; input rejected safely | SP-018 |
| ST-019 | Provider mutates file mid-read; oversized or invalid URI | One bounded staged copy; no arbitrary paths or broad access | SP-019 |
| ST-020 | Inspect app switcher, screen recording, lock-screen notifications and clipboard | Redacted recents; Android sensitive screens protected; iOS limitations disclosed | SP-020 |
| ST-021 | Inspect dependencies, render malicious SVG and markup | No active or external resource execution | SP-021 |
| ST-022 | Capture app-attributable traffic on online/offline launch, workout, import/export and errors | No app-initiated network; distinguish OS/store/provider behavior | SP-022 |
| ST-023 | Choose local vs cloud-backed picker; airplane-mode fresh launch | Local core works; no app upload; user-provider boundary clear | SP-023 |
| ST-024 | Malformed header, oversized KDF, duplicate keys, invalid UTF-8 and lengths | Reject safely before expensive work or live mutation | SP-024 |
| ST-025 | Valid AEAD with broken FK, unsupported rules, invalid values | Reject or hold per declared schema; no execution or unsafe target | SP-025 |
| ST-026 | Injection-like text, integer overflow, unknown enums, duplicate IDs | Treat text as data; invalid structure rejected | SP-026 |
| ST-027 | Change live revision after preview; kill during activation | Re-preview/deny; complete old/new generation | SP-027 |
| ST-028 | Resource exhaustion, cancel, disk full and process kill | Bounded safe failure; old data intact | SP-028 |
| ST-029 | Unknown variant, altered policy revision and stale approval | No unauthorized policy change; hold unknown target | SP-029 |
| ST-030 | Review proposed lockfiles, SBOM, package maintainer/license/source/advisories | Known versions/provenance; no unresolved high/critical exploitable issue | SP-030 |
| ST-031 | Inspect release manifest, symbols, entitlements and debug interfaces | Release not debuggable; no test backdoors | SP-031 |
| ST-032 | Install valid update then altered or wrong-signed build | Valid upgrade preserves data; wrong signer rejected by platform | SP-032 |
| ST-033 | Run controlled compromised-device scenario | Warn where reliable; no secret disclosure or destructive response; not proof of trust | SP-033 |
| ST-034 | Modify target through test entry point or replay decision | Invalid target blocked; historical facts retained | SP-034 |
| ST-035 | Decline health details/notifications; inspect data inventory | Core works; unknown state preserved; no fingerprint | SP-035 |
| ST-036 | Delete health notes then reset; inspect private stores and rollback | No logical personal copies; safety unknown; external copies unchanged | SP-036 |
| ST-037 | Review UI and accessibility; export and restore older backup | Explains local ownership, provider risk, deletion resurrection and key loss | SP-037 |
| ST-038 | Inventory dependencies, runtime traffic and privacy manifests | No undisclosed SDK collection or network | SP-038 |
| ST-039 | Inspect ruleset, collaborator/app permissions and owner settings evidence | Owner-approved controls in place before production; no broad token | SP-039 |
| ST-040 | Review workflow permissions/events and simulated fork PR | Untrusted jobs have no write token/signing secrets; no unsafe checkout | SP-040 |
| ST-041 | Inspect candidate release evidence and verify digest/provenance | Traceable source/toolchain/artifact; no unsupported SLSA claim | SP-041 |
| ST-042 | Review signing custody, backup and test release workflow | No secrets in Git/logs; release only after owner approval | SP-042 |
| ST-043 | Verify APK signer/cert and iOS signing/entitlements on physical devices | Authentic install/update; supported route and OS matrix verified | SP-043 |
| ST-044 | Tabletop compromised key/dependency and report intake | Rotate/revoke, contain, rebuild, communicate; no private data in issues | SP-044 |
| ST-045 | Review audit record and simulate proposed ruleset/signing change | Explicit authorization; docs-only discovery remains non-executable | SP-045 |
| ST-046 | Screen reader, lock during export, interrupt reset | Accessible errors, no leakage or partial success | SP-046 |
| ST-047 | Inspect unencrypted fallback after failed DB initialization | No plaintext DB and no silent recreation | SP-001 |
| ST-048 | Inspect iOS app reinstall/restore and Android OEM transfer | No portable device key; incompatible DB enters recovery | SP-002 |
| ST-049 | Inspect release binary and preferences for embedded key | No hardcoded or raw persistent DEK | SP-004 |
| ST-050 | Kill at old-key cleanup and rollback expiry | Never delete sole usable generation/key | SP-007 |
| ST-051 | Existing DB with missing install marker | Do not overwrite or silently reuse orphan key | SP-008 |
| ST-052 | Low-memory device KDF benchmark | Measured supported limits; fail without weaker fallback | SP-009 |
| ST-053 | Wrong passphrase and truncated backup | Generic auth failure, no live mutation | SP-010 |
| ST-054 | Biometric canceled or lockout | No session grant; native fallback only | SP-011 |
| ST-055 | Locked async result/deep link after auth expires | No sensitive result or mutation | SP-012 |
| ST-056 | Background short/long timeout and OS lock | Immediate conceal, correct relock | SP-013 |
| ST-057 | Change revision after step-up; replay action token | Token invalid/repreview; no double execution | SP-014 |
| ST-058 | No device credential configured | Explain/setup required for sensitive export/restore; core local logging remains if encryption supported | SP-014 |
| ST-059 | Biometric enrollment changed while old backup exists | No wipe; recovery path available | SP-016 |
| ST-060 | Inspect file provider grants and exported receiver | Narrow grants, no unintended access | SP-017 |
| ST-061 | iOS screenshot/capture on sensitive screen | Document platform limitation; recents redacted | SP-020 |
| ST-062 | Online device fresh release startup and background/restore error | No app-attributable outbound traffic | SP-022 |
| ST-063 | KDF extreme params, invalid length and duplicate JSON keys | Reject before costly or trusted parsing | SP-024 |
| ST-064 | Authenticated backup with unknown critical policy field | Reject or hold as specified; cannot replace bundled policy | SP-025 |
| ST-065 | Restore after disk full and failed verification | Old generation recoverable | SP-027 |
| ST-066 | Fuzz hostile format and malformed SVG | No crash/hang beyond bounded controlled failure | SP-028 |
| ST-067 | Content version changed while historical exercise retired | History readable, no automatic prescription | SP-029 |
| ST-068 | Delete readiness evidence then attempt progression | Unknown state, hold escalation | SP-034 |
| ST-069 | Full reset interrupted then app restart | Reset resumes before training; no external deletion | SP-036 |
| ST-070 | Export plaintext CSV and restore predating deletion | Explicit disclosure and resurrection warning | SP-037 |
| ST-071 | Inspect repo ruleset and owner-approved permissions | Evidence required; no admin action without approval | SP-039 |
| ST-072 | PR title includes shell syntax or untrusted script | No privileged interpolation/execution | SP-040 |
| ST-073 | Artifact digest mismatched provenance | Reject release | SP-041 |
| ST-074 | Scan CI logs, cache and artifacts for signing canary | No secret exposure | SP-042 |
| ST-075 | Valid signed Android update and iOS provisioning expiry | Update preserves data; unsupported/expired route explained | SP-043 |
| ST-076 | Simulate exposed signing credential | Contain, revoke/rotate per platform, rebuild and notify | SP-044 |
| ST-077 | Lock during export and screen reader on restore | No leak, understandable cancel/recovery | SP-046 |

| ST-078 | Minimum/unsupported OS and security patch matrix | Supported devices verified, unsupported state explained and recovery/export where feasible | SP-047 |
| ST-079 | Install authentic manual update with compatible migration | Signed update preserves history; no runtime network | SP-048 |
| ST-080 | Offline outdated app and incompatible schema/content | Compatibility hold and clear update guidance; no claim remote forced update, no deletion | SP-048 |

## MASVS coverage matrix (planning)
| Group | Requirement IDs | Evidence strategy |
|---|---|---|
| STORAGE | SP-001, SP-002, SP-003 | Sandbox/backup/log inspection |
| CRYPTO | SP-004, SP-005, SP-006, SP-007, SP-008, SP-009, SP-010 | Native key and crypto vectors, fault injection |
| AUTH | SP-011, SP-012, SP-013, SP-014, SP-015, SP-016 | Native auth lifecycle and service bypass tests |
| PLATFORM | SP-017, SP-018, SP-019, SP-020, SP-021 | Manifest/entitlement/IPC and provider tests |
| NETWORK | SP-022, SP-023 | App-attributable traffic and static dependency audit; TLS/pinning conditional N/A |
| CODE | SP-024, SP-025, SP-026, SP-027, SP-028, SP-029, SP-030, SP-031, SP-047, SP-048 | SAST/SCA, input fuzz, schema and domain tests |
| RESILIENCE | SP-032, SP-033, SP-034 | Signing/update and controlled tamper tests |
| PRIVACY | SP-035, SP-036, SP-037, SP-038, SP-046 | Inventory, deletion, notice and disclosure review |
| SUPPLY | SP-039, SP-040, SP-041, SP-042, SP-043, SP-044, SP-045 | SSDF/SLSA-inspired build/repository evidence (not MASVS group) |

Threat trace: TH-001–020 link SP controls in THREAT_MODEL_STRIDE.md; all SP have >=1 test. At architecture freeze exact MASVS/MASTG release, per-control applicability and concrete test IDs. Test physical devices min/max supported OS and representative Android OEMs; debug instrumentation only own test builds, repeat critical tests on release-signed candidate. Crypto known-answer vectors and cross-platform portable file vectors, memory benchmark, key invalidation/rotation, migration/restore crash boundaries, no-runtime-network and exclusion checks. Include accessibility. Release gate: all applicable mandatory controls tested, no unresolved critical/high exploitable risk, medium/low accepted with owner and review date; no safety bypass or private data exposure. Independent security review and exercise/content review required before production. No actual software test results yet.

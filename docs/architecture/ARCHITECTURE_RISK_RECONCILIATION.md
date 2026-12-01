# Integrated architecture risk & threat reconciliation — Phase VIII
All 25 baseline risks retained, 24 open, R22 closed only for Discovery approval. All 40 threat scenarios open; 20 original TH and 20 refined TS overlap, not 40 confirmed vulnerabilities. Initial severity from source; no new residual rating until evidence. No runtime audit, device tests or independent professional/security assessment. Roles proposed, owner availability unknown. Structural references not proof of mitigation.
| Risk | Initial priority | Owner role | Existing stage | Current closure path | Status |
|---|---|---|---|---|---|
| R01 | C | Domain engineer + qualified reviewer | R; before real pilot | TF07/11/19; J03; G03 | Open |
| R02 | H | Content reviewer | R; before real pilot | TF11/17/20; FV07; G03 | Open |
| R03 | H | Owner + content reviewer | Before affected prescription | TF07/11; private verified inventory | Open |
| R04 | H | Domain engineer | R | TF07; D2/unknown/RIR review | Open |
| R05 | H | Domain reviewer | R | TF07/13; J04; G03 | Open |
| R06 | C | Data/security engineer | I/R | TF03–05/08/09; FI01–16; G04 | Open |
| R07 | C | Security engineer + independent reviewer | I/R | TF08/09/16; FV05; G05 | Open |
| R08 | H | Architect | A | TF02/03; FV03 | Open |
| R09 | H | Security engineer | A design; I/R verify | TF04/05/10/16; FV04/08 | Open |
| R10 | H | Owner + architect | A | TF01/14; FV01/06; PM | Open |
| R11 | H | Owner + release engineer | A feasibility; R install | TF01/18; FV01/08 | Open |
| R12 | H | Release engineer | A/R | TF01/18; FV01/08 | Open |
| R13 | H | Owner + rights reviewer | Before external distribution; R | TF11/17; G08 | Open |
| R14 | C | Maintainer | Before implementation/release | TF15/18; CI01–08; G07 | Open |
| R15 | H | Owner + legal reviewer | R / before public route | TF17/18; G08 | Open |
| R16 | H | Data engineer | R | TF05/06/08/09; FI; G04 | Open |
| R17 | H | Product/QA engineer | A before implementation | TF19; master trace; AE03 | Open |
| R18 | M | Architect/QA | A target freeze; R benchmark | TF14; PB01–15; G06 | Open |
| R19 | H | Owner | Before real pilot/R | TF20; G03/G05 | Open |
| R20 | M | Owner + architect | A | TF01/14/20; FV01/06 | Open |
| R21 | H | Security/release engineer | R | TF16/18/20; CODE-2; G05/G10 | Open |
| R22 | H | Product owner | D | Closed DC-008; not ARD-008 or implementation | Closed (Discovery only) |
| R23 | H | Content/security reviewer | Before applicable implementation decision/R | TF07/11/16/17; evidence review | Open |
| R24 | H | Architect + security reviewer | A/I | TF04/10/16; FV04 | Open |
| R25 | M | Owner/maintainer | R | TF18/20; G10 | Open |
## Original threats
| ID | STRIDE | Boundary | Initial | Baseline control | Discovery planned oracle refs | Related refined threats (not exhaustive) | Status |
|---|---|---|---|---|---|---|---|
| TH-001 | S | B1/B5 | H | SP-011, SP-012, SP-013, SP-014, SP-016 | ST-011, ST-054, ST-012, ST-055, ST-013, ST-056, ST-014, ST-057, ST-058, AT-015, AT-026, ST-016, ST-059 | TS01, TS05, TS06 | Open |
| TH-002 | S | B6 | C | SP-032, SP-041, SP-042, SP-043 | ST-032, ST-041, ST-073, ST-042, ST-074, ST-043, ST-075 | TS03, TS19 | Open |
| TH-003 | T | B2/B3 | H | SP-001, SP-006, SP-025, SP-026, SP-029, SP-034 | ST-001, ST-047, ST-006, ST-025, ST-064, ST-026, ST-029, ST-067, AT-022, ST-034, ST-068 | TS02, TS03, TS12 | Open |
| TH-004 | T | B4 | H | SP-009, SP-010, SP-024, SP-025, SP-027, SP-028 | ST-009, ST-052, ST-010, ST-053, ST-024, ST-063, ST-025, ST-064, ST-027, ST-065, ST-028, ST-066 | TS08, TS09, TS10, TS20 | Open |
| TH-005 | T | B3/B4 | H | SP-025, SP-027, SP-029, SP-034, SP-037 | ST-025, ST-064, ST-027, ST-065, ST-029, ST-067, AT-022, ST-034, ST-068, ST-037, ST-070 | TS06, TS08, TS13 | Open |
| TH-006 | T | B6 | C | SP-029, SP-030, SP-039, SP-040, SP-041, SP-042, SP-043 | ST-029, ST-067, AT-022, ST-030, ST-039, ST-071, ST-040, ST-072, ST-041, ST-073, ST-042, ST-074, ST-043, ST-075 | TS03, TS18 | Open |
| TH-007 | R | B2/B3 | M | SP-026, SP-029, SP-034, SP-036 | ST-026, ST-029, ST-067, AT-022, ST-034, ST-068, ST-036, ST-069, AT-025 | TS16 | Open |
| TH-008 | R | B6 | H | SP-041, SP-042, SP-043, SP-044 | ST-041, ST-073, ST-042, ST-074, ST-043, ST-075, ST-044, ST-076 | TS03, TS19 | Open |
| TH-009 | I | B3/B5 | H | SP-001, SP-002, SP-003, SP-004, SP-005, SP-006, SP-007, SP-008 | ST-001, ST-047, ST-002, ST-048, ST-003, ST-004, ST-049, ST-005, ST-006, ST-007, ST-050, ST-008, ST-051, AT-016 | TS02, TS04, TS14 | Open |
| TH-010 | I | B4 | H | SP-005, SP-009, SP-010, SP-024, SP-037 | ST-005, ST-009, ST-052, ST-010, ST-053, ST-024, ST-063, ST-037, ST-070 | TS11 | Open |
| TH-011 | I | B1/B5 | H | SP-003, SP-013, SP-020, SP-046 | ST-003, ST-013, ST-056, ST-020, ST-061, ST-046, ST-077 | TS04, TS07 | Open |
| TH-012 | I | B5 | H | SP-001, SP-002, SP-004, SP-019, SP-023 | ST-001, ST-047, ST-002, ST-048, ST-004, ST-049, ST-019, ST-023 | TS15 | Open |
| TH-013 | I | B6 | C | SP-003, SP-030, SP-039, SP-040, SP-042, SP-044 | ST-003, ST-030, ST-039, ST-071, ST-040, ST-072, ST-042, ST-074, ST-044, ST-076 | TS04, TS18 | Open |
| TH-014 | I | B5/B6 | H | SP-017, SP-021, SP-022, SP-023, SP-035, SP-038 | ST-017, ST-060, ST-021, ST-022, ST-062, ST-023, ST-035, ST-038 | TS18 | Open |
| TH-015 | D | B4 | H | SP-024, SP-028 | ST-024, ST-063, ST-028, ST-066 | TS09, TS20 | Open |
| TH-016 | D | B3/B5 | H | SP-007, SP-008, SP-016, SP-027, SP-028, SP-036 | ST-007, ST-050, ST-008, ST-051, AT-016, ST-016, ST-059, ST-027, ST-065, ST-028, ST-066, ST-036, ST-069, AT-025 | TS05, TS12, TS14 | Open |
| TH-017 | D | B6 | H | SP-042, SP-043, SP-044 | ST-042, ST-074, ST-043, ST-075, ST-044, ST-076 | TS19 | Open |
| TH-018 | E | B1/B2/B5 | H | SP-011, SP-012, SP-013, SP-014, SP-017, SP-018, SP-019, SP-046 | ST-011, ST-054, ST-012, ST-055, ST-013, ST-056, ST-014, ST-057, ST-058, AT-015, AT-026, ST-017, ST-060, ST-018, ST-019, ST-046, ST-077 | TS01, TS06, TS17 | Open |
| TH-019 | E | B4/B2 | C | SP-021, SP-024, SP-025, SP-026, SP-029, SP-034 | ST-021, ST-024, ST-063, ST-025, ST-064, ST-026, ST-029, ST-067, AT-022, ST-034, ST-068 | TS10, TS17 | Open |
| TH-020 | E | B6 | C | SP-039, SP-040, SP-041, SP-042, SP-045 | ST-039, ST-071, ST-040, ST-072, ST-041, ST-073, ST-042, ST-074, ST-045 | TS18, TS19 | Open |
## Refined threats
| ID | STRIDE | Scenario | Source | Discovery planned oracle refs | Verification context | Status |
|---|---|---|---|---|---|---|
| TS01 | S | Forged local auth callback | SP-011/014 | ST-011, ST-054, ST-014, ST-057, ST-058, AT-015, AT-026 | AUTH; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS02 | T | Swap wrapped DEK across generation | SP-004/007 | ST-004, ST-049, ST-007, ST-050 | CRYPTO; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS03 | T | Modify cipher/provider or select plaintext | SP-001/006 | ST-001, ST-047, ST-006 | STORAGE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS04 | I | Leak keys via managed memory/logs | SP-003/005 | ST-003, ST-005 | CRYPTO; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS05 | D | Biometric re-enrollment invalidates key | SP-008/016 | ST-008, ST-051, AT-016, ST-016, ST-059 | AUTH; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS06 | T | Replay step-up for different destination or revision | SP-014 | ST-014, ST-057, ST-058, AT-015, AT-026 | AUTH; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS07 | I | Background callback discloses preview | SP-013/020 | ST-013, ST-056, ST-020, ST-061 | PLATFORM; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS08 | T | Provider mutates file after preview | SP-019/027 | ST-019, ST-027, ST-065 | CODE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS09 | D | Attacker header triggers extreme KDF/alloc | SP-024/028 | ST-024, ST-063, ST-028, ST-066 | CODE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS10 | T | Authenticated malicious logical data | SP-025/029 | ST-025, ST-064, ST-029, ST-067, AT-022 | CODE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS11 | I | Backup destination leaks plaintext or false verified | SP-010/019 | ST-010, ST-053, ST-019 | STORAGE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS12 | T | Crash during control publication mixes keys/DB | SP-007/027 | ST-007, ST-050, ST-027, ST-065 | STORAGE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS13 | T | Deleted data resurrected via rollback | SP-036 | ST-036, ST-069, AT-025 | PRIVACY; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS14 | D | Cleanup deletes sole key or copy | SP-008 | ST-008, ST-051, AT-016 | STORAGE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS15 | I | OS backup/transfer copies private files | SP-002 | ST-002, ST-048 | PRIVACY; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS16 | R | Misleading audit of auth/progression | SP-015/034 | ST-015, ST-034, ST-068 | RESILIENCE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS17 | E | Untrusted intent bypasses authorization | SP-017/018 | ST-017, ST-060, ST-018 | PLATFORM; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS18 | I | Dependency/runtime outbound traffic | SP-022/038 | ST-022, ST-062, ST-038 | NETWORK; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS19 | T | Old authentic metadata rollback by compromised OS | SP-033 | ST-033 | RESILIENCE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
| TS20 | D | Provider memory pressure during single AEAD | SP-028 | ST-028, ST-066 | CODE; [Phase VII mapping](../qa/MASVS_MASTG_VERIFICATION.md) | Open |
Original [risk](../discovery/RISK_BLOCKER_REGISTER.md), [TH](../discovery/THREAT_MODEL_STRIDE.md), [TS](SECURITY_THREAT_REFINEMENT.md) preserve full descriptions/limitations. Map references through SP rows in Master PRD trace, SAT/AST/RAT/FI and exact MASTG procedures for actual evidence. A source citation does not prove case sufficiency. Original TH to TS links contextual, not replacement, not every TH has exact TS counterpart. B6 build/signing threats also require CI/DA/G07/08, not just runtime tests. Domain safety risks R01–05 require professional reviewer; no clinical proof. R17 group semantic coverage not closed by structural matrix. R21 offline update residual requires independent review; cannot accept mandatory privacy/safety violations. Incident trigger reopen affected risk and invalidated evidence. 

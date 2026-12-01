# R17 business-rule semantic reconciliation v0.4 (analyst review)
2026-12-01; input 8d70c8930c5159b95485708ae4c7e0a2660b7e93. 116 authoritative numbered rules (TBR30/KBR16/DBR30/SR24/PSR16, including compact prose) and primary product links individually reviewed. Oracle stimulus/expected wording for each linked product is in companion product reconciliation, not duplicated here. Derived source navigation not proof of semantic sufficiency. Existing IDs, priorities and count retained; no new rule or tests executed.
| Rule | Actual authoritative rule text | Product links | Planned discovery oracle refs | Derived navigation | Analyst residual boundary |
|---|---|---|---|---|---|
| TBR-001 | Safety hold overrides all progression and substitutes | TD-030, TD-019, TD-012, TD-013 | DT-057, DT-061, DT-036, DT-037, DT-038, DT-018, DT-019, DT-020, DT-062, AT-019, DT-021, DT-023, DT-063 | ARQ-001, ARQ-002, ARQ-019, ARQ-036, ARQ-055, ARQ-134, ARQ-153, ARQ-165, ARQ-008, ARQ-012, ARQ-024, ARQ-184, ARQ-039, ARQ-043, ARQ-044, ARQ-154, ARQ-007, ARQ-025, ARQ-040, ARQ-051, ARQ-255 | Safety hold before progression/substitute; urgent help even save failure. |
| TBR-002 | Unknown metadata/safety -> no escalation | TD-012, TD-018 | DT-018, DT-019, DT-020, DT-062, AT-019, DT-022, DT-034, DT-035 | ARQ-039, ARQ-043, ARQ-044, ARQ-154, ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-047, ARQ-129, ARQ-156, ARQ-213 | Unknown metadata/safety holds; no default clearance. |
| TBR-003 | Variant change -> reset comparable baseline | TD-001, TD-019, TD-020 | DT-001, DT-002, DT-036, DT-037, DT-038, DT-039, DT-040 | ARQ-044, ARQ-252, ARQ-008, ARQ-012, ARQ-024, ARQ-184, ARQ-023, ARQ-025, ARQ-047 | Material profile new epoch; reviewed editorial equivalence only. |
| TBR-004 | Deduplicate group and parent totals | TD-002 | DT-003 | ARQ-032, ARQ-252 | Historical parent/role dedup, unknown distinct. |
| TBR-005 | Exclude warm-up/conditioning from hypertrophy count | TD-008 | DT-011, DT-012, DT-064, AT-024 | ARQ-032, ARQ-169, ARQ-177, ARQ-178, ARQ-179, ARQ-183 | Exclude warmup/rehearsal/conditioning. |
| TBR-006 | Both sides required for paired complete set | TD-007 | DT-009, DT-010 | ARQ-015, ARQ-016, ARQ-034 | Both sides complete, partial retained on skip. |
| TBR-007 | Mode-specific tonnage only | TD-009 | DT-013, DT-014, DT-015 | ARQ-033, ARQ-177, ARQ-179, ARQ-180, ARQ-182 | Mode-specific exact formulas, unknown and overflow. |
| TBR-008 | D2 valid recent comparable sessions, RIR sufficient -> L1 +1 within range | TD-012 | DT-018, DT-019, DT-020, DT-062, AT-019 | ARQ-039, ARQ-043, ARQ-044, ARQ-154 | D2 distinct fresh sessions, +1 within range, epoch and nonreuse. |
| TBR-009 | All ceiling sets twice, RIR >=3, safe attainable increment <=10% -> L2 load proposal | TD-013, TD-018 | DT-021, DT-023, DT-063, DT-022, DT-034, DT-035 | ARQ-007, ARQ-025, ARQ-040, ARQ-044, ARQ-051, ARQ-255, ARQ-005, ARQ-006, ARQ-008, ARQ-047, ARQ-129, ARQ-156, ARQ-213 | Ceiling twice, RIR and smallest feasible each-channel cap, L2. |
| TBR-010 | New sets or recent conflicting session -> hold load | TD-013, TD-014 | DT-021, DT-023, DT-063, DT-024, DT-025, DT-026, AT-021 | ARQ-007, ARQ-025, ARQ-040, ARQ-044, ARQ-051, ARQ-255, ARQ-014, ARQ-042, ARQ-050, ARQ-157, ARQ-207, ARQ-214 | New sets or recent conflict hold; mixed-axis cross-request candidate. |
| TBR-011 | Set increase within exercise and weekly budget, approval | TD-014 | DT-024, DT-025, DT-026, AT-021 | ARQ-014, ARQ-042, ARQ-050, ARQ-051, ARQ-157, ARQ-207, ARQ-214, ARQ-255 | Stable profile/week positive ledger, no reset/refund. |
| TBR-012 | No forced failure, respect phase minimum RIR | TD-011, TD-012 | DT-017, DT-018, DT-019, DT-020, DT-062, AT-019 | ARQ-009, ARQ-039, ARQ-043, ARQ-044, ARQ-154 | Phase min RIR; no forced failure. |
| TBR-013 | Rest or technique insufficient -> reduce/hold not hurry | TD-011, TD-016 | DT-017, DT-030, DT-031, DT-032, AT-024 | ARQ-009, ARQ-010, ARQ-020 | Preserve required rest/technique; do not hurry. |
| TBR-014 | Over time budget -> drop optional demand first, approval for plan | TD-016 | DT-030, DT-031, DT-032, AT-024 | ARQ-010, ARQ-020 | Whole time, optional drop first, persistent edit L2. |
| TBR-015 | Missed session -> no stacked automatic volume | TD-017, TD-027 | DT-033, DT-053 | ARQ-011, ARQ-013, ARQ-157, ARQ-207 | Missed no makeup, stable occurrence lineage. |
| TBR-016 | Unattainable/shared unsafe configuration -> exclude | TD-018 | DT-022, DT-034, DT-035 | ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-047, ARQ-129, ARQ-156, ARQ-213 | Shared conservation/rating and dynamic suitability. |
| TBR-017 | Substitution partial match labeled, no safe candidate -> gap | TD-019 | DT-036, DT-037, DT-038 | ARQ-008, ARQ-012, ARQ-024, ARQ-184 | Guarded edge/purpose, explicit partial match/gap. |
| TBR-018 | Push-up variation -> record own metric, no body-mass tonnage | TD-020 | DT-039, DT-040 | ARQ-023, ARQ-024, ARQ-025, ARQ-047 | Own board profile, no body mass tonnage. |
| TBR-019 | Unknown sport load -> no jump escalation | TD-021, TD-023 | DT-041, DT-042, DT-046, DT-047, DT-048, DT-049 | ARQ-026, ARQ-048, ARQ-136, ARQ-156, ARQ-189, ARQ-190, ARQ-192, ARQ-028, ARQ-029, ARQ-191 | Unknown sport load no jump escalation. |
| TBR-020 | Match near or changed -> restrict/revalidate | TD-022 | DT-043, DT-044, DT-045 | ARQ-027, ARQ-048 | Restrictive known/unknown match windows and changed match. |
| TBR-021 | Landing prerequisite then quality-first unweighted jump | TD-023 | DT-046, DT-047, DT-048, DT-049 | ARQ-028, ARQ-029, ARQ-048, ARQ-191 | Reviewed landing/skill/gear, no calendar unlock. |
| TBR-022 | Pain/fatigue/unstable landing -> stop relevant work | TD-023, TD-024, TD-030 | DT-046, DT-047, DT-048, DT-049, DT-050, DT-057, DT-061 | ARQ-028, ARQ-029, ARQ-048, ARQ-191, ARQ-030, ARQ-001, ARQ-002, ARQ-019, ARQ-036, ARQ-055, ARQ-134, ARQ-153, ARQ-165 | Affected stop with urgent override, no clinical claim. |
| TBR-023 | Phase dates only review windows; explicit approval | TD-025 | DT-051 | ARQ-009, ARQ-049, ARQ-130 | Phase review not calendar unlock, fixed roster L2. |
| TBR-024 | Week 12 -> reassessment not forced upgrade | TD-026 | DT-052 | ARQ-013, ARQ-049 | Cycle reassessment and no forced upgrade. |
| TBR-025 | >=4 valid comparable sessions no improvement -> possible plateau, assess causes | TD-015 | DT-027, DT-028, DT-029 | ARQ-013, ARQ-052, ARQ-053 | Four comparable nonprogress possible plateau Should, assess reps/quality. |
| TBR-026 | Repeated fatigue -> deload proposal; reassess after | TD-015 | DT-027, DT-028, DT-029 | ARQ-013, ARQ-052, ARQ-053 | Deload Must, integer allocation and reassess no auto return. |
| TBR-027 | Corrections invalidate future recommendations not old decisions | TD-029 | DT-056 | ARQ-018, ARQ-045, ARQ-056, ARQ-057 | Correction not historic target rewrite, consumption nonreuse, deletion precedence. |
| TBR-028 | Never use sport AU as clinical risk cutoff | TD-021 | DT-041, DT-042 | ARQ-026, ARQ-048, ARQ-136, ARQ-156, ARQ-189, ARQ-190, ARQ-192 | AU descriptive not clinical cutoff. |
| TBR-029 | Unreviewed media/variant not eligible for automatic program | TD-005, TD-028 | DT-006, DT-054, DT-055, AT-027 | ARQ-022, ARQ-038, ARQ-054 | Unreviewed draft/variant/media blocked, exact trusted eligibility. |
| TBR-030 | Full-body coverage gaps shown, not solved by forced volume | TD-004, TD-008 | DT-005, DT-011, DT-012, DT-064, AT-024 | ARQ-032, ARQ-169, ARQ-177, ARQ-178, ARQ-179, ARQ-183 | Show coverage gaps, no forced volume. |
| KBR-001 | draft blocked | KB-010 | KT-019, KT-020 | ARQ-022, ARQ-172, ARQ-174 | Draft ineligible, trusted exact reviewed manifest. |
| KBR-002 | safety before scoring | KB-018 | KT-013, KT-039 | ARQ-170 | Hard safety filter before rank. |
| KBR-003 | unresolved edge blocks release | KB-007 | KT-014, KT-015, KT-016 | ARQ-170 | Exact edge versions resolve or disabled. |
| KBR-004 | progression cycle blocked | KB-007 | KT-014, KT-015, KT-016 | ARQ-170 | No progression cycles, bounded substitute traversal. |
| KBR-005 | new baseline | KB-008 | KT-004, KT-017 | ARQ-168 | New baseline for material profile change. |
| KBR-006 | no false anatomical precision | KB-003, KB-011 | KT-005, KT-006, KT-021, AT-027 | ARQ-169, ARQ-185, ARQ-186, ARQ-174 | No invented anatomical precision. |
| KBR-007 | participation != direct sets | KB-003 | KT-005, KT-006 | ARQ-169, ARQ-185, ARQ-186 | Participation vs direct sets, no equivalent sum. |
| KBR-008 | unknown gear blocks | KB-004 | KT-007, KT-008, KT-009, KT-040 | ARQ-170 | Unknown gear blocks affected prescription. |
| KBR-009 | missing rights blocks | KB-012, KB-016 | KT-022, KT-024, KT-025, KT-033, KT-023 | ARQ-173 | Item-level rights and review digest. |
| KBR-010 | no remote media | KB-013, KB-015 | KT-026, KT-027, KT-028, KT-031 | ARQ-175, ARQ-172 | Offline assets and actual binary egress review. |
| KBR-011 | version match | KB-002, KB-020 | KT-003, KT-036 | ARQ-168, ARQ-172, ARQ-208 | Exact profile/content/taxonomy versions. |
| KBR-012 | no executable assets | KB-014, KB-015 | KT-029, KT-030, KT-032, KT-031 | ARQ-173, ARQ-172 | No executable markup/external resources. |
| KBR-013 | retired IDs resolve | KB-020 | KT-036 | ARQ-172, ARQ-208 | Retired IDs historical, no current eligibility. |
| KBR-014 | missing media blocks release | KB-010, KB-013 | KT-019, KT-020, KT-026, KT-027, KT-028 | ARQ-022, ARQ-172, ARQ-174, ARQ-175 | Missing media/accessible guide blocks used release. |
| KBR-015 | no self-modifying policy | KB-010, KB-015 | KT-019, KT-020, KT-031 | ARQ-022, ARQ-172, ARQ-174 | No imported policy execution or self-rewrite. |
| KBR-016 | DC-002 approval | KB-018 | KT-013, KT-039 | ARQ-170 | DC002 L2 and safety precedence, native auth distinct. |
| DBR-001 | Committed store wins over UI/cache | DL-001 | LT-001 | ARQ-058 | Committed store beats stale cache/UI. |
| DBR-002 | No acknowledgement before durable commit | DL-006 | LT-006, LT-035, LT-036 | ARQ-017, ARQ-062, ARQ-092, ARQ-132, ARQ-133, ARQ-204, ARQ-218 | Durable commit before acknowledgement, uncertain reconcile. |
| DBR-003 | Same idempotency key = same logical result | DL-006 | LT-006, LT-035, LT-036 | ARQ-017, ARQ-062, ARQ-092, ARQ-132, ARQ-133, ARQ-204, ARQ-218 | Same namespace/intent replay, mismatch conflict. |
| DBR-004 | Partial side remains partial | DL-007 | LT-007, LT-037 | ARQ-016, ARQ-063, ARQ-131, ARQ-144, ARQ-251 | Partial side factual, skip does not erase. |
| DBR-005 | Actual correction never rewrites historic target | DL-005 | LT-005 | ARQ-015, ARQ-018, ARQ-061, ARQ-158, ARQ-177 | Correction not target rewrite or fresh evidence. |
| DBR-006 | Unknown != zero; estimated != measured | DL-003 | LT-003 | ARQ-004, ARQ-059 | Typed state/value/provenance, zero distinct. |
| DBR-007 | Timezone does not rewrite historical day | DL-004 | LT-004 | ARQ-060, ARQ-093, ARQ-187 | Portable stored local_day across zone. |
| DBR-008 | Clock anomaly never fabricates time | DL-031 | LT-031, LT-060 | ARQ-075, ARQ-139 | Clock anomaly timer uncertain. |
| DBR-009 | No silent reset on error | DL-012 | LT-012, LT-042 | ARQ-067, ARQ-219, ARQ-241 | Missing key/corruption no silent reset. |
| DBR-010 | Migration activates only after verification | DL-010, DL-011 | LT-010, LT-040, LT-011, LT-041, LT-062 | ARQ-066, ARQ-067, ARQ-102, ARQ-219, ARQ-241 | Stage verification before migration activation. |
| DBR-011 | Unsupported future version never silently downgraded | DL-010, DL-012 | LT-010, LT-040, LT-012, LT-042 | ARQ-066, ARQ-067, ARQ-219, ARQ-241 | Unsupported future no downgrade/write. |
| DBR-012 | Never delete sole recoverable copy | DL-011, DL-012 | LT-011, LT-041, LT-062, LT-012, LT-042 | ARQ-067, ARQ-102, ARQ-219, ARQ-241 | Preserve sole recoverable copy only if barrier eligible; otherwise recovery. |
| DBR-013 | Deletion supersedes audit retention | DL-013, DL-014 | LT-013, LT-014, AT-025 | ARQ-068, ARQ-056, ARQ-084, ARQ-113, ARQ-150, ARQ-220 | Erasure overrides audit, no personal tombstone. |
| DBR-014 | Missing safety evidence -> unknown/reassess | DL-016 | LT-016, AT-025 | ARQ-056, ARQ-069, ARQ-114, ARQ-165 | Missing safety evidence unknown/reassess. |
| DBR-015 | External copies independent; no remote erase | DL-027 | LT-027, LT-058 | ARQ-081 | External copies independent, resurrection warning. |
| DBR-016 | Snapshot at one consistent revision | DL-019 | LT-019, LT-043, LT-061 | ARQ-077, ARQ-253 | Consistent snapshot revision/immutable bytes. |
| DBR-017 | Authenticate before parsing/trusting payload | DL-019, DL-020 | LT-019, LT-043, LT-061, LT-020, LT-044, LT-045, LT-046, LT-047, LT-048, LT-049 | ARQ-077, ARQ-253, ARQ-078, ARQ-108 | Full AEAD auth before parser. |
| DBR-018 | Header/KDF limits checked before expensive work | DL-020 | LT-020, LT-044, LT-045, LT-046, LT-047, LT-048, LT-049 | ARQ-078, ARQ-108, ARQ-253 | Exact framing/KDF bounds before costly work. |
| DBR-019 | No untrusted SQL/files/executable content | DL-020 | LT-020, LT-044, LT-045, LT-046, LT-047, LT-048, LT-049 | ARQ-078, ARQ-108, ARQ-253 | No raw DB/SQL/code. |
| DBR-020 | Preview is nonmutating | DL-021 | LT-021, LT-050 | ARQ-078 | Preview nonmutating and stale rev denied. |
| DBR-021 | Explicit confirmation for replacement | DL-021 | LT-021, LT-050 | ARQ-078 | Separate fresh activation confirmation. |
| DBR-022 | No concurrent writes during activation | DL-032 | LT-032 | ARQ-071, ARQ-112, ARQ-145 | Exclusive maintenance/writer. |
| DBR-023 | Crash recovers old or new complete generation, never mixture | DL-022 | LT-022, LT-051, LT-052 | ARQ-079, ARQ-112, ARQ-145, ARQ-147 | Complete DB/key generation, barrier eligible. |
| DBR-024 | Repeated restore never appends duplicates | DL-034 | LT-034 | ARQ-079, ARQ-111 | Repeat replace no append. |
| DBR-025 | Restored future recommendations revalidated | DL-024 | LT-024, LT-065 | ARQ-080, ARQ-111, ARQ-166 | Fresh restored target review, no approval replay. |
| DBR-026 | Local key/passphrase never exported | DL-019, DL-025 | LT-019, LT-043, LT-061, LT-025, LT-055 | ARQ-077, ARQ-253, ARQ-083 | No local key/passphrase transfer. |
| DBR-027 | Verify destination before claiming verified backup | DL-026 | LT-026, LT-056, LT-057, AT-026 | ARQ-076, ARQ-110, ARQ-140, ARQ-146 | Readback verified or written/unverified. |
| DBR-028 | Reminder is not export | DL-026 | LT-026, LT-056, LT-057, AT-026 | ARQ-076, ARQ-110, ARQ-140, ARQ-146 | Reminder never export. |
| DBR-029 | No automatic cloud/OS transfer; warn about provider | DL-002, DL-025, DL-027 | LT-002, LT-025, LT-055, LT-027, LT-058 | ARQ-083, ARQ-081 | No automatic cloud/OS transfer by app, provider warning. |
| DBR-030 | No primary-device merge or last-write-wins | DL-034 | LT-034 | ARQ-079, ARQ-111 | No merge/LWW. |
| SR-001 | mandatory encryption independent of lock | SP-001, SP-006 | ST-001, ST-047, ST-006 | ARQ-082, ARQ-094, ARQ-224 | Encryption independent of lock. |
| SR-002 | no plaintext or weak fallback | SP-006, SP-009 | ST-006, ST-009, ST-052 | ARQ-082, ARQ-094, ARQ-105 | No plaintext or weaker fallback. |
| SR-003 | key unavailable -> preserve encrypted data, recovery | SP-008 | ST-008, ST-051, AT-016 | ARQ-082, ARQ-096, ARQ-149 | Preserve ciphertext and recovery. |
| SR-004 | no embedded keys or credentials | SP-004 | ST-004, ST-049 | ARQ-095 | No embedded credentials/keys. |
| SR-005 | unique key purpose | SP-005 | ST-005 | ARQ-095 | Independent key purposes. |
| SR-006 | auth does not equal user approval | SP-015, SP-034 | ST-015, ST-034, ST-068 | ARQ-041, ARQ-118 | Auth distinct from L2. |
| SR-007 | locked denies private service calls | SP-012 | ST-012, ST-055 | ARQ-097 | Locked denies all private services. |
| SR-008 | fresh action-bound step-up | SP-014 | ST-014, ST-057, ST-058, AT-015, AT-026 | ARQ-078, ARQ-099, ARQ-101, ARQ-127, ARQ-147, ARQ-164 | Scoped fresh one-use proof. |
| SR-009 | no automatic wipe from auth failure | SP-015 | ST-015 | ARQ-041 | Auth failure no wipe. |
| SR-010 | no auth bypass of safety | SP-015, SP-034 | ST-015, ST-034, ST-068 | ARQ-041, ARQ-118 | Safety overrides auth. |
| SR-011 | validate authenticated import | SP-024, SP-025 | ST-024, ST-063, ST-025, ST-064 | ARQ-107, ARQ-222, ARQ-083, ARQ-108, ARQ-147 | AEAD still strict schema/semantic validation. |
| SR-012 | no untrusted executable content | SP-021, SP-025, SP-029 | ST-021, ST-025, ST-064, ST-029, ST-067, AT-022 | ARQ-083, ARQ-108, ARQ-147, ARQ-222, ARQ-158, ARQ-208 | No executable payload. |
| SR-013 | unknown policy or variant holds future prescription | SP-029, SP-034 | ST-029, ST-067, AT-022, ST-034, ST-068 | ARQ-158, ARQ-208, ARQ-118 | Unknown trusted policy/profile holds. |
| SR-014 | no hidden network | SP-022, SP-023 | ST-022, ST-062, ST-023 | ARQ-104, ARQ-142, ARQ-205, ARQ-227 | Zero app egress attributed. |
| SR-015 | user chooses external destination | SP-019, SP-023, SP-037 | ST-019, ST-023, ST-037, ST-070 | ARQ-103, ARQ-109, ARQ-110, ARQ-146, ARQ-104, ARQ-227, ARQ-121 | User-chosen external provider only. |
| SR-016 | no personal data in logs/repo | SP-003, SP-035, SP-039 | ST-003, ST-035, ST-039, ST-071 | ARQ-116, ARQ-160, ARQ-205, ARQ-226, ARQ-231, ARQ-232, ARQ-234 | Redacted logs/synthetic public repo. |
| SR-017 | deletion supersedes audit | SP-036 | ST-036, ST-069, AT-025 | ARQ-090, ARQ-113, ARQ-150, ARQ-257 | Deletion supersedes audit. |
| SR-018 | no false security/compliance claim | SP-037, SP-048 | ST-037, ST-070, ST-079, ST-080 | ARQ-121, ARQ-242 | No false compliance/security claims. |
| SR-019 | no release unsigned/unverified | SP-032, SP-043 | ST-032, ST-043, ST-075 | ARQ-237, ARQ-238, ARQ-236 | Authentic signer/digest, no signing now. |
| SR-020 | no secrets in untrusted CI | SP-040, SP-042 | ST-040, ST-072, ST-042, ST-074 | ARQ-233, ARQ-243 | Untrusted PR no secrets/writes. |
| SR-021 | no unresolved critical/high exploitable release risk | SP-030, SP-041, SP-045 | ST-030, ST-041, ST-073, ST-045 | ARQ-087, ARQ-120, ARQ-232 | Open high/critical exploitable or safety risk blocks. |
| SR-022 | no admin changes without authorization | SP-045 | ST-045 | supplemental/related review | No unapproved admin. |
| SR-023 | no forced root/jailbreak wipe | SP-033 | ST-033 | ARQ-118, ARQ-248 | Compromised-device warning, no forced wipe. |
| SR-024 | no automatic key recreation over existing data | SP-008 | ST-008, ST-051, AT-016 | ARQ-082, ARQ-096, ARQ-149 | Missing key/marker never recreate. |
| PSR-001 | approved specific baseline prevails | PS-001 | PT-001, PT-029 | supplemental/related review | Specific approved precedence; conflict recorded. |
| PSR-002 | no silent Must waiver | PS-002, PS-003 | PT-002, PT-030, PT-003, PT-031 | supplemental/related review | All Must preserved. |
| PSR-003 | both platforms stable parity | PS-004 | PT-004, PT-032 | ARQ-239 | Both OS stable parity. |
| PSR-004 | lock capability mandatory | PS-002, PS-016 | PT-002, PT-030, PT-016, PT-045 | ARQ-248 | Lock capability mandatory, use optional, encryption independent. |
| PSR-005 | reviewed content only | PS-013 | PT-013, PT-041, PT-042, AT-023 | ARQ-244 | Reviewed content incl seed/rights. |
| PSR-006 | no clinical claim | PS-014, PS-020 | PT-014, PT-043, PT-020, PT-049 | ARQ-244 | No clinical claims. |
| PSR-007 | no real data before protection | PS-012, PS-015 | PT-012, PT-040, AT-028, PT-015, PT-044 | ARQ-240, ARQ-245 | No real data before protection. |
| PSR-008 | zero runtime networking | PS-016 | PT-016, PT-045 | ARQ-248 | Zero runtime egress. |
| PSR-009 | scope change approval | PS-028 | PT-028, PT-056 | supplemental/related review | Scope change explicit approval. |
| PSR-010 | no unapproved store submission | PS-010 | PT-010, PT-037, PT-038 | ARQ-239 | Store route separate permission. |
| PSR-011 | no unapproved costs/accounts/signing | PS-024 | PT-024, PT-053 | supplemental/related review | No unapproved cost/account/signing. |
| PSR-012 | no open critical/high exploitable or safety risk release | PS-012, PS-022 | PT-012, PT-040, AT-028, PT-022, PT-051 | ARQ-240, ARQ-231, ARQ-232, ARQ-235 | High/critical exploitable/safety risk blocks. |
| PSR-013 | no destructive migration | PS-011, PS-015 | PT-011, PT-039, PT-015, PT-044 | ARQ-240, ARQ-245 | No destructive migration; deletion floor. |
| PSR-014 | support/expiry transparent | PS-008, PS-021 | PT-008, PT-035, PT-036, PT-021, PT-050 | ARQ-238, ARQ-241, ARQ-242 | Honest expiry/manual support. |
| PSR-015 | planned tests not passes | PS-027 | PT-027, PT-055, AT-028 | ARQ-161, ARQ-210, ARQ-247 | Planned not passed, independent QA. |
| PSR-016 | preserve ownership on sunset | PS-026 | PT-026, PT-054 | ARQ-246 | Sunset owner data access where feasible. |
TBR011 legacy scope reconciles DG04 provisionally; TBR025 plateau Should and TBR026 deload Must; DBR012 sole copy constrained by committed deletion floor; SR006 auth distinct from L2; PSR004 mandatory lock capability not mandatory setting; PSR010 store conditional; PSR015 planned count not pass. All116 reviewed at analyst level, independent crosswalk of each linked ARQ oracle sufficiency remains required. No R17 closure, no test execution.
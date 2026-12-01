# Master atomic requirement traceability — Phase VIII proposed
Baseline ea33babe03ea3602d135bcf8df03226ffbdb9a7a; 249 prior derived requirements + 10 new =259. 164 explicit product requirements, 20 legacy grouped ranges, 116 numbered rules, AF-001–020 remain separately authoritative. 389 Discovery +20 AF +529 prior derived +12 XAT =950 planned checks (possible overlap), no execution. Every ARQ row retains actual source context verbatim, not invented historical individual mappings. Group-level links inherit RF retained feature, legacy tests and gate; not proof of one-to-one coverage or semantic adequacy. Source and test links resolve to files (not assumed anchors). Priority preserved; see reconciliation for conditional features. All rows planned; R17 open pending owner/QA semantic approval.
## Atomic register
| ID | Work package | Source context | Requirement | Priority | Planned oracle | Definition / test source |
|---|---|---|---|---|---|---|
| ARQ-001 | RF-001 | TD-030; TIG | Local editable profile; optional private inputs; no account | Must | DF-001 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-002 | RF-001 | TD-030; TIG | Unknown safety distinct from absence | Must | DF-002, DF-076 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-003 | RF-001 | DC-002; GOV-001–006 | Goal change requires L2 | Must | DF-003 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-004 | RF-001 | DL-003 | Display units do not mutate canonical values | Should | DF-004 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-005 | RF-002 | TD-018; TBR-016 | Record handle/collar/plate mass, count, compatibility, rating basis | Must | DF-005 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-006 | RF-002 | TD-018 | Conserve simultaneously allocated inventory | Must | DF-006, DF-063 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-007 | RF-002 | TD-013/018 | Smallest verified positive increment <=10% per loaded channel | Must | DF-007, DF-062, DF-064 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-008 | RF-002 | TD-018/019 | Gear change invalidates dependent targets/proposals | Must | DF-008 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-009 | RF-003 | TD-011/025/032 | Version seed and independent phase/template ceilings | Must | DF-009 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-010 | RF-003 | TD-016; TBR-014 | Estimate whole session incl required rest and both sides | Must | DF-010 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-011 | RF-003 | TD-017 | Missed and rescheduled sessions distinct | Must | DF-011 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-012 | RF-003 | TD-019 | Persistent substitution L2 and new baseline | Must | DF-012, DF-081 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-013 | RF-003 | TD-015/026/027 | Reassess after interruption, deterioration, end cycle | Must | DF-013 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-014 | RF-003 | F20; TD-014 | Optional custom editor and region priorities obey gates | Should | DF-014, DF-087 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-015 | RF-004 | TD-006/007; DL-005 | Separate mode-specific targets and actuals | Must | DF-015 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-016 | RF-004 | TD-007; DL-007 | Partial side and skipped states distinct | Must | DF-016 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-017 | RF-004 | DL-006/008; AF-006 | Atomic idempotent confirmation | Must | DF-017, DF-078 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-018 | RF-004 | TD-029; DL-005 | Correct actual revision without rewriting target | Must | DF-018 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-019 | RF-004 | TD-030; TIG | Record structurally valid factual out-of-policy actual flagged | Must | DF-019, DF-080 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-020 | RF-004 | F05; TD-016 | Support warmup, skip/reduce, pause/resume, partial finish and cooldown | Must | DF-020 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-021 | RF-004 | F23; TD-006 | Optional skip reason, tempo, ROM detail | Should | DF-021 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-022 | RF-004 | TD-005; KB-010 | Reviewed offline guide and muscle roles | Must | DF-022 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-023 | RF-005 | TD-020; TBR-018 | Push-up variant/grip/support own metrics | Must | DF-023 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-024 | RF-005 | TD-019/020 | Validate board/support capacity and stability | Must | DF-024 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-025 | RF-005 | TD-013/020 | Persistent push-up variation L2 | Must | DF-025 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-026 | RF-006 | TD-021 | Record sport role, duration/RPE, observed/estimated contacts separately | Must | DF-026 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-027 | RF-006 | TD-022; TBR-020 | Conservative match windows and schedule revision | Must | DF-027, DF-067, DF-068, DF-069 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-028 | RF-006 | TD-023 | Gate optional jumps on prerequisites/exposure/recovery | Must | DF-028, DF-071 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-029 | RF-006 | TD-023; TBR-021 | Separate rehearsal and contacts; cap initial-cycle extra contacts | Must | DF-029, DF-072, DF-073, DF-084 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-030 | RF-006 | TD-024 | Reviewed warmup and conditioning; not therapy | Must | DF-030, DF-086 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-031 | RF-006 | F19 | Optional manual jump measurement | Should | DF-031 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-032 | RF-007 | TD-002/003/008 | Deduplicate direct/indirect/stabilizer rollups | Must | DF-032 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-033 | RF-007 | TD-009/010 | Comparable kg-reps and stored local-day windows | Must | DF-033, DF-065 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-034 | RF-007 | TIG asymmetry; TD-007 | Comparable side difference only; zero denominator undefined | Must | DF-034, DF-066 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-035 | RF-007 | F18/F23 | Optional PR/measurements/advanced reports separate | Should | DF-035 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-036 | RF-015 | TD-030; AF-002 | Pure deterministic engine with explicit context/version | Must | DF-036 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-037 | RF-015 | TBR-001/002; TIG | Restrictive safety hierarchy before performance | Must | DF-037, DF-075 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-038 | RF-015 | TD-028; GOV-007–012 | Stable reason codes and policy/evidence refs | Must | DF-038 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-039 | RF-016 | DC-002; TD-012 | L1 bounded +1 rep only after D2 and sufficient RIR | Must | DF-039, DF-058, DF-070, DF-079, DF-082 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-040 | RF-016 | TD-013; AF-007 | L2 significant changes approved and revalidated | Must | DF-040, DF-059, DF-060, DF-061, DF-077 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-041 | RF-016 | TIG O1/O2/O3; SP-015 | Safe temporary reduction allowed; unsafe prescription blocked | Must | DF-041 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-042 | RF-016 | TD-014; TBR-011 | Batch validates aggregate dose incl previously applied deltas | Must | DF-042, DF-083 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-043 | RF-017 | TD-012; TBR-008/010 | D sufficiency uses recent relevant streak; no cherry-picking | Must | DF-043 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-044 | RF-017 | TD-001/012/013 | Compare relevant variant, load, sets and execution context | Must | DF-044 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-045 | RF-017 | TD-029; AF-007 | Bind proposal to policy/catalog/dependency revision | Must | DF-045 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-046 | RF-017 | TIG decision lifecycle | Approval separate from application; preserve events | Must | DF-046, DF-085 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-047 | RF-018 | TD-018/020 | Validate every channel and dynamic suitability | Must | DF-047 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-048 | RF-018 | TD-021/022/023 | Sport exposure/recovery independent of resistance | Must | DF-048 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-049 | RF-018 | TD-025/026 | Phase/cycle promotion L2 | Must | DF-049 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-050 | RF-019 | TD-014; TBR-011 | Enforce +1 exercise, +2 weekly review, <=10 direct group initial ceiling | Must | DF-050 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-051 | RF-019 | TD-013/014 | No simultaneous same-exercise load and set increase | Must | DF-051 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-052 | RF-019 | TD-015; TBR-025 | Possible plateau review >=4 comparable nonprogress sessions | Should | DF-052, DF-074 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-053 | RF-019 | TD-015; TBR-026 | Recovery-aware deload proposal not treatment | Must | DF-053 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-054 | RF-019 | TD-028; TBR-029 | Only reviewed content eligible; retired history readable | Must | DF-054 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-055 | RF-020 | TD-030/031; AF-001/002 | No executable policy import or self-rewrite; local only | Must | DF-055 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-056 | RF-020 | TD-029; DL-014/016 | Correction/deletion invalidate affected decisions | Must | DF-056 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-057 | RF-020 | TD-029; AF-005 | Prefill draft only | Must | DF-057 | [req](DOMAIN_REQUIREMENTS.md); [QA](../qa/DOMAIN_DETERMINISTIC_FIXTURES.md) |
| ARQ-058 | RF-011 | DL-001; AF-006 | One encrypted authoritative generation and writer | Must | DBT-001 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-059 | RF-011 | DL-003; ARQ-015 | Stable logical IDs, typed canonical units and state | Must | DBT-002 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-060 | RF-011 | DL-004; ARQ-033 | Separate observed instant, local day, revision and correction time | Must | DBT-003 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-061 | RF-011 | DL-005; ARQ-018 | Frozen target and revisioned effective actual | Must | DBT-004, DBT-043 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-062 | RF-011 | DL-006; AF-006; ARQ-017 | Atomic confirm actual, timer, revision and receipt | Must | DBT-005, DBT-037, DBT-038 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-063 | RF-011 | DL-007; ARQ-016 | Partial/draft/skip independent states | Must | DBT-006 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-064 | RF-011 | DL-008 | Storage error typed, no false acknowledgement | Must | DBT-007 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-065 | RF-011 | DL-009; AF-016 | Enforce FK, uniqueness, typed and semantic invariants | Must | DBT-008, DBT-039, DBT-040, DBT-041, DBT-042 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-066 | RF-011 | DL-010 | Independent schema/payload/catalog/policy versions | Must | DBT-009 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-067 | RF-011 | DL-011/012 | Protected rollback and safe recovery | Must | DBT-010, DBT-044, DBT-045 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-068 | RF-011 | DL-013/014 | Dependency-aware selective deletion | Must | DBT-011, DBT-046, DBT-047 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-069 | RF-011 | DL-015/016 | Reset and deleted safety evidence | Must | DBT-012, DBT-048 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-070 | RF-011 | DL-017 | Retention and bounded temporary/diagnostic stores | Must | DBT-013 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-071 | RF-011 | DL-032; AF-012 | Exclusive maintenance lease and stale revision gate | Must | DBT-014, DBT-049 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-072 | RF-011 | AF-007; ARQ-040/046 | Decision event/effect and target atomic | Must | DBT-015, DBT-050, DBT-051 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-073 | RF-011 | ARQ-042/050; DD-04 | Persistent review identity and positive dose ledger | Must | DBT-016, DBT-052 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-074 | RF-011 | ARQ-039; DD-02 | Evidence consumption bound to actual revision/target | Must | DBT-017, DBT-053 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-075 | RF-008 | DL-031; F07 | Persist timer semantics atomically | Must | DBT-018, DBT-054, DBT-055 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-076 | RF-008 | DL-026; F14 | Verified backup receipt and in-app reminder state | Must | DBT-019, DBT-056 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-077 | RF-012 | DL-018/019; AF-011 | Logical consistent snapshot, independent of DB format | Must | DBT-020, DBT-057 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-078 | RF-012 | DL-020/021; SP-014 | Validate staging, nonmutating private preview after auth | Must | DBT-021, DBT-058 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-079 | RF-012 | DL-022/023/034 | Complete generation replacement preserves logical IDs | Must | DBT-022, DBT-059, DBT-060 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-080 | RF-012 | DL-024; ARQ-045 | Restore invalidates stale future decisions | Must | DBT-023, DBT-061 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-081 | RF-012 | DL-027 | Independent copy not same-device rollback | Must | DBT-024 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-082 | RF-013 | SP-001/006/008; AF-009 | Verify native provider and encrypted ancillary storage | Must | DBT-025, DBT-062 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-083 | RF-013 | SP-002/025; DL-025 | Protected staging and OS exclusion boundary | Must | DBT-026, DBT-063 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-084 | RF-013 | SP-027; DL-014 | Deletion epoch prevents automatic resurrection | Must | DBT-027, DBT-064, DBT-065 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-085 | RF-014 | DL-029; PS-017; AF-013 | Measure representative 100k set workload | Must | DBT-028, DBT-066 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-086 | RF-014 | NFR-001–018; AF-014 | Revision-tagged projections, bounded read snapshots | Must | DBT-029, DBT-067 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-087 | RF-014 | SP-030; R08 | Verify SQLite provider patch provenance | Must | DBT-030, DBT-068 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-088 | RF-014 | DL-033; PS-018 | Accessible persistence/recovery status | Must | DBT-031 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-089 | RF-012 | DL-028; F22 | Optional safe CSV from current logical view | Should | DBT-032 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-090 | RF-013 | SP-036; DL-030 | No personal values in metadata/logs/receipt exports | Must | DBT-033 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-091 | RF-011 | ARQ-056; AF-014 | Delete/correct invalidates derived cache and future approvals | Must | DBT-034, DBT-069 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-092 | RF-011 | AF-006; DL-006 | Generation-scoped operation identity and intent binding | Must | DBT-035, DBT-070, DBT-071 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-093 | RF-011 | DL-004; TD-010 | Calendar week and rolling window distinct | Must | DBT-036, DBT-072 | [req](PERSISTENCE_REQUIREMENTS.md); [QA](../qa/DATABASE_ACCEPTANCE.md) |
| ARQ-094 | RF-013 | SP-001/006; AF-009 | Prove encrypted provider and ancillary files | Must | SAT-001, SAT-029 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-095 | RF-013 | SP-004/005 | Independent random DEK per generation, distinct key purposes | Must | SAT-002 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-096 | RF-013 | SP-007/008 | Bind wrapped key and metadata to generation | Must | SAT-003, SAT-030 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-097 | RF-013 | SP-011/012 | Optional lock capability independent of mandatory encryption | Must | SAT-004 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-098 | RF-013 | SP-013/020 | Conceal and revoke lifecycle capability | Must | SAT-005 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-099 | RF-013 | SP-014 | Fresh native cryptographic step-up and scoped one-use capability | Must | SAT-006, SAT-031, SAT-032, SAT-033 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-100 | RF-013 | SP-016 | Credential/enrollment changes preserve data | Must | SAT-007, SAT-034 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-101 | RF-013 | SP-014/016 | No-credential path requires enrollment for sensitive operations | Must | SAT-008, SAT-035 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-102 | RF-013 | SP-007; DL-011 | Recoverable rewrap and DEK rotation | Must | SAT-009, SAT-036 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-103 | RF-013 | SP-002/019 | Verify OS exclusions and private staging | Must | SAT-010, SAT-037 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-104 | RF-010 | SP-022/023; OFF | No runtime networking or hidden provider access | Must | SAT-011 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-105 | RF-012 | SP-009/010; DL-018 | Exact allowlisted envelope and KDF/AEAD | Must | SAT-012, SAT-038, SAT-039, SAT-040 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-106 | RF-012 | SP-010 | Fresh salt/nonce and exact passphrase bytes | Must | SAT-013, SAT-041 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-107 | RF-012 | SP-024/028 | Bound untrusted file, authenticate before parser | Must | SAT-014, SAT-042, SAT-043 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-108 | RF-012 | SP-025; DL-020 | Strict payload allowlist and semantic checks | Must | SAT-015, SAT-044, SAT-045 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-109 | RF-012 | SP-019/027 | Immutable staged file and revision-bound preview | Must | SAT-016, SAT-046 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-110 | RF-012 | DL-026; SP-019 | Destination verification scope accurate | Must | SAT-017, SAT-047 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-111 | RF-012 | DL-023/024/034 | Portable replacement preserves history, invalidates approvals | Must | SAT-018, SAT-048 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-112 | RF-011 | DL-022/032; SP-027 | Recoverable exclusive generation switch | Must | SAT-019, SAT-049, SAT-050 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-113 | RF-011 | DL-014/015; SP-036 | Independent deletion/reset barrier | Must | SAT-020, SAT-051, SAT-052, SAT-053 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-114 | RF-011 | DL-016; ARQ-069/073/074 | Deleted safety or dose evidence held unknown | Must | SAT-021, SAT-054 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-115 | RF-013 | SP-017/018 | Narrow native entrypoints and document grants | Must | SAT-022, SAT-055 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-116 | RF-013 | SP-003/035 | No private data in logs/control records | Must | SAT-023, SAT-056 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-117 | RF-014 | SP-028; DL-029 | Measured resource cap on both devices | Must | SAT-024, SAT-057 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-118 | RF-013 | SP-033/034 | Explicit residual risk and independent safety gate | Must | SAT-025, SAT-058 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-119 | RF-012 | DL-028 | Optional CSV plaintext warning and safe encoding | Should | SAT-026 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-120 | RF-014 | SP-030; R08 | Review native source provenance, patch and licenses | Must | SAT-027 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-121 | RF-013 | SP-037/046 | Accessible security/recovery confirmation | Must | SAT-028 | [req](NATIVE_SECURITY_REQUIREMENTS.md); [QA](../qa/NATIVE_SECURITY_ACCEPTANCE.md) |
| ARQ-122 | RF-009 | UX; F12 | Root state guards before any private construction | Must | AST-001, AST-047, AST-048 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-123 | RF-009 | UX; AT-011 | Routine eligible workout start <=3 interactions | Must | AST-002, AST-049 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-124 | RF-009 | UX; F12 | Accessible Indonesian inputs, status and errors | Must | AST-003, AST-050 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-125 | RF-009 | UX; F12 | Five branch navigation with one session owner | Must | AST-004, AST-051 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-126 | RF-009 | SP-013/020; AF-005 | Clear private route stacks and view state on lock or generation change | Must | AST-005, AST-052 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-127 | RF-013 | SP-014; ARQ-099 | Guard sensitive preview and writes at service not route | Must | AST-006, AST-053 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-128 | RF-001 | F01; DC-002 | Resumable protected onboarding with optional unknowns | Must | AST-007, AST-054 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-129 | RF-002 | F02; TD-018 | Equipment edit and solver use versioned snapshots | Must | AST-008, AST-055 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-130 | RF-003 | F04; TD-025–027 | Plan/calendar/cycle state separates candidate and effective | Must | AST-009, AST-056 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-131 | RF-004 | F05; DL-007 | Mode-specific draft input and prefill never actual | Must | AST-010, AST-057 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-132 | RF-004 | DL-006; ARQ-062 | Stable intent and draft ordering across confirmation | Must | AST-011, AST-058, AST-059 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-133 | RF-004 | DL-006; AF-006 | Distinct queued/committed/uncertain outcomes | Must | AST-012, AST-060, AST-061 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-134 | RF-004 | TD-030; DC-002 | Immediate stop/reduce and explicit partial/skip completion | Must | AST-013, AST-062, AST-063 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-135 | RF-005 | F06; KB | Offline guide and push-up variant context separate | Must | AST-014, AST-064 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-136 | RF-006 | F09; TD-021–024 | Sport/recovery typed observation and schedule invalidation | Must | AST-015, AST-065 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-137 | RF-007 | F11; DL-009 | Read-only progress tagged current revision and units | Must | AST-016, AST-066 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-138 | RF-007 | F18/F19 | Optional measurement/jump capability gated | Should | AST-017 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-139 | RF-008 | F07; DL-031 | Timer VM derives display from durable semantics | Must | AST-018, AST-067 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-140 | RF-008 | F14/F21; DL-026 | Reminder permissions optional, verified backup status authoritative | Must | AST-019, AST-068 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-141 | RF-009 | UX; F12 | Dirty back and explicit session lifecycle | Must | AST-020, AST-069 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-142 | RF-010 | OFF; SP-022 | Local-only views/services/help from first launch | Must | AST-021, AST-070 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-143 | RF-011 | AF-006; ARQ-092 | Serialize writes, admission checks, bounded queues | Must | AST-022, AST-071 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-144 | RF-011 | DL-007; AF-005 | Durable draft acknowledgement distinct from unsaved input | Must | AST-023, AST-072 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-145 | RF-011 | DL-022/032 | Maintenance UI independent of route and irreversible barrier | Must | AST-024, AST-073 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-146 | RF-012 | SP-019/027; DL-026 | Native picker and immutable snapshot export state | Must | AST-025, AST-074, AST-075 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-147 | RF-012 | SP-014/025; DL-022 | Restore preview and fresh activation step-up | Must | AST-026, AST-076, AST-077 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-148 | RF-013 | SP-013/020 | Lifecycle conceal/revoke with fresh foreground recheck | Must | AST-027, AST-078 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-149 | RF-013 | SP-008/016 | Native credential/key failure recovery states | Must | AST-028, AST-079 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-150 | RF-013 | SP-036; DL-014 | Deletion preview, auth, cleanup and root reload | Must | AST-029, AST-080 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-151 | RF-014 | AF-013/014; PS-017 | Bounded workers and stale response suppression | Must | AST-030, AST-081, AST-082 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-152 | RF-014 | UX; NFR | Selective subscriptions and no polling | Must | AST-031, AST-083 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-153 | RF-015 | AF-002; TD-030 | Pure policy evaluation separate from UI commands | Must | AST-032, AST-084 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-154 | RF-016 | DC-002; TD-012–014 | L1/L2 authority and L3 immediate safety distinct | Must | AST-033, AST-085, AST-086 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-155 | RF-017 | GOV-007–012 | Reason codes and exact proposal context displayed | Must | AST-034, AST-087 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-156 | RF-018 | TD-018/021 | Revalidate safety/gear/sport on start/resume | Must | AST-035, AST-088 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-157 | RF-019 | TD-014/027 | Review budget and phase change handled only by domain | Must | AST-036, AST-089 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-158 | RF-020 | DL-005; SP-029 | Factual correction and no executable policy import | Must | AST-037, AST-090 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-159 | RF-009 | UX; F12 | Validated local route intents and safe default | Must | AST-038, AST-091 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-160 | RF-013 | SP-003/035 | No secret/private data in restoration and diagnostics | Must | AST-039, AST-092 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-161 | RF-014 | AF-003; PS-027 | View model/use case ownership and typed errors | Must | AST-040, AST-093 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-162 | RF-012 | DL-028; F22 | Optional CSV scope and plaintext warning | Should | AST-041, AST-094 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-163 | RF-001 | F01/F12; DL | Display preference allowlist independent of policy | Must | AST-042, AST-095 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-164 | RF-013 | SP-014; AF-010 | Native prompt/picker lifecycle request binding | Must | AST-043, AST-096 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-165 | RF-011 | DL-016; TD-030 | Unsaved safety observation prevents new escalation | Must | AST-044, AST-097 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-166 | RF-012 | DL-024; AF-012 | Restore invalidates commands, pending proposals and timers | Must | AST-045, AST-098 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-167 | RF-009 | UX; F15 | Offline public help/recovery guidance without private data | Must | AST-046, AST-099 | [req](APPLICATION_REQUIREMENTS.md); [QA](../qa/APPLICATION_STATE_ACCEPTANCE.md) |
| ARQ-168 | RF-005 | KB-002/008; ARQ-135 | Map every candidate to stable family/variant/revision and distinct execution profile | Must | CAT-001, CAT-043, CAT-044 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-169 | RF-005 | KB-003/005; TD-008 | Versioned taxonomy, role and mode contracts | Must | CAT-002, CAT-045 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-170 | RF-005 | KB-004/007/018 | Reviewed guarded edges and eligible equipment/purpose | Must | CAT-003, CAT-046, CAT-047 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-171 | RF-003 | KB-019; A09 | Exact reviewed seed and regression mapping before activation | Must | CAT-004, CAT-048 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-172 | RF-010 | KB-010/015/020 | Trusted bundled release manifest and versioned history | Must | CAT-005, CAT-049 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-173 | RF-010 | KB-012/014/016 | Strict offline manifest path/hash/format/rights checks | Must | CAT-006, CAT-050, CAT-051, CAT-052 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-174 | RF-010 | KB-001/010/011 | Independent record and professional review gates | Must | CAT-007, CAT-053, CAT-054 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-175 | RF-010 | KB-013/017; DC-004 | Original static guide, alt text, quality and media budget | Must | CAT-008, CAT-055, CAT-056 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-176 | RF-009 | KB-021; F03 | Local alias/filter search with ambiguity explicit | Must | CAT-009, CAT-057 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-177 | RF-004 | TD-008/009; DL-005 | Analytics use effective actual and distinct purposes | Must | CAT-010, CAT-058, CAT-059, CAT-060 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-178 | RF-007 | TD-008; ARQ-063 | Paired and side exposures separately | Must | CAT-011, CAT-061, CAT-062 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-179 | RF-007 | TD-008/009 | Mode-specific integer external volume | Must | CAT-012, CAT-063, CAT-064, CAT-065, CAT-066, CAT-067 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-180 | RF-007 | TD-009; RF-005 | Bodyweight/timed/carry metrics separate | Must | CAT-013, CAT-068, CAT-069 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-181 | RF-007 | GOV-007–012; ARQ-151 | Comparable series respects exact context | Must | CAT-014, CAT-070, CAT-071, CAT-072 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-182 | RF-007 | TD-009; F11 | Relative change and side comparison undefined when invalid | Must | CAT-015, CAT-073, CAT-074, CAT-075 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-183 | RF-007 | TD-008/010 | Known RIR distribution and missing count | Must | CAT-016, CAT-076, CAT-077 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-184 | RF-007 | F11; TD-019 | Required schedule adherence by effective slot lineage | Must | CAT-017, CAT-078, CAT-079 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-185 | RF-007 | KB-003; TD-010 | Unique direct set parent coverage | Must | CAT-018, CAT-080 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-186 | RF-007 | KB-003; TD-010 | Secondary/stabilizer separate, unknown coverage visible | Must | CAT-019, CAT-081, CAT-082 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-187 | RF-007 | TD-010; DL-004 | Calendar week vs rolling seven original dates | Must | CAT-020, CAT-083, CAT-084 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-188 | RF-007 | F18 | Optional observed PR and measurements | Should | CAT-021, CAT-085 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-189 | RF-006 | F09; TD-021 | Actual sport duration and participation separate from schedule | Must | CAT-022, CAT-086 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-190 | RF-006 | F09; TD-021 | Exact sport AU with coverage | Must | CAT-023, CAT-087, CAT-088, CAT-089, CAT-090, CAT-091 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-191 | RF-006 | TD-023/024 | Observed/estimated/unknown contacts separate | Must | CAT-024, CAT-092, CAT-093, CAT-094 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-192 | RF-006 | TD-021–024; F10 | Match and fatigue display from domain, no injury score | Must | CAT-025, CAT-095, CAT-096 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-193 | RF-006 | F19 | Optional manual jump series same method/type/context | Should | CAT-026, CAT-097 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-194 | RF-011 | AF-014; ARQ-086 | Consistent revision-tagged query and keyset cursor | Must | CAT-027, CAT-098 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-195 | RF-011 | DL-009; ARQ-091 | Invalidate old/new buckets on correction/deletion | Must | CAT-028, CAT-099, CAT-100 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-196 | RF-011 | AF-014 | Projection disposable, no authority/portable cache | Must | CAT-029, CAT-101 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-197 | RF-014 | NFR; PS-017 | Query plan and index refinement measured | Must | CAT-030, CAT-102 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-198 | RF-014 | NFR; PS-017 | Cold startup and simple interaction budget | Must | CAT-031, CAT-103 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-199 | RF-014 | NFR; AF-006 | Durable save and engine latency budget | Must | CAT-032, CAT-104 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-200 | RF-014 | NFR; ARQ-085 | Representative 100k stress dataset and analytics latency | Must | CAT-033, CAT-105 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-201 | RF-014 | NFR; KB-017 | Frame, decode and bounded memory | Must | CAT-034, CAT-106 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-202 | RF-014 | NFR; KB-017 | Actual signed download and media size budget | Must | CAT-035, CAT-107 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-203 | RF-012 | DL-029; ARQ-117 | Backup/restore timing and resource envelope | Must | CAT-036, CAT-108 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-204 | RF-014 | NFR; DL-006 | Crash durability and engine coverage plan | Must | CAT-037, CAT-109 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-205 | RF-013 | SP-022/035; OFF | No private data in content/metrics diagnostics or network | Must | CAT-038, CAT-110 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-206 | RF-007 | F23 | Optional advanced reports only compatible metrics | Should | CAT-039, CAT-111 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-207 | RF-019 | TD-014/027; ARQ-073 | Descriptive analytics not workload authority | Must | CAT-040, CAT-112 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-208 | RF-010 | KB-020; SP-029 | Versioned content release through signed update only | Must | CAT-041, CAT-113 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-209 | RF-014 | AF-013; ARQ-151 | Bound workers, cache and snapshot lifetimes | Must | CAT-042, CAT-114 | [req](CONTENT_ANALYTICS_REQUIREMENTS.md); [QA](../qa/CONTENT_ANALYTICS_ACCEPTANCE.md) |
| ARQ-210 | RF-014 | PS-027; NFR | Master verification registry and execution records | Must | RAT-001, RAT-041 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-211 | RF-015 | AF-002; TIG | Pure deterministic and decision table tests | Must | RAT-002, RAT-042 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-212 | RF-016 | GOV; TD | All safety/authority branches and mutation sensitivity | Must | RAT-003, RAT-043, RAT-044 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-213 | RF-018 | TD-018; ARQ-002 | Independent bounded equipment property oracle | Must | RAT-004, RAT-045 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-214 | RF-019 | TD-014; DD | Dose and evidence metamorphic tests | Must | RAT-005, RAT-046 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-215 | RF-007 | CAT; MET | Independent integer/rational metric oracle | Must | RAT-006, RAT-047, RAT-048 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-216 | RF-009 | UX; F12 | Widget and accessible journey verification | Must | RAT-007, RAT-049 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-217 | RF-009 | AST; PS-018 | End-to-end core flows and native UI evidence | Must | RAT-008, RAT-050 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-218 | RF-011 | DL-006; ARQ-062 | Atomic commit fault injection and reconciliation | Must | RAT-009, RAT-051, RAT-052 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-219 | RF-011 | DL-011/012; DBT | Every shipped schema forward migration verified | Must | RAT-010, RAT-053, RAT-054 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-220 | RF-011 | DL-014/015; ARQ-084 | Deletion/reset barrier fault coverage | Must | RAT-011, RAT-055, RAT-056 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-221 | RF-012 | DL-018–027; CV | Independent backup suite vectors and interoperability | Must | RAT-012, RAT-057, RAT-058 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-222 | RF-012 | SP-024/025/028 | Bounded parser fuzz and authenticated hostile payload checks | Must | RAT-013, RAT-059, RAT-060 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-223 | RF-013 | SP; MASVS | 24 control applicability and current test mapping | Must | RAT-014, RAT-061, RAT-062 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-224 | RF-013 | SP-001–008 | Actual provider/key/ancillary file security evidence | Must | RAT-015, RAT-063, RAT-064 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-225 | RF-013 | SP-011–016 | Native auth and step-up on physical devices | Must | RAT-016, RAT-065, RAT-066 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-226 | RF-013 | SP-002/020/035 | Privacy/OS backup and UI leakage verification | Must | RAT-017, RAT-067, RAT-068 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-227 | RF-010 | OFF; SP-022/023 | Zero runtime network and offline parity verification | Must | RAT-018, RAT-069, RAT-070 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-228 | RF-014 | PS-005; R10 | Actual Android/iOS physical device matrix | Must | RAT-019, RAT-071, RAT-072 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-229 | RF-014 | PS-017; PB01–15 | Benchmark protocol and measured gate | Must | RAT-020, RAT-073, RAT-074 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-230 | RF-014 | NFR; F08 | Engine coverage and all safety boundaries | Must | RAT-021, RAT-075 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-231 | RF-013 | SP-039–041; PS-022 | Dependency admission and transitive artifact inventory | Must | RAT-022, RAT-076, RAT-077 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-232 | RF-013 | SP-030/039; PS-022 | SBOM and advisory evidence per delivered platform | Must | RAT-023, RAT-078 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-233 | RF-013 | SP-040–044 | Untrusted PR isolation and least privilege | Must | RAT-024, RAT-079, RAT-080 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-234 | RF-013 | SP-039–044 | Pinned CI inputs and controlled clean build | Must | RAT-025, RAT-081 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-235 | RF-014 | PS-022; SLSA | Rebuild objective and provenance verification | Must | RAT-026, RAT-082, RAT-083 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-236 | RF-013 | SP-043/044; PS-009 | Isolated owner-controlled release signing | Must | RAT-027, RAT-084 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-237 | RF-013 | PS-007/009; SP-032 | Android APK signer/package and install/update | Must | RAT-028, RAT-085, RAT-086 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-238 | RF-013 | PS-008/009; SP-032 | iOS identity/provisioning/expiry verification | Must | RAT-029, RAT-087, RAT-088 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-239 | RF-014 | PS-004/010 | Personal stable parity and separate public release approval | Must | RAT-030, RAT-089 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-240 | RF-014 | PS-011/012 | Independent versioning and exact release manifest | Must | RAT-031, RAT-090 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-241 | RF-011 | DL-011/012; PS-021 | Safe update and rollback compatibility | Must | RAT-032, RAT-091 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-242 | RF-010 | SP-048; PS-021 | Manual authentic updates and offline residual | Must | RAT-033, RAT-092 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-243 | RF-013 | SP-042–045; R14 | Repository governance and admin authorization | Must | RAT-034, RAT-093 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-244 | RF-014 | PS-013/014; KB | Professional content and rights release evidence | Must | RAT-035, RAT-094 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-245 | RF-014 | PS-015–028 | G01–10 release decision and nonwaivable risks | Must | RAT-036, RAT-095 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-246 | RF-014 | PS-023/026; R25 | Maintenance, incident and sunset support | Must | RAT-037, RAT-096 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-247 | RF-014 | R17; PS-027 | Regression/change impact and evidence invalidation | Must | RAT-038, RAT-097 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-248 | RF-013 | SP-033; PS-016 | Independent review and residual scope | Must | RAT-039, RAT-098 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-249 | RF-014 | DC-008; ARD-006 | Separate design, feasibility, implementation and release permission | Must | RAT-040, RAT-099 | [req](RELEASE_VERIFICATION_REQUIREMENTS.md); [QA](../qa/RELEASE_ARCHITECTURE_ACCEPTANCE.md) |
| ARQ-250 | RF-009 | UX; F12 | Keep language/theme/accessibility preferences usable without changing domain policy | Must | XAT-001 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-251 | RF-011 | DL-007; ARQ-132/144 | Local draft intent identity and sequence never enter portable payload; restore only validated review-only draft facts | Must | XAT-002, XAT-003 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-252 | RF-011 | TD-001/002; ARQ-168/169 | Persist reviewed execution profile and taxonomy identity without merging incomparable histories | Must | XAT-004 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-253 | RF-012 | DL-019/020; ARQ-108 | Freeze explicit portable field allowlist independently from physical columns; reject local security/command metadata | Must | XAT-005 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-254 | RF-014 | NFR; PB09; C02 | Stress fixture preserves single active/paused session and counts validated before benchmark | Must | XAT-006 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-255 | RF-016 | DC-002; TD-013/014 | Apply no simultaneous load and set escalation in same governed change; conservative batch hold until reviewed | Must | XAT-007 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-256 | RF-017 | GOV; DD-01/03 | Separate evidence count category from freshness/context eligibility; unresolved tolerance holds escalation | Must | XAT-008 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-257 | RF-013 | SP-036; FI12/13 | Ambiguous deletion barrier cannot select old generation; reset retirement order requires native proof | Must | XAT-009 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-258 | RF-007 | TD-010; MET13 | Unresolved current-day required slot displayed pending, not missed; report denominator definition and unknown | Must | XAT-010 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
| ARQ-259 | RF-014 | AF-020; R17; G01 | Require explicit owner-approved design exit and separate execution permission, no unresolved technical contract silently frozen | Must | XAT-011, XAT-012 | [req](FINAL_REFINEMENT_REQUIREMENTS.md); [QA](../qa/ARCHITECTURE_EXIT_ACCEPTANCE.md) |
## Group-level crosswalk
| Package | Legacy group | Retained scope | Feature | Derived IDs | Existing & reconciliation QA | Primary gates |
|---|---|---|---|---|---|---|
| RF-001 | FR-001–010 | Profile, goals, constraints, optional data, display preferences | F01,F12 | ARQ-001, ARQ-002, ARQ-003, ARQ-004, ARQ-128, ARQ-163 | TC-001,GT-003,ST-035,PT-018; AT-001,AT-002 | G02/G03 |
| RF-002 | FR-011–018 | Inventory, capacity, plate allocation, alternatives | F02 | ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-129 | TC-004,TC-010,DT-034,DT-035,KT-008; AT-003 | G03 |
| RF-003 | FR-019–030 | Plan, reschedule, substitute, cycle, time, deload; editor optional | F04,F20 | ARQ-009, ARQ-010, ARQ-011, ARQ-012, ARQ-013, ARQ-014, ARQ-130, ARQ-171 | TC-012,TC-021,DT-031,DT-033,DT-051,DT-052; AT-004 | G02/G03 |
| RF-004 | FR-031–050 | Workout, actuals, form, skip/partial, correction and guide | F05,F07,F23 | ARQ-015, ARQ-016, ARQ-017, ARQ-018, ARQ-019, ARQ-020, ARQ-021, ARQ-022, ARQ-131, ARQ-132, ARQ-133, ARQ-134, ARQ-177 | TC-002,TC-003,TC-006,DT-009,LT-005,LT-007; AT-005,AT-006 | G02/G04 |
| RF-005 | FR-051–059 | Push-up board variants, metrics, technique, regression | F06 | ARQ-023, ARQ-024, ARQ-025, ARQ-135, ARQ-168, ARQ-169, ARQ-170 | TC-013,GT-013,DT-039,DT-040; AT-007 | G03 |
| RF-006 | FR-060–071 | Volleyball, conditioning, match, gated jumps; optional jump measurement | F09,F10,F19 | ARQ-026, ARQ-027, ARQ-028, ARQ-029, ARQ-030, ARQ-031, ARQ-136, ARQ-189, ARQ-190, ARQ-191, ARQ-192, ARQ-193 | TC-011,DT-041,DT-043,DT-046,DT-049; AT-008 | G03 |
| RF-007 | FR-072–085 | History/metrics/coverage; optional PR, measures, advanced reports | F11,F18,F23 | ARQ-032, ARQ-033, ARQ-034, ARQ-035, ARQ-137, ARQ-138, ARQ-178, ARQ-179, ARQ-180, ARQ-181, ARQ-182, ARQ-183, ARQ-184, ARQ-185, ARQ-186, ARQ-187, ARQ-188, ARQ-206, ARQ-215, ARQ-258 | TC-022,DT-003,DT-012,DT-064,PT-032; AT-009 | G02/G06 |
| RF-008 | FR-086–095 | Timer, adjust, pause, notification permission, reminders | F07,F14,F21 | ARQ-075, ARQ-076, ARQ-139, ARQ-140 | TC-019,TC-020,LT-026,LT-031; AT-010 | G02/G04 |
| RF-009 | UX-001–014 | Start <=3 interactions, touch targets, drafts, Indonesian, accessibility, error states | F12 | ARQ-122, ARQ-123, ARQ-124, ARQ-125, ARQ-126, ARQ-141, ARQ-159, ARQ-167, ARQ-176, ARQ-216, ARQ-217, ARQ-250 | PT-018,PT-047,ST-046; AT-011,AT-012 | G06 |
| RF-010 | OFF-001–012 | Offline first launch, bundled features, no network dependencies/telemetry | F03,F17 | ARQ-104, ARQ-142, ARQ-172, ARQ-173, ARQ-174, ARQ-175, ARQ-208, ARQ-227, ARQ-242 | TC-001,TC-024,GT-020,ST-022,ST-023; AT-013 | G05 |
| RF-011 | DATA-001–015 | Stable IDs, actual/target, transaction, migration, null and timestamps | F13 | ARQ-058, ARQ-059, ARQ-060, ARQ-061, ARQ-062, ARQ-063, ARQ-064, ARQ-065, ARQ-066, ARQ-067, ARQ-068, ARQ-069, ARQ-070, ARQ-071, ARQ-072, ARQ-073, ARQ-074, ARQ-091, ARQ-092, ARQ-093, ARQ-112, ARQ-113, ARQ-114, ARQ-143, ARQ-144, ARQ-145, ARQ-165, ARQ-194, ARQ-195, ARQ-196, ARQ-218, ARQ-219, ARQ-220, ARQ-241, ARQ-251, ARQ-252 | TC-002,TC-003,LT-003,LT-004,LT-006,LT-010; AT-014 | G04 |
| RF-012 | BK-001–014 | Encrypted backup, validation, verification, replace/restore, optional CSV | F14,F22 | ARQ-077, ARQ-078, ARQ-079, ARQ-080, ARQ-081, ARQ-089, ARQ-105, ARQ-106, ARQ-107, ARQ-108, ARQ-109, ARQ-110, ARQ-111, ARQ-119, ARQ-146, ARQ-147, ARQ-162, ARQ-166, ARQ-203, ARQ-221, ARQ-222, ARQ-253 | TC-014,TC-015,TC-016,TC-017,LT-018,LT-022; AT-015 | G04/G05 |
| RF-013 | SEC-001–018 | Privacy, key protection, app lock, signing, permissions and secure import | F16,F17 | ARQ-082, ARQ-083, ARQ-084, ARQ-090, ARQ-094, ARQ-095, ARQ-096, ARQ-097, ARQ-098, ARQ-099, ARQ-100, ARQ-101, ARQ-102, ARQ-103, ARQ-115, ARQ-116, ARQ-118, ARQ-121, ARQ-127, ARQ-148, ARQ-149, ARQ-150, ARQ-160, ARQ-164, ARQ-205, ARQ-223, ARQ-224, ARQ-225, ARQ-226, ARQ-231, ARQ-232, ARQ-233, ARQ-234, ARQ-236, ARQ-237, ARQ-238, ARQ-243, ARQ-248, ARQ-257 | ST-001,ST-002,ST-011,ST-014,ST-017,ST-024,ST-032; AT-016 | G05/G07 |
| RF-014 | NFR-001–018 | Performance, capacity, durability, offline, parity, accessibility and maintainability | F12,F13,F14,F17 | ARQ-085, ARQ-086, ARQ-087, ARQ-088, ARQ-117, ARQ-120, ARQ-151, ARQ-152, ARQ-161, ARQ-197, ARQ-198, ARQ-199, ARQ-200, ARQ-201, ARQ-202, ARQ-204, ARQ-209, ARQ-210, ARQ-228, ARQ-229, ARQ-230, ARQ-235, ARQ-239, ARQ-240, ARQ-244, ARQ-245, ARQ-246, ARQ-247, ARQ-249, ARQ-254, ARQ-259 | TC-023,PT-017,PT-018,PT-046; AT-017,AT-018 | G01/G06/G07/G08/G09/G10 |
| RF-015 | TIG-001–012 | Human authority, deterministic explainable local safety-first adaptation | F08 | ARQ-036, ARQ-037, ARQ-038, ARQ-153, ARQ-211 | GT-011,GT-018,GT-020,GT-026,GT-027; AT-019 | G03 |
| RF-016 | GOV-001–006 | Authority, approval, batch, override and safety | F08 | ARQ-039, ARQ-040, ARQ-041, ARQ-042, ARQ-154, ARQ-212, ARQ-255 | GT-009,GT-010,GT-011,GT-019,GT-027; AT-019 | G03 |
| RF-017 | GOV-007–012 | Explanation, versions, sufficiency, comparability and expiry | F08,F11 | ARQ-043, ARQ-044, ARQ-045, ARQ-046, ARQ-155, ARQ-256 | GT-003,GT-008,GT-014,GT-018,GT-025,GT-028; AT-020 | G03 |
| RF-018 | GOV-013–018 | Equipment, asymmetry, sport, recovery, board, cycle | F02,F04,F06,F09 | ARQ-047, ARQ-048, ARQ-049, ARQ-156, ARQ-213 | GT-004,GT-006,GT-007,GT-013,GT-016,GT-022; AT-008 | G03 |
| RF-019 | GOV-019–024 | Plateau, volume, phase, evidence and conflict restrictions | F04,F08,F10 | ARQ-050, ARQ-051, ARQ-052, ARQ-053, ARQ-054, ARQ-157, ARQ-207, ARQ-214 | DT-024,DT-025,DT-027,DT-051,DT-054,DT-057; AT-021 | G03 |
| RF-020 | GOV-025–028 | No self-rewrite, factual correction, offline | F08,F13,F17 | ARQ-055, ARQ-056, ARQ-057, ARQ-158 | GT-017,GT-020,GT-021,ST-029; AT-022 | G03/G04/G05 |
## Explicit requirement and rule coverage
The 164 product rows and 389 reverse QA rows in [Discovery master trace](../discovery/MASTER_TRACEABILITY_MATRIX.md), and 116 rule rows in [rule evidence crosswalk](../discovery/RULE_EVIDENCE_CROSSWALK.md), remain authoritative and unchanged. Index below uses explicit source citations including compact same-prefix suffix/ranges, not inferred semantic equivalence. Unlinked IDs retain Discovery cases; exact semantic/priority and implementation coverage requires TF19 review, R17 stays open. 
| Product ID | Priority | Feature | Existing planned scenarios | Derived citation hits | Rule refs |
|---|---|---|---|---|---|
| TD-001 | Must | F03 | DT-001, DT-002 | ARQ-044, ARQ-252 | TBR-003 |
| TD-002 | Must | F11 | DT-003 | ARQ-032, ARQ-252 | TBR-004 |
| TD-003 | Must | F11 | DT-004 | ARQ-032 | see rule crosswalk |
| TD-004 | Must | F03 | DT-005 | group/source review required | TBR-030 |
| TD-005 | Must | F03 | DT-006 | ARQ-022 | TBR-029 |
| TD-006 | Must | F05 | DT-007, DT-008 | ARQ-015, ARQ-021 | see rule crosswalk |
| TD-007 | Must | F05 | DT-009, DT-010 | ARQ-015, ARQ-016, ARQ-034 | TBR-006 |
| TD-008 | Must | F11 | DT-011, DT-012, DT-064, AT-024 | ARQ-032, ARQ-169, ARQ-177, ARQ-178, ARQ-179, ARQ-183 | TBR-005, TBR-030 |
| TD-009 | Must | F11 | DT-013, DT-014, DT-015 | ARQ-033, ARQ-177, ARQ-179, ARQ-180, ARQ-182 | TBR-007 |
| TD-010 | Must | F11 | DT-016 | ARQ-033, ARQ-093, ARQ-183, ARQ-185, ARQ-186, ARQ-187, ARQ-258 | see rule crosswalk |
| TD-011 | Must | F04 | DT-017 | ARQ-009 | TBR-012, TBR-013 |
| TD-012 | Must | F08 | DT-018, DT-019, DT-020, DT-062, AT-019 | ARQ-039, ARQ-043, ARQ-044, ARQ-154 | TBR-001, TBR-002, TBR-008, TBR-012 |
| TD-013 | Must | F08 | DT-021, DT-023, DT-063 | ARQ-007, ARQ-025, ARQ-040, ARQ-044, ARQ-051, ARQ-154, ARQ-255 | TBR-001, TBR-009, TBR-010 |
| TD-014 | Must | F08 | DT-024, DT-025, DT-026, AT-021 | ARQ-014, ARQ-042, ARQ-050, ARQ-051, ARQ-154, ARQ-157, ARQ-207, ARQ-214, ARQ-255 | TBR-010, TBR-011 |
| TD-015 | Must (plateau Should) | F08 | DT-027, DT-028, DT-029 | ARQ-013, ARQ-052, ARQ-053 | TBR-025, TBR-026 |
| TD-016 | Must | F04 | DT-030, DT-031, DT-032, AT-024 | ARQ-010, ARQ-020 | TBR-013, TBR-014 |
| TD-017 | Must | F04 | DT-033 | ARQ-011 | TBR-015 |
| TD-018 | Must | F02 | DT-022, DT-034, DT-035 | ARQ-005, ARQ-006, ARQ-007, ARQ-008, ARQ-047, ARQ-129, ARQ-156, ARQ-213 | TBR-002, TBR-009, TBR-016 |
| TD-019 | Must | F04 | DT-036, DT-037, DT-038 | ARQ-008, ARQ-012, ARQ-024, ARQ-184 | TBR-001, TBR-003, TBR-017 |
| TD-020 | Must | F06 | DT-039, DT-040 | ARQ-023, ARQ-024, ARQ-025, ARQ-047 | TBR-003, TBR-018 |
| TD-021 | Must | F09 | DT-041, DT-042 | ARQ-026, ARQ-048, ARQ-136, ARQ-156, ARQ-189, ARQ-190, ARQ-192 | TBR-019, TBR-028 |
| TD-022 | Must | F09 | DT-043, DT-044, DT-045 | ARQ-027, ARQ-048, ARQ-136, ARQ-192 | TBR-020 |
| TD-023 | Must | F10 | DT-046, DT-047, DT-048, DT-049 | ARQ-028, ARQ-029, ARQ-048, ARQ-136, ARQ-191, ARQ-192 | TBR-019, TBR-021, TBR-022 |
| TD-024 | Must | F09 | DT-050 | ARQ-030, ARQ-136, ARQ-191, ARQ-192 | TBR-022 |
| TD-025 | Must | F04 | DT-051 | ARQ-009, ARQ-049, ARQ-130 | TBR-023 |
| TD-026 | Must | F04 | DT-052 | ARQ-013, ARQ-049, ARQ-130 | TBR-024 |
| TD-027 | Must | F04 | DT-053 | ARQ-013, ARQ-130, ARQ-157, ARQ-207 | TBR-015 |
| TD-028 | Must | F03 | DT-054, DT-055, AT-027 | ARQ-038, ARQ-054 | TBR-029 |
| TD-029 | Must | F13 | DT-056 | ARQ-018, ARQ-045, ARQ-056, ARQ-057 | TBR-027 |
| TD-030 | Must | F08 | DT-057, DT-061 | ARQ-001, ARQ-002, ARQ-019, ARQ-036, ARQ-055, ARQ-134, ARQ-153, ARQ-165 | TBR-001, TBR-022 |
| TD-031 | Must | F17 | DT-058 | ARQ-055 | see rule crosswalk |
| TD-032 | Must | F04 | DT-059, DT-060, AT-023 | ARQ-009 | see rule crosswalk |
| KB-001 | Must | F03 | KT-001, KT-002 | ARQ-174 | see rule crosswalk |
| KB-002 | Must | F03 | KT-003 | ARQ-168 | KBR-011 |
| KB-003 | Must | F03 | KT-005, KT-006 | ARQ-169, ARQ-185, ARQ-186 | KBR-006, KBR-007 |
| KB-004 | Must | F03 | KT-007, KT-008, KT-009, KT-040 | ARQ-170 | KBR-008 |
| KB-005 | Must | F05 | KT-010, KT-011 | ARQ-169 | see rule crosswalk |
| KB-006 | Must | F03 | KT-012 | group/source review required | see rule crosswalk |
| KB-007 | Must | F03 | KT-014, KT-015, KT-016 | ARQ-170 | KBR-003, KBR-004 |
| KB-008 | Must | F08 | KT-004, KT-017 | ARQ-168 | KBR-005 |
| KB-009 | Must | F03 | KT-018 | group/source review required | see rule crosswalk |
| KB-010 | Must | F03 | KT-019, KT-020 | ARQ-022, ARQ-172, ARQ-174 | KBR-001, KBR-014, KBR-015 |
| KB-011 | Must | F03 | KT-021, AT-027 | ARQ-174 | KBR-006 |
| KB-012 | Must | F03 | KT-022, KT-024, KT-025, KT-033 | ARQ-173 | KBR-009 |
| KB-013 | Must | F03 | KT-026, KT-027, KT-028 | ARQ-175 | KBR-010, KBR-014 |
| KB-014 | Must | F03 | KT-029, KT-030, KT-032 | ARQ-173 | KBR-012 |
| KB-015 | Must | F17 | KT-031 | ARQ-172 | KBR-010, KBR-012, KBR-015 |
| KB-016 | Must | F15 | KT-023 | ARQ-173 | KBR-009 |
| KB-017 | Must | F03 | KT-034 | ARQ-175, ARQ-201, ARQ-202 | see rule crosswalk |
| KB-018 | Must | F08 | KT-013, KT-039 | ARQ-170 | KBR-002, KBR-016 |
| KB-019 | Must | F04 | KT-035, AT-023 | ARQ-171 | see rule crosswalk |
| KB-020 | Must | F13 | KT-036 | ARQ-172, ARQ-208 | KBR-011, KBR-013 |
| KB-021 | Must | F03 | KT-037 | ARQ-176 | see rule crosswalk |
| KB-022 | Must | F15 | KT-038 | group/source review required | see rule crosswalk |
| DL-001 | Must | F13 | LT-001 | ARQ-058 | DBR-001 |
| DL-002 | Must | F17 | LT-002 | group/source review required | DBR-029 |
| DL-003 | Must | F13 | LT-003 | ARQ-004, ARQ-059 | DBR-006 |
| DL-004 | Must | F13 | LT-004 | ARQ-060, ARQ-093, ARQ-187 | DBR-007 |
| DL-005 | Must | F13 | LT-005 | ARQ-015, ARQ-018, ARQ-061, ARQ-158, ARQ-177 | DBR-005 |
| DL-006 | Must | F13 | LT-006, LT-035, LT-036 | ARQ-017, ARQ-062, ARQ-092, ARQ-132, ARQ-133, ARQ-204, ARQ-218 | DBR-002, DBR-003 |
| DL-007 | Must | F05 | LT-007, LT-037 | ARQ-016, ARQ-063, ARQ-131, ARQ-144, ARQ-251 | DBR-004 |
| DL-008 | Must | F13 | LT-008, LT-038 | ARQ-017, ARQ-064 | see rule crosswalk |
| DL-009 | Must | F13 | LT-009, LT-039 | ARQ-065, ARQ-137, ARQ-195 | see rule crosswalk |
| DL-010 | Must | F13 | LT-010, LT-040 | ARQ-066 | DBR-010, DBR-011 |
| DL-011 | Must | F14 | LT-011, LT-041, LT-062 | ARQ-067, ARQ-102, ARQ-219, ARQ-241 | DBR-010, DBR-012 |
| DL-012 | Must | F13 | LT-012, LT-042 | ARQ-067, ARQ-219, ARQ-241 | DBR-009, DBR-011, DBR-012 |
| DL-013 | Must | F13 | LT-013 | ARQ-068 | DBR-013 |
| DL-014 | Must | F13 | LT-014, AT-025 | ARQ-056, ARQ-068, ARQ-084, ARQ-113, ARQ-150, ARQ-220 | DBR-013 |
| DL-015 | Must | F13 | LT-015, LT-063 | ARQ-069, ARQ-113, ARQ-220 | see rule crosswalk |
| DL-016 | Must | F08 | LT-016, AT-025 | ARQ-056, ARQ-069, ARQ-114, ARQ-165 | DBR-014 |
| DL-017 | Must | F13 | LT-017, LT-064 | ARQ-070 | see rule crosswalk |
| DL-018 | Must | F14 | LT-018 | ARQ-077, ARQ-105, ARQ-221 | see rule crosswalk |
| DL-019 | Must | F14 | LT-019, LT-043, LT-061 | ARQ-077, ARQ-221, ARQ-253 | DBR-016, DBR-017, DBR-026 |
| DL-020 | Must | F14 | LT-020, LT-044, LT-045, LT-046, LT-047, LT-048, LT-049 | ARQ-078, ARQ-108, ARQ-221, ARQ-253 | DBR-017, DBR-018, DBR-019 |
| DL-021 | Must | F14 | LT-021, LT-050 | ARQ-078, ARQ-221 | DBR-020, DBR-021 |
| DL-022 | Must | F14 | LT-022, LT-051, LT-052 | ARQ-079, ARQ-112, ARQ-145, ARQ-147, ARQ-221 | DBR-023 |
| DL-023 | Must | F14 | LT-023, LT-053, LT-054 | ARQ-079, ARQ-111, ARQ-221 | see rule crosswalk |
| DL-024 | Must | F08 | LT-024, LT-065 | ARQ-080, ARQ-111, ARQ-166, ARQ-221 | DBR-025 |
| DL-025 | Must | F16 | LT-025, LT-055 | ARQ-083, ARQ-221 | DBR-026, DBR-029 |
| DL-026 | Must | F14 | LT-026, LT-056, LT-057, AT-026 | ARQ-076, ARQ-110, ARQ-140, ARQ-146, ARQ-221 | DBR-027, DBR-028 |
| DL-027 | Must | F14 | LT-027, LT-058 | ARQ-081, ARQ-221 | DBR-015, DBR-029 |
| DL-028 | Should | F22 | LT-028, LT-059 | ARQ-089, ARQ-119, ARQ-162 | see rule crosswalk |
| DL-029 | Must | F14 | LT-029 | ARQ-085, ARQ-117, ARQ-203 | see rule crosswalk |
| DL-030 | Must | F15 | LT-030 | ARQ-090 | see rule crosswalk |
| DL-031 | Must | F07 | LT-031, LT-060 | ARQ-075, ARQ-139 | DBR-008 |
| DL-032 | Must | F14 | LT-032 | ARQ-071, ARQ-112, ARQ-145 | DBR-022 |
| DL-033 | Must | F14 | LT-033, LT-066 | ARQ-088 | see rule crosswalk |
| DL-034 | Must | F14 | LT-034 | ARQ-079, ARQ-111 | DBR-024, DBR-030 |
| SP-001 | Must | F13 | ST-001, ST-047 | ARQ-082, ARQ-094, ARQ-224 | SR-001 |
| SP-002 | Must | F16 | ST-002, ST-048 | ARQ-083, ARQ-103, ARQ-224, ARQ-226 | see rule crosswalk |
| SP-003 | Must | F15 | ST-003 | ARQ-116, ARQ-160, ARQ-224 | SR-016 |
| SP-004 | Must | F16 | ST-004, ST-049 | ARQ-095, ARQ-224 | SR-004 |
| SP-005 | Must | F16 | ST-005 | ARQ-095, ARQ-224 | SR-005 |
| SP-006 | Must | F13 | ST-006 | ARQ-082, ARQ-094, ARQ-224 | SR-001, SR-002 |
| SP-007 | Must | F16 | ST-007, ST-050 | ARQ-096, ARQ-102, ARQ-224 | see rule crosswalk |
| SP-008 | Must | F16 | ST-008, ST-051, AT-016 | ARQ-082, ARQ-096, ARQ-149, ARQ-224 | SR-003, SR-024 |
| SP-009 | Must | F14 | ST-009, ST-052 | ARQ-105 | SR-002 |
| SP-010 | Must | F14 | ST-010, ST-053 | ARQ-105, ARQ-106 | see rule crosswalk |
| SP-011 | Must | F16 | ST-011, ST-054 | ARQ-097, ARQ-225 | see rule crosswalk |
| SP-012 | Must | F16 | ST-012, ST-055 | ARQ-097, ARQ-225 | SR-007 |
| SP-013 | Must | F16 | ST-013, ST-056 | ARQ-098, ARQ-126, ARQ-148, ARQ-225 | see rule crosswalk |
| SP-014 | Must | F16 | ST-014, ST-057, ST-058, AT-015, AT-026 | ARQ-078, ARQ-099, ARQ-101, ARQ-127, ARQ-147, ARQ-164, ARQ-225 | SR-008 |
| SP-015 | Must | F08 | ST-015 | ARQ-041, ARQ-225 | SR-006, SR-009, SR-010 |
| SP-016 | Must | F16 | ST-016, ST-059 | ARQ-100, ARQ-101, ARQ-149, ARQ-225 | see rule crosswalk |
| SP-017 | Must | F17 | ST-017, ST-060 | ARQ-115 | see rule crosswalk |
| SP-018 | Must | F17 | ST-018 | ARQ-115 | see rule crosswalk |
| SP-019 | Must | F14 | ST-019 | ARQ-103, ARQ-109, ARQ-110, ARQ-146 | SR-015 |
| SP-020 | Must | F16 | ST-020, ST-061 | ARQ-098, ARQ-126, ARQ-148, ARQ-226 | see rule crosswalk |
| SP-021 | Must | F17 | ST-021 | group/source review required | SR-012 |
| SP-022 | Must | F17 | ST-022, ST-062 | ARQ-104, ARQ-142, ARQ-205, ARQ-227 | SR-014 |
| SP-023 | Must | F17 | ST-023 | ARQ-104, ARQ-227 | SR-014, SR-015 |
| SP-024 | Must | F14 | ST-024, ST-063 | ARQ-107, ARQ-222 | SR-011 |
| SP-025 | Must | F14 | ST-025, ST-064 | ARQ-083, ARQ-108, ARQ-147, ARQ-222 | SR-011, SR-012 |
| SP-026 | Must | F13 | ST-026 | group/source review required | see rule crosswalk |
| SP-027 | Must | F14 | ST-027, ST-065 | ARQ-084, ARQ-109, ARQ-112, ARQ-146 | see rule crosswalk |
| SP-028 | Must | F14 | ST-028, ST-066 | ARQ-107, ARQ-117, ARQ-222 | see rule crosswalk |
| SP-029 | Must | F08 | ST-029, ST-067, AT-022 | ARQ-158, ARQ-208 | SR-012, SR-013 |
| SP-030 | Must | F17 | ST-030 | ARQ-087, ARQ-120, ARQ-232 | SR-021 |
| SP-031 | Must | F17 | ST-031 | group/source review required | see rule crosswalk |
| SP-032 | Must | F17 | ST-032 | ARQ-237, ARQ-238 | SR-019 |
| SP-033 | Must | F17 | ST-033 | ARQ-118, ARQ-248 | SR-023 |
| SP-034 | Must | F08 | ST-034, ST-068 | ARQ-118 | SR-006, SR-010, SR-013 |
| SP-035 | Must | F15 | ST-035 | ARQ-116, ARQ-160, ARQ-205, ARQ-226 | SR-016 |
| SP-036 | Must | F13 | ST-036, ST-069, AT-025 | ARQ-090, ARQ-113, ARQ-150, ARQ-257 | SR-017 |
| SP-037 | Must | F15 | ST-037, ST-070 | ARQ-121 | SR-015, SR-018 |
| SP-038 | Must | F17 | ST-038 | group/source review required | see rule crosswalk |
| SP-039 | Must | F17 | ST-039, ST-071 | ARQ-231, ARQ-232, ARQ-234 | SR-016 |
| SP-040 | Must | F17 | ST-040, ST-072 | ARQ-231, ARQ-233, ARQ-234 | SR-020 |
| SP-041 | Must | F17 | ST-041, ST-073 | ARQ-231, ARQ-233, ARQ-234 | SR-021 |
| SP-042 | Must | F17 | ST-042, ST-074 | ARQ-233, ARQ-234, ARQ-243 | SR-020 |
| SP-043 | Must | F17 | ST-043, ST-075 | ARQ-233, ARQ-234, ARQ-236, ARQ-243 | SR-019 |
| SP-044 | Must | F17 | ST-044, ST-076 | ARQ-233, ARQ-234, ARQ-236, ARQ-243 | see rule crosswalk |
| SP-045 | Must | F17 | ST-045 | ARQ-243 | SR-021, SR-022 |
| SP-046 | Must | F12 | ST-046, ST-077 | ARQ-121 | see rule crosswalk |
| SP-047 | Must | F17 | ST-078 | group/source review required | see rule crosswalk |
| SP-048 | Must | F17 | ST-079, ST-080 | ARQ-242 | SR-018 |
| PS-001 | Must | F04 | PT-001, PT-029 | group/source review required | PSR-001 |
| PS-002 | Must | F17 | PT-002, PT-030 | group/source review required | PSR-002, PSR-004 |
| PS-003 | Must | F17 | PT-003, PT-031 | group/source review required | PSR-002 |
| PS-004 | Must | F17 | PT-004, PT-032 | ARQ-239 | PSR-003 |
| PS-005 | Must | F17 | PT-005, PT-033 | ARQ-228 | see rule crosswalk |
| PS-006 | Must | F17 | PT-006 | group/source review required | see rule crosswalk |
| PS-007 | Must | F17 | PT-007, PT-034 | ARQ-237 | see rule crosswalk |
| PS-008 | Must | F17 | PT-008, PT-035, PT-036 | ARQ-238 | PSR-014 |
| PS-009 | Must | F17 | PT-009 | ARQ-236, ARQ-237, ARQ-238 | see rule crosswalk |
| PS-010 | Conditional (store route) | F17 | PT-010, PT-037, PT-038 | ARQ-239 | PSR-010 |
| PS-011 | Must | F13 | PT-011, PT-039 | ARQ-240 | PSR-013 |
| PS-012 | Must | F17 | PT-012, PT-040, AT-028 | ARQ-240 | PSR-007, PSR-012 |
| PS-013 | Must | F03 | PT-013, PT-041, PT-042, AT-023 | ARQ-244 | PSR-005 |
| PS-014 | Must | F08 | PT-014, PT-043 | ARQ-244 | PSR-006 |
| PS-015 | Must | F14 | PT-015, PT-044 | ARQ-245 | PSR-007, PSR-013 |
| PS-016 | Must | F16 | PT-016, PT-045 | ARQ-245, ARQ-248 | PSR-004, PSR-008 |
| PS-017 | Must | F17 | PT-017, PT-046 | ARQ-085, ARQ-151, ARQ-197, ARQ-198, ARQ-229, ARQ-245 | see rule crosswalk |
| PS-018 | Must | F12 | PT-018, PT-047 | ARQ-088, ARQ-217, ARQ-245 | see rule crosswalk |
| PS-019 | Must | F15 | PT-019, PT-048 | ARQ-245 | see rule crosswalk |
| PS-020 | Must | F15 | PT-020, PT-049 | ARQ-245 | PSR-006 |
| PS-021 | Must | F17 | PT-021, PT-050 | ARQ-241, ARQ-242, ARQ-245 | PSR-014 |
| PS-022 | Must | F17 | PT-022, PT-051 | ARQ-231, ARQ-232, ARQ-235, ARQ-245 | PSR-012 |
| PS-023 | Must | F17 | PT-023, PT-052 | ARQ-245, ARQ-246 | see rule crosswalk |
| PS-024 | Must | F17 | PT-024, PT-053 | ARQ-245 | PSR-011 |
| PS-025 | Must | F15 | PT-025 | ARQ-245 | see rule crosswalk |
| PS-026 | Must | F14 | PT-026, PT-054 | ARQ-245, ARQ-246 | PSR-016 |
| PS-027 | Must | F17 | PT-027, PT-055, AT-028 | ARQ-161, ARQ-210, ARQ-245, ARQ-247 | PSR-015 |
| PS-028 | Must | F17 | PT-028, PT-056 | ARQ-245 | PSR-009 |

## Supplemental semantic review — 14 product IDs without literal citations
These rows establish candidate semantic links to relevant derived requirements, preserve original Must obligations and call out acceptance evidence that may not be fully captured by the related ARQ. They are not one-to-one substitutions or passed tests. Before TF19 closes, owner/QA must validate each obligation, refine any missing atomic behavior/oracle and map exact implementation tests. Existing detailed product requirement stays authoritative. 150 explicit IDs have literal citation hits, 14 have supplemental review rows; semantic completeness remains open.
| Product ID | Related derived candidates | Supporting contract | Existing planned case references | Explicit remaining oracle / scope |
|---|---|---|---|---|
| TD-004 | ARQ-168/170/186 | TRAINING_ANALYTICS_ARCHITECTURE.md MET16 and EQUIPMENT_SOLVER.md | DT-005; CAT-047 | Pattern counts and unsupported vertical pull explicitly distinct; verify no equivalence substitution |
| KB-006 | ARQ-022/135/174 | EXERCISE_CONTENT_ARCHITECTURE.md variant record and review | KT-012; DF-022 | Every released guide has reviewed Indonesian cues/errors/safety; not covered by merely resolving variant |
| KB-009 | ARQ-170/186 | EXERCISE_CONTENT_ARCHITECTURE.md relationships and TRAINING_ANALYTICS_ARCHITECTURE.md | KT-018; CAT-047; CAT-082 | Missing role/unsupported movement visibly unknown/gap, not zero or substitute |
| KB-022 | ARQ-205/243/244 | CI_CD_ARCHITECTURE.md and VISUAL_ASSET_ARCHITECTURE.md rights | KT-038; CAT-110; RAT-094 | Scan public source/artifacts for synthetic-only data and item-level rights; no real athlete or unlicensed media |
| DL-002 | ARQ-104/205/227 | NATIVE_PLATFORM_CONTRACTS.md and APPLICATION_ERROR_AND_INTEGRATION.md | LT-002; SAT-011; RAT-069/070 | Minimize fields and no app-originated outbound or auto export; data minimization review distinct from egress |
| SP-021 | ARQ-172/173/227 | OFFLINE_CONTENT_MANIFEST.md; MASVS_MASTG_VERIFICATION.md PLATFORM-2 | ST-021; CAT-051 | Verify no embedded WebView, executable script or remote content in actual shipped app/dependencies |
| SP-026 | ARQ-108/253 | DATABASE_CONSTRAINTS_INDEXES.md and APPLICATION_USE_CASE_CONTRACTS.md | ST-026; SAT-015; XAT-005 | Parameterized SQL and allowlisted filters; typed units/IDs at service boundary; review actual adapter and injection negative cases |
| SP-031 | ARQ-236/248 | CI_CD_ARCHITECTURE.md; TESTING_ARCHITECTURE.md; MASVS_MASTG_VERIFICATION.md | ST-031; RAT-084 | Inspect signed final binary for debug flags/entitlements, fault hooks, test keys, debug bridge and unnecessary logs |
| SP-038 | ARQ-104/205/227/231 | DEPENDENCY_BUILD_PROVENANCE.md and NATIVE_PLATFORM_CONTRACTS.md | ST-038; RAT-069; RAT-076 | No tracking/ads/crash SDK/silent external sharing; actual binary and attributed network review |
| SP-047 | ARQ-228/242 | PLATFORM_TEST_MATRIX.md; RELEASE_SIGNING_DISTRIBUTION.md | ST-078; RAT-019/071/072 | Minimum OS/patch eligibility reviewed; outdated-device warning and safe recovery rather than destructive lockout |
| PS-001 | ARQ-249/259 | MASTER_SYSTEM_ARCHITECTURE.md authority and ARCHITECTURE_EXIT_CRITERIA.md | PT-001/029; XAT-011/012 | Approved product precedence, no silently relaxed scope/safety, conflict blocks freeze |
| PS-002 | ARQ-210/245/259 | MASTER_ATOMIC_TRACEABILITY_MATRIX.md and RELEASE_QUALITY_GATES.md | PT-002/030; RAT-001/036 | Every F01–17 Must traced and executed on both platforms before stable |
| PS-003 | ARQ-245/247 | RELEASE_QUALITY_GATES.md and IMPLEMENTATION_HANDOFF_BACKLOG.md WP14 | PT-003/031; RAT-036/097 | Explicit Should deferral and enabled-feature acceptance; no Must downgrade |
| PS-006 | ARQ-228/239 | FEASIBILITY_VERIFICATION_PLAN.md FV01 and PLATFORM_TEST_MATRIX.md PM08 | PT-006; RAT-019/089 | Private owner device/Mac/route/cost capability confirmation; no identifiers in repo, no purchase inferred |

## R17 domain-focused review update (2026-12-01)
[Focused semantic review](../feasibility/EG02_R17_DOMAIN_SEMANTIC_REVIEW.md) records 51 ARQ with specific existing oracle gaps and static verification of 541 oracle references (no missing ID/wrong file in that inspection). No rows/priorities/IDs or scenario counts changed. Remaining 208 ARQ and full source/rule/supplemental crosswalk and independent QA review pending; R17 remains open.


2026-12-01: Remaining208 ARQ screened against actual oracle wording, plus prior51; exhaustive source/rule and independent QA remain open. No requirement/priority/test-count change. [Review](../feasibility/EG02_R17_REMAINING_ARQ_REVIEW.md)


2026-12-01: R17 analyst source/rule reconciliation delivered for164/116, actual linked discovery oracle wording, 20 legacy group additions and14 supplemental links; prior259 ARQ screening retained. Independent QA, original legacy case text and exact source-to-atomic oracle adequacy still pending. No ID/priority/count change. [Closure review](../feasibility/EG02_R17_PRODUCT_RECONCILIATION.md)


[R17 independent QA preparation](../feasibility/R17_INDEPENDENT_QA_PREPARATION.md) now includes original oracle wording for20 legacy groups and14 supplemental links (126+43 reference occurrences located). Existing counts unchanged; exact per-clause independent source-to-atomic review and R17 closure pending.

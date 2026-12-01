# Atomic persistence requirements — Phase III proposed
36 new derived ARQ-058–093 supplement Phase II ARQ-001–057; RF-008/011/012/013/014 persistence portions only. Do not claim all old groups closed: RF-009/010 and security/native/UX/NFR details still open. R17 remains open. Source labels reference existing IDs; DD clarifications still review pending. Prior 164 detailed product IDs, 116 rules, 389 product cases, 20 foundation checks, 87 domain fixtures retained.
| ID | Work package | Source | Requirement | Priority | Planned oracle |
|---|---|---|---|---|---|
| ARQ-058 | RF-011 | DL-001; AF-006 | One encrypted authoritative generation and writer | Must | DBT-001 |
| ARQ-059 | RF-011 | DL-003; ARQ-015 | Stable logical IDs, typed canonical units and state | Must | DBT-002 |
| ARQ-060 | RF-011 | DL-004; ARQ-033 | Separate observed instant, local day, revision and correction time | Must | DBT-003 |
| ARQ-061 | RF-011 | DL-005; ARQ-018 | Frozen target and revisioned effective actual | Must | DBT-004, DBT-043 |
| ARQ-062 | RF-011 | DL-006; AF-006; ARQ-017 | Atomic confirm actual, timer, revision and receipt | Must | DBT-005, DBT-037, DBT-038 |
| ARQ-063 | RF-011 | DL-007; ARQ-016 | Partial/draft/skip independent states | Must | DBT-006 |
| ARQ-064 | RF-011 | DL-008 | Storage error typed, no false acknowledgement | Must | DBT-007 |
| ARQ-065 | RF-011 | DL-009; AF-016 | Enforce FK, uniqueness, typed and semantic invariants | Must | DBT-008, DBT-039, DBT-040, DBT-041, DBT-042 |
| ARQ-066 | RF-011 | DL-010 | Independent schema/payload/catalog/policy versions | Must | DBT-009 |
| ARQ-067 | RF-011 | DL-011/012 | Protected rollback and safe recovery | Must | DBT-010, DBT-044, DBT-045 |
| ARQ-068 | RF-011 | DL-013/014 | Dependency-aware selective deletion | Must | DBT-011, DBT-046, DBT-047 |
| ARQ-069 | RF-011 | DL-015/016 | Reset and deleted safety evidence | Must | DBT-012, DBT-048 |
| ARQ-070 | RF-011 | DL-017 | Retention and bounded temporary/diagnostic stores | Must | DBT-013 |
| ARQ-071 | RF-011 | DL-032; AF-012 | Exclusive maintenance lease and stale revision gate | Must | DBT-014, DBT-049 |
| ARQ-072 | RF-011 | AF-007; ARQ-040/046 | Decision event/effect and target atomic | Must | DBT-015, DBT-050, DBT-051 |
| ARQ-073 | RF-011 | ARQ-042/050; DD-04 | Persistent review identity and positive dose ledger | Must | DBT-016, DBT-052 |
| ARQ-074 | RF-011 | ARQ-039; DD-02 | Evidence consumption bound to actual revision/target | Must | DBT-017, DBT-053 |
| ARQ-075 | RF-008 | DL-031; F07 | Persist timer semantics atomically | Must | DBT-018, DBT-054, DBT-055 |
| ARQ-076 | RF-008 | DL-026; F14 | Verified backup receipt and in-app reminder state | Must | DBT-019, DBT-056 |
| ARQ-077 | RF-012 | DL-018/019; AF-011 | Logical consistent snapshot, independent of DB format | Must | DBT-020, DBT-057 |
| ARQ-078 | RF-012 | DL-020/021; SP-014 | Validate staging, nonmutating private preview after auth | Must | DBT-021, DBT-058 |
| ARQ-079 | RF-012 | DL-022/023/034 | Complete generation replacement preserves logical IDs | Must | DBT-022, DBT-059, DBT-060 |
| ARQ-080 | RF-012 | DL-024; ARQ-045 | Restore invalidates stale future decisions | Must | DBT-023, DBT-061 |
| ARQ-081 | RF-012 | DL-027 | Independent copy not same-device rollback | Must | DBT-024 |
| ARQ-082 | RF-013 | SP-001/006/008; AF-009 | Verify native provider and encrypted ancillary storage | Must | DBT-025, DBT-062 |
| ARQ-083 | RF-013 | SP-002/025; DL-025 | Protected staging and OS exclusion boundary | Must | DBT-026, DBT-063 |
| ARQ-084 | RF-013 | SP-027; DL-014 | Deletion epoch prevents automatic resurrection | Must | DBT-027, DBT-064, DBT-065 |
| ARQ-085 | RF-014 | DL-029; PS-017; AF-013 | Measure representative 100k set workload | Must | DBT-028, DBT-066 |
| ARQ-086 | RF-014 | NFR-001–018; AF-014 | Revision-tagged projections, bounded read snapshots | Must | DBT-029, DBT-067 |
| ARQ-087 | RF-014 | SP-030; R08 | Verify SQLite provider patch provenance | Must | DBT-030, DBT-068 |
| ARQ-088 | RF-014 | DL-033; PS-018 | Accessible persistence/recovery status | Must | DBT-031 |
| ARQ-089 | RF-012 | DL-028; F22 | Optional safe CSV from current logical view | Should | DBT-032 |
| ARQ-090 | RF-013 | SP-036; DL-030 | No personal values in metadata/logs/receipt exports | Must | DBT-033 |
| ARQ-091 | RF-011 | ARQ-056; AF-014 | Delete/correct invalidates derived cache and future approvals | Must | DBT-034, DBT-069 |
| ARQ-092 | RF-011 | AF-006; DL-006 | Generation-scoped operation identity and intent binding | Must | DBT-035, DBT-070, DBT-071 |
| ARQ-093 | RF-011 | DL-004; TD-010 | Calendar week and rolling window distinct | Must | DBT-036, DBT-072 |

ARD-003 approved 2026-12-01 as persistence design baseline; physical schema/provider/dependencies subject to review.

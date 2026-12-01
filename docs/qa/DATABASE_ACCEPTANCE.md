# Database acceptance plan — Phase III
72 synthetic planned checks, not executed and not counted among 389 product scenarios. Must verify on actual approved encrypted provider and both supported physical platforms, including release mode. Evidence: source/schema/provider/source ID, device/OS, scenario, expected and actual, redacted evidence, reviewer. Fault injection plan only, no spike/code/database executed.
| ID | Scenario | Expected | Trace |
|---|---|---|---|
| DBT-001 | One encrypted authoritative generation and writer | Concurrent confirms serialized; no second active writer | ARQ-058 |
| DBT-002 | Stable logical IDs, typed canonical units and state | Roundtrip ID/gram/unknown unchanged; invalid union rejected | ARQ-059 |
| DBT-003 | Separate observed instant, local day, revision and correction time | Timezone change leaves stored day and order intact | ARQ-060 |
| DBT-004 | Frozen target and revisioned effective actual | Correction counts only new effective actual, target unchanged | ARQ-061 |
| DBT-005 | Atomic confirm actual, timer, revision and receipt | Kill at boundaries yields zero or one committed effect | ARQ-062 |
| DBT-006 | Partial/draft/skip independent states | Only both sides complete paired count; draft never evidence | ARQ-063 |
| DBT-007 | Storage error typed, no false acknowledgement | Disk full preserves old confirmed records and allows retry | ARQ-064 |
| DBT-008 | Enforce FK, uniqueness, typed and semantic invariants | Orphan, duplicate current and mismatched owner rejected | ARQ-065 |
| DBT-009 | Independent schema/payload/catalog/policy versions | Unknown future schema cannot write; forward steps preserve facts | ARQ-066 |
| DBT-010 | Protected rollback and safe recovery | Migration failure preserves old complete generation | ARQ-067 |
| DBT-011 | Dependency-aware selective deletion | All selected revisions and personal copies removed or cleanup pending | ARQ-068 |
| DBT-012 | Reset and deleted safety evidence | Unknown/reassess; interrupted reset completes before onboarding | ARQ-069 |
| DBT-013 | Retention and bounded temporary/diagnostic stores | No training TTL; logs bounded and no private values | ARQ-070 |
| DBT-014 | Exclusive maintenance lease and stale revision gate | Concurrent write/old preview rejected safely | ARQ-071 |
| DBT-015 | Decision event/effect and target atomic | Accepted not applied; replay same effect prevented | ARQ-072 |
| DBT-016 | Persistent review identity and positive dose ledger | Restart/reduction/new proposal cannot reset cap | ARQ-073 |
| DBT-017 | Evidence consumption bound to actual revision/target | Same evidence not reused; correction invalidates future proposal | ARQ-074 |
| DBT-018 | Persist timer semantics atomically | Crash reconstructs or unknown; optional notification not authority | ARQ-075 |
| DBT-019 | Verified backup receipt and in-app reminder state | Unverified export does not reset reminder | ARQ-076 |
| DBT-020 | Logical consistent snapshot, independent of DB format | One revision, no local keys/receipts/cache in payload | ARQ-077 |
| DBT-021 | Validate staging, nonmutating private preview after auth | Malformed or changed preview cannot alter live DB | ARQ-078 |
| DBT-022 | Complete generation replacement preserves logical IDs | Repeat restore no duplicate or merge; new local generation | ARQ-079 |
| DBT-023 | Restore invalidates stale future decisions | Historical effects retained, pending held/revalidated | ARQ-080 |
| DBT-024 | Independent copy not same-device rollback | Clear limits and no auto export | ARQ-081 |
| DBT-025 | Verify native provider and encrypted ancillary storage | Wrong provider/key fails closed, no plaintext | ARQ-082 |
| DBT-026 | Protected staging and OS exclusion boundary | No app-private payload or keys in OS backup; test actual devices | ARQ-083 |
| DBT-027 | Deletion epoch prevents automatic resurrection | Crash after deletion commit never selects old deleted generation | ARQ-084 |
| DBT-028 | Measure representative 100k set workload | Record p95, peak memory/disk; no relaxed durability | ARQ-085 |
| DBT-029 | Revision-tagged projections, bounded read snapshots | Stale worker discarded, WAL growth controlled | ARQ-086 |
| DBT-030 | Verify SQLite provider patch provenance | Native WAL-reset fix and security advisories verified before release | ARQ-087 |
| DBT-031 | Accessible persistence/recovery status | No ambiguous saved/failed/uncertain state; UI detail Phase V | ARQ-088 |
| DBT-032 | Optional safe CSV from current logical view | Explicit plaintext warning, formula protection, no restore | ARQ-089 |
| DBT-033 | No personal values in metadata/logs/receipt exports | Synthetic canary inspection including staging and rollback | ARQ-090 |
| DBT-034 | Delete/correct invalidates derived cache and future approvals | No stale result after commit; active safety reevaluated | ARQ-091 |
| DBT-035 | Generation-scoped operation identity and intent binding | Same ID same intent replay; different intent conflict; old generation rejected | ARQ-092 |
| DBT-036 | Calendar week and rolling window distinct | Week boundary and historical timezone fixture correct | ARQ-093 |
| DBT-037 | Commit succeeded, response lost, same command retried | Same receipt, one effect | ARQ-062 |
| DBT-038 | Same operation sent twice before first reply | Serialized; one set | ARQ-062 |
| DBT-039 | FK disabled on newly opened connection | Startup refuses writer until verified | ARQ-065 |
| DBT-040 | Unknown required state with numeric zero | Reject inconsistent union | ARQ-065 |
| DBT-041 | Two active/paused sessions attempted | Reject duplicate active | ARQ-065 |
| DBT-042 | Two current actual revisions attempted | Reject duplicate current | ARQ-065 |
| DBT-043 | Correction after complete unilateral set | Full new component snapshot; count one | ARQ-061 |
| DBT-044 | Kill after staged validation before activation | Old generation usable; no new partial | ARQ-067 |
| DBT-045 | Kill after activation before startup check | Recover complete generation and matching key | ARQ-067 |
| DBT-046 | Delete health evidence used by recommendation | Remove dependent private copies; unknown restriction | ARQ-068 |
| DBT-047 | Delete session date range with old rollback | Purge/disable affected generation; no deletion success before cleanup | ARQ-068 |
| DBT-048 | Reset killed after key deletion before file cleanup | Resume reset without exposing prior data | ARQ-069 |
| DBT-049 | Restore preview followed by new workout commit | Reject stale preview; re-preview required | ARQ-071 |
| DBT-050 | Approval accepted then new restriction | No applied effect, stale/hold event | ARQ-072 |
| DBT-051 | Decision effect already exists with different operation ID | No second effect | ARQ-072 |
| DBT-052 | New review attempted after reducing unrelated sets | No reset or net offset bypass; deleted ledger evidence -> unknown budget, no added headroom | ARQ-073 |
| DBT-053 | L1 candidate retries after consumed evidence | No repeated increase | ARQ-074 |
| DBT-054 | Wall clock moved backward during rest | Timer uncertain, no invented time | ARQ-075 |
| DBT-055 | Notification denied while timer running | Semantic timer remains correct | ARQ-075 |
| DBT-056 | Destination provider cannot read back | Written unverified, reminder not reset | ARQ-076 |
| DBT-057 | Export reads while new writes occur | Snapshot one generation/revision; later changes shown | ARQ-077 |
| DBT-058 | Authenticated but structurally invalid import | Reject without live mutation | ARQ-078 |
| DBT-059 | Repeat backup restore with same logical IDs | Replace only, no duplicates | ARQ-079 |
| DBT-060 | Imported revision matches prior local revision number | New generation invalidates old token | ARQ-079 |
| DBT-061 | Restored accepted recommendation | Needs fresh context; no auto apply | ARQ-080 |
| DBT-062 | Stock SQLite opens encrypted synthetic file | Cannot read canary; no recreate | ARQ-082 |
| DBT-063 | iOS/Android file replacement | Reverify exclusion, no private transfer | ARQ-083 |
| DBT-064 | Crash after committed deletion before old copy cleanup | No old rollback; cleanup resumes before ready | ARQ-084 |
| DBT-065 | Sanitized new generation fails after deletion committed | Recovery help, no automatic predeletion rollback | ARQ-084 |
| DBT-066 | 100k sets plus revisions and skewed history | Measure save p95, query, disk, peak memory | ARQ-085 |
| DBT-067 | Long reader delays checkpoint | Bound snapshot duration; no stale write promotion | ARQ-086 |
| DBT-068 | Package version new but native source patch unknown | Block provider admission | ARQ-087 |
| DBT-069 | Background worker publishes old projection after delete | Reject stale generation/revision, clear result | ARQ-091 |
| DBT-070 | Same operation ID different payload | Conflict; no mutation | ARQ-092 |
| DBT-071 | Receipt purged during deletion then old retry | Reject stale deletion epoch/generation before receipt lookup; no resurrection | ARQ-092 |
| DBT-072 | Local week boundary and changed zone | Use stored day; rolling seven day separate | ARQ-093 |
All Must and applicable Should cases tested before release; Should omission documented. Test provider-specific crypto, file permissions, corruption, schema versions, rollback/reset, hostile import and actual hardware failure caveats. Structural trace not proof of adequacy or passed tests.

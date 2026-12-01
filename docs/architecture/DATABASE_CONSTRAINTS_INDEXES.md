# Constraints, indexes & SQLite provider contract — Phase III
Physical design proposal; no SQL or provider tested. Use [dictionary](DATA_DICTIONARY.md) as source. Structural integrity at DB boundary and semantic integrity in typed domain/application. SQLite CHECK treats NULL as non-failing, so combine explicit NOT NULL/state implication checks; FK nullable child may bypass reference if null, so only declared optional. Enable and verify FK per connection before transactions; exact unique parent key/collation; index remaining FK child columns unless already leftmost prefix covered, inventory after actual schema generation. Prefer RESTRICT/NO ACTION for cross-aggregate refs; CASCADE only reviewed owned children when explicit user deletion, no hidden destructive action. PK/FK stable, no UPDATE cascade rewriting historical identities. Validate enum and JSON canonical shape at decoder; SQL strict typing not sufficient. No dynamic SQL from user or backup. Use parameter binding and allowlisted sort/filter columns.

## Constraint register
| ID | Invariant | Enforcement |
|---|---|---|
| C01 | Singleton profile/meta and effective program/inventory/revision | PK/UNIQUE/partial UNIQUE plus lifecycle service |
| C02 | One active or paused workout | partial UNIQUE + start/resume transaction |
| C03 | One current actual per set/event; sequential revisions | UNIQUE current/sequence + exact-one transaction check |
| C04 | All required component channels and state/value implication | CHECK + typed validation; cross-row in transaction |
| C05 | Snapshot target and historic actual immutable except current/status flags and deletion | repository mutation allowlist, regression checks |
| C06 | Same profile/program/gear ownership across references | FK where possible + cross-row validation |
| C07 | No orphan or mismatched catalog/version; unreviewed blocked | FK and trusted bundle eligibility |
| C08 | Unique application of decision and idempotency receipt | PK/UNIQUE and exact-intent match |
| C09 | Valid state transition and L1/L2 authority, safety first | domain revalidation inside write transaction |
| C10 | Review dose cumulative positive deltas and no same-exercise load/set escalation | service, locked review budget, missing/deleted ledger evidence blocks new positive dose |
| C11 | Observed time/day/unknown, integer bounds and unit union | CHECK + calendar/checked arithmetic validation |
| C12 | Deletion supersedes audit, no rollback resurrection | dependency planner + recoverable deletion protocol |
| C13 | Store generation and source revision matched for projection/preview/receipt | generation/deletion epoch token and transaction |
| C14 | No private data in nonportable logs/meta or raw key fields | data classification, review, release inspection |
| C15 | Protected provider, schema version and integrity before ready | startup and maintenance verification |

## Index candidates
| ID | Columns | Kind | Workload |
|---|---|---|---|
| IX01 | profile(slot) | UNIQUE; slot=1 | single local profile |
| IX02 | equipment_revision(profile_id) | UNIQUE PARTIAL status effective | one effective inventory |
| IX03 | program(profile_id) | UNIQUE PARTIAL state effective | one effective program |
| IX04 | program_revision(program_id) | UNIQUE PARTIAL state effective | one effective revision |
| IX05 | workout_session(profile_id) | UNIQUE PARTIAL status active OR paused | one resumable session |
| IX06 | set_actual_revision(set_id) | UNIQUE PARTIAL is_current=1 | one current actual |
| IX07 | sport_actual(event_id) | UNIQUE PARTIAL is_current=1 | one current sport actual |
| IX08 | review_context(program_id,week_start) | UNIQUE PARTIAL status open | one active budget |
| IX09 | workout_session(profile_id,original_day,id) | range/keyset | history |
| IX10 | workout_exercise(variant_id,session_id,id) | lookup | comparable records |
| IX11 | set_intent(workout_exercise_id,position) | UNIQUE | stable set order |
| IX12 | set_actual_revision(set_id,sequence) | UNIQUE | revision history |
| IX13 | set_actual_revision(local_day,is_current,id) | range; measure selectivity | daily metrics |
| IX14 | readiness(profile_id,captured_at,id) | descending scan candidate | recent observations |
| IX15 | restriction(profile_id,status,scope_key) | lookup | safety checks |
| IX16 | sport_event(profile_id,scheduled_day,start_at,id) | range | match windows |
| IX17 | training_decision(profile_id,status,generated_at,id) | range | pending/recent decisions |
| IX18 | decision_dependency(dependency_kind,dependency_id,decision_id) | reverse lookup | invalidation/deletion |
| IX19 | decision_event(decision_id,sequence) | UNIQUE | event order |
| IX20 | review_dose_delta(review_id,week_start,exercise_key) | lookup | cumulative positive dose |
| IX21 | measurement(profile_id,kind,local_day,id) | range | optional trend |
| IX22 | backup_receipt(source_generation,verification_state,completed_at) | lookup | backup age |
| IX23 | planned_session(program_rev_id,local_day,slot_key) | range | schedule |
| IX24 | variant_snapshot(variant_key,content_version) | UNIQUE | historic variant resolution |
Avoid duplicate indices already created by unique constraints. Complete child-FK coverage, query plan checks and storage overhead Phase VI. Use keyset pagination stable tie ID, not unbounded list; query only effective current actuals, no aggregate cache authority. Calendar week uses stored local day; direct/indirect/stabilizer dedup by distinct set,parent,role. EXPLAIN QUERY PLAN and representative measurements before final index selection; no benchmark claim.

## SQLite connection contract
Candidate WAL + synchronous=FULL, verify actual settings not assume defaults. FULL WAL syncs on commit, durability still depends on OS/VFS/storage honoring sync. One writer; start write transaction before reading mutable eligibility (BEGIN IMMEDIATE semantics or equivalent adapter contract), bounded retry of whole transaction for busy/stale snapshot with fresh reads, not retry partial writes or blindly apply old approval. No await native prompt/file picker inside write transaction. Do not promote stale read snapshot into write. Reader snapshot short/bounded, no long-lived UI read transaction; export materialize protected logical snapshot with bounded duration and release; monitor WAL growth, checkpoint when idle with all readers coordinated. Never copy main DB alone while WAL active. Use provider-aware encrypted snapshot/backup API only after verification; no plaintext VACUUM INTO output or temp.

Native provider admission: verify actual linked SQLite source ID, patched WAL-reset bug (official SQLite WAL docs report versions 3.7.0–3.51.2 likely affected; fixes/backports include 3.44.6/3.50.7 and newer fixed lines; verify exact provider patch provenance, not package semver), current security advisories, cipher coverage, STRICT/partial index/FK support, DB/WAL/journal/temp encryption and ABI. If not verified, no WAL production use; choose reviewed patched provider or revisit journal mode with durability tests. No plaintext fallback. Key before private schema access, verify cipher-specific probe and canary, inspect actual flags after open. Do not assume upstream SQLite version string proves fork patch. Store integrity check + foreign_key_check + semantic counts/constraints; integrity_check alone not FK check. secure_delete/checkpoint/VACUUM candidates only, no guaranteed flash erasure. Run actual native checks in authorized later phase.

## References reviewed 2026-12-01
| Ref | Source | Relevance |
|---|---|---|
| DBREF-01 | [STRICT tables](https://www.sqlite.org/stricttables.html) | strict types/version |
| DBREF-02 | [Foreign keys](https://www.sqlite.org/foreignkeys.html) | per connection, keys/child indexes |
| DBREF-03 | [Partial indexes](https://www.sqlite.org/partialindex.html) | filtered uniqueness |
| DBREF-04 | [WAL](https://www.sqlite.org/wal.html) | FULL, readers/checkpoint and WAL-reset bug |
| DBREF-05 | [PRAGMA](https://www.sqlite.org/pragma.html) | integrity/FK, secure_delete |
| DBREF-06 | [Atomic commit](https://www.sqlite.org/atomiccommit.html) | VFS/hardware assumptions |
| DBREF-07 | [Isolation](https://sqlite.org/isolation.html) | stale read snapshots |
| DBREF-08 | [SQLite backup API](https://www.sqlite.org/backup.html) | consistent snapshots, provider validation |
| DBREF-09 | [VACUUM](https://www.sqlite.org/lang_vacuum.html) | reclaim pages, limits |
| DBREF-10 | [SQLite release history](https://www.sqlite.org/changes.html) | patch verification |
| DBREF-11 | [Drift migrations](https://drift.simonbinder.eu/migrations/) | versioned migration tooling |
| DBREF-12 | [Drift migration tests](https://drift.simonbinder.eu/migrations/tests/) | schema and data tests |
| DBREF-13 | [Drift encryption](https://drift.simonbinder.eu/platforms/encryption/) | provider candidate and upgrade caveats |
Targeted docs review, not native source audit or version pin.


2026-12-01: Integrated v0.5 proposes revised IX08 profile/week, IX24 exact profile/taxonomy identity and domain/ownership/consumption checks; no DDL or measured indexes. [Review](../feasibility/EG02_INTEGRATED_SCHEMA_WIRE_REGISTRY.md)


2026-12-01: Consistency review proposes stable profile/week C10/IX08 and profile/taxonomy IX24 uniqueness. Exact owner/lineage/deletion constraints remain candidate, no DDL or native evidence. [Closure review](../feasibility/EG02_CONTRACT_CONSISTENCY_AUDIT.md)


2026-12-01: [candidate reconciliation](../feasibility/DATABASE_NATIVE_FEASIBILITY_DESK_REVIEW.md) flags IX08 stable profile/week and IX24 exact profile identity conflicts and exact-one current checks; existing index definitions historical proposals, no physical DDL adopted.


2026-12-01: [FV06 review](../feasibility/FV06_PERFORMANCE_RESOURCE_FEASIBILITY_REVIEW.md) proposes compare IX13 ordering/partial index and actual query plans/selectivity/write cost, no DDL or index selection. IX08/24 and exact FK/ownership remain open.

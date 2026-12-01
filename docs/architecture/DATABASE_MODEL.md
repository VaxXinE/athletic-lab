# Database, persistence & migration architecture — Phase III (design only, 2026-12-01)
ARD-002 approved by owner; Phase II design baseline, DD-01–10 remain subject to review. ARD-003 approved 2026-12-01: revision-based relational persistence, single coordinated writer and protected generations. DC-001–008, DL/DBR/SP and Master PRD v0.8 binding. Input commit 5041473a8c6d524c08944d6ad20c28e56611c993. No SQL executed, physical DB, generated Drift schema, migration script, package install or spike. Physical design is a candidate contract, not provider-verified.

## Alternatives and choice
| Option | Fit | Decision rationale |
|---|---|---|
| Encrypted relational SQLite | High | Transactions, FK, indexed range queries, explicit version/history; Drift candidate |
| Document/object database | Moderate | Simpler some object writes, harder cross-aggregate constraints and audited migration; native/crypto feasibility unresolved |
| Append-only event sourcing | Low for whole app | Replay/erasure/schema complexity; retain explicit actual revisions and decision events only |
| Plain files/JSON | Low | No robust transaction across set/timer/decision, costly query and recovery |
No remote service, sync, local HTTP or per-feature independent databases. One active protected database generation includes all authoritative private facts. Bundled reviewed knowledge/policy stays read-only; only necessary historical metadata persisted. No untrusted executable content. Separate bounded protected staging, local rollback and external passphrase backup; not another active writer.

## Logical relationships
```mermaid
erDiagram
 PROFILE ||--o{ READINESS : records
 READINESS ||--o{ READINESS_ITEM : contains
 PROFILE ||--o{ RESTRICTION : has
 RESTRICTION ||--o{ RESTRICTION_EVENT : changes
 PROFILE ||--o{ EQUIPMENT_REVISION : owns
 EQUIPMENT_REVISION ||--o{ EQUIPMENT_ITEM : contains
 EQUIPMENT_REVISION ||--o{ LOAD_CONFIGURATION : permits
 LOAD_CONFIGURATION ||--o{ LOAD_ALLOCATION : allocates
 EQUIPMENT_ITEM ||--o{ LOAD_ALLOCATION : supplies
 VARIANT_SNAPSHOT ||--o{ VARIANT_MUSCLE_ROLE : maps
 PROFILE ||--o{ PROGRAM : follows
 PROGRAM ||--o{ PROGRAM_REVISION : versions
 PROGRAM_REVISION ||--o{ PLANNED_SESSION : schedules
 PLANNED_SESSION ||--o{ PLANNED_EXERCISE : contains
 VARIANT_SNAPSHOT ||--o{ PLANNED_EXERCISE : defines
 PLANNED_EXERCISE ||--o{ PLANNED_SET : prescribes
 PROFILE ||--o{ WORKOUT_SESSION : records
 PLANNED_SESSION o|--o{ WORKOUT_SESSION : source
 WORKOUT_SESSION ||--o{ WORKOUT_EXERCISE : contains
 VARIANT_SNAPSHOT ||--o{ WORKOUT_EXERCISE : references
 WORKOUT_EXERCISE ||--o{ SET_INTENT : contains
 PLANNED_SET o|--o{ SET_INTENT : source
 SET_INTENT ||--o{ SET_ACTUAL_REVISION : revises
 SET_ACTUAL_REVISION ||--o{ SET_ACTUAL_COMPONENT : channels
 SET_INTENT ||--o| WORKOUT_DRAFT : edits
 WORKOUT_SESSION ||--o| REST_TIMER : owns
 PROFILE ||--o{ SPORT_EVENT : plans
 SPORT_EVENT ||--o{ SPORT_ACTUAL : records
 SPORT_ACTUAL ||--o{ SPORT_REGION_FATIGUE : captures
 PROFILE ||--o{ MEASUREMENT : records
 PROGRAM ||--o{ REVIEW_CONTEXT : reviews
 REVIEW_CONTEXT o|--o{ TRAINING_DECISION : bounds
 TRAINING_DECISION ||--o{ DECISION_EVENT : traces
 TRAINING_DECISION ||--o{ DECISION_DEPENDENCY : binds
 TRAINING_DECISION ||--o| DECISION_EFFECT : applies
 PROGRAM_REVISION ||--o{ DECISION_EFFECT : results
 DECISION_EFFECT ||--o{ REVIEW_DOSE_DELTA : counts
 REVIEW_CONTEXT ||--o{ REVIEW_DOSE_DELTA : budgets
```
ERD covers central relationships, not every operational reference; complete FK and fields in DATA_DICTIONARY.md. Each aggregate owns its mutation; application joins via unit of work; database enforces structural constraints, domain validates policy and cross-row invariants. Private notes never replicated into decision context or diagnostic logs. Versioned JSON limited to typed bounded unions/snapshots not arbitrary documents. Key material is outside DB under OS protection.

## Historical semantics
Plan revisions and actual revisions separate. On session start freeze variant/context/target snapshot; new plan revision only affects future slots. Actual correction creates full new effective revision (including complete component snapshot), prior revision retained until deletion. Partial->confirmed same set ID; skipped distinct from zero completed reps. Current flag changed atomically with insert; one current per recorded set, mandatory exactly-one service validation. No retroactive plan rewrite, no counting superseded actuals. Use provenance and observed_at/local_day separate from correction time (revision sequence). Imported original order preserved and validated, new local generation and revision epoch avoid collision; no merge. Retired public variant metadata remains for history, cannot authorize current prescription. Only reviewed bundle supplies current policy.

## Runtime storage
Private generation directory contains DB and own sidecars. No key/raw auth token in DB, logs or portable payload. All sensitive persistence including temp, cache, journals, rollback encrypted/protected. Store meta ties local generation and schema to key lifecycle; generation coordinator outside DB (no private payload), exact durable manifest/key binding Phase IV. App lock/maintenance guards service queries/writes; no native widget direct SQL. On first creation validate provider/key before any schema/data access; existing ciphertext with missing key never treated as fresh install. Read-only recovery/help safe, no progression until integrity known.

Candidate physical SQLite STRICT tables (>=3.37 engine, verify native provider); types INTEGER/TEXT/BLOB only where needed, PK explicit NOT NULL for logical IDs; FK per connection, bound parameters, CHECK plus NOT NULL and controlled enum mapping. No reliance on SQLite affinity to validate hostile input (lossless coercion possible). No cascade for cross-aggregate deletion by accident; explicit dependency-aware plan. Ownership/current/transition constraints checked in same transaction. No executable DDL now. See DATA_DICTIONARY.md and DATABASE_CONSTRAINTS_INDEXES.md.

## Versioning
Separate app, schema, payload, envelope, catalog, policy and algorithm. Initial physical schema number 1 proposed (not a shipped schema), migration registry and schema fingerprint. No dummy migration for Discovery document revisions. Store schema version and native user_version checked consistent; future unknown schema fail closed. Logical IDs opaque portable, locally generated collision-resistant identifiers candidate UUIDv4 canonical lowercase; no wall-clock identity. Local generation ID and operation receipts not portable; business decision effects and historical IDs portable. Exact wire representation Phase IV. Read snapshot token (generation, revision, projection version where relevant), not revision alone.

## Data capacity
100k set-intent stress workload plus ≥100k actual revisions, components, side partials/corrections, sport/readiness/decision history; add skew (many sets on common variant), long history and retired variants. Define fixture distributions and measured sizes in Phase VI/VII. No hard lifetime cap. Bounds on field lengths, JSON depth, integer arithmetic and import records explicitly validated; candidate portable bounds per v0.5, final memory-driven caps Phase IV. Current target save p95 <=300ms, analytics <=1s, export <=2min/restore <=5min, not measured. Don't weaken durability or encryption for latency.

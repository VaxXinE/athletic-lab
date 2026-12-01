# Component contracts and runtime flows — Phase I conceptual
Not Dart interfaces, SQL schema, wire spec or implementation. Contracts describe obligations; exact domain states Phase II, persistence Phase III, native/backup Phase IV, application state Phase V.

## Application boundary
Every command carries stable operation identity where idempotent, explicit expected revision/context for stale-sensitive writes, typed payload and authorization context when needed. Queries are read-only. Use injected Clock/ID sources at boundary; pure engine receives captured evaluation instant/local day, catalog/policy versions, profile/gear/safety/readiness, schedule, actual comparable records and approved target snapshot. No random/time/IO in decision function; deterministic reason order, ties and version trace, explicit unknown. Error classes: validation, safety hold, stale context, unauthorized/locked, unavailable capability, canceled, resource/storage, key unavailable, corruption, unsupported version, unexpected redacted failure. User-facing Indonesian error mapping at UI; no raw SQL or secret in errors. Idempotency lookup only under authorized context and match original intent; same key/different payload conflict. Persist operation receipt with atomic result where necessary.

| Contract | Owner / adapter | Responsibility and invariants |
|---|---|---|
| Profile/Equipment queries | M01/M02 ports | snapshot of verified gear and restrictions, revision; unknown distinct |
| Catalog reader | M03 / bundled asset adapter | reviewed eligible variant/version, immutable historical snapshot, no executable or remote content |
| Program commands | M04 | proposed target, reschedule, accept/decline; applied only after policy and revision check |
| Workout commands | M05 | start, confirm/partial, skip, edit, finish; actual factual; idempotent atomic commit including timer and progress |
| EvaluateTraining | M07 pure | return hold/maintain/bounded L1/L2 proposal + reasons, evidence/policy/context, no write |
| ApplyDecision | app coordinator M04/M07 | re-evaluate under transaction against current revision, batch caps; accept != applied |
| Projection queries | M08 | consistent revision and units, invalidate/rebuild; no mutation of facts |
| UnitOfWork | persistence adapter | serial write owner, transaction-scoped ports, durable result, no nested independent writes |
| SessionAuthorization | M10/native | revoke on lock, scoped fresh single-use step-up; action/revision binding; no credential fallback fake auth |
| KeyProtection | native adapter | device-bound key access, typed missing/unavailable, no reset or plaintext fallback |
| DocumentIO | native adapter | user selection, bounded stream, stable staged copy, scoped grants, verified readback if supported |
| BackupCoordinator | M09 | snapshot, authenticate/validate, preview, fresh auth+confirmation, exclusive activate/rollback |
| Clock/Timer/Notification | app/native adapter | monotonic runtime plus wall recovery; uncertainty surfaced; no exact delivery guarantee |
| Diagnostics | local adapter | bounded redacted error codes, never payload/secret; no network |
| MaintenanceCoordinator | M09/M10/store | exclusive restore/migrate/reset/rekey, stop admission, drain in-flight atomic write, recover generation/key on restart |

## Workout confirmation
```mermaid
sequenceDiagram
 participant UI as View model
 participant A as Application
 participant W as Write owner
 participant D as Domain validation
 UI->>A: Confirm actual + operation ID
 A->>A: Session and maintenance check
 A->>W: Transaction scoped command
 W->>D: Validate canonical facts and revision
 D-->>W: Valid / reject
 W->>W: Persist actual, progress, timer, revision, receipt
 W-->>A: Committed result or typed failure
 A-->>UI: Confirm only after durable commit
```
Actual outside prescription may be recorded with policy flag, not approved as safe. A lost reply is reconciled by stable operation ID, not duplicate set. UI draft not authority.

## Recommendation and approval
Read consistent context at revision R; pure evaluation may run outside transaction with immutable snapshot. Return proposal with expected revision/dependency context. L0 no target mutation, L1 only permitted D2 bounded +1 within approved range, L2 explicit acceptance, L3 safety hold; actual factual log separate. Applying either L1 or L2 re-check context and current eligibility within serialized write transaction; no unsafe stale application. Atomic target and decision event update; changed unrelated revisions may conservatively require recalculation. No authorization prompt replaces training approval. No independent self-modifying policy.

## Restore and maintenance
Select external file only on user action; native auth before private preview, bounded private staging, authenticated decode and semantic validation before preview. Snapshot revision attached to preview; reauth before activation and explicit replacement scope. Acquire exclusive maintenance lease, stop new writes, drain in-flight commit, verify rollback generation/key, activate staged verified generation recoverably, reopen only after invariant checks; if interrupted recover old/new complete generation, never mix. Stale preview denied/repreview, no automatic merge. Sensitive data concealed on background. No user data flows to CI/build/provider automatically.

## Concurrency, lifecycle, failure
UI isolate for rendering and short state mapping; store owner worker/isolate candidate for synchronous SQLite IO. A single serialized write queue, no arbitrary second DB connection; read-only snapshots only if justified and coordinated, bounded lifetime. Heavy analytics/backup parsing/KDF worker only after measured need, bounded messages, cancellation and stale result tokens. No secret copies to arbitrary workers; design minimal lifetime, encrypted protected temp only when reviewed. Native UI auth/picker on platform-appropriate thread; registered background isolate limits reviewed; no platform channel assumed callable everywhere. Lock/background revokes private read/write capability; in-flight durable transaction may finish, do not acknowledge visually while locked; clear sensitive projections/handles as feasible. Timer reconstructs or uncertain. Startup states: bootstrap -> recover maintenance -> key/protection check -> lock or ready; failure -> recovery/read-only help; no silent reset. No background service required for normal workout. No event bus or distributed transactions.

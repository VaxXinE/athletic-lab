# Migration, deletion & recovery — Phase III design
No migration scripts or database files. Provider-specific durable filesystem/key manifest protocol finalized Phase IV and fault-injected later; this document defines ordering and invariant, not an atomic rename guarantee.

## Migration policy
Candidate initial schema 1; no shipped DB. Keep schema fingerprints, immutable migration IDs and source/target version, exact field transforms, compatibility policy. Forward steps vN->vN+1, every shipped version to current, no destructive fallback/downgrade. New fields use explicit unknown/default only when semantically justified; preserve stable IDs, actual effective revision, frozen targets, historical variant and local day. No recalculation of historic prescriptions. Separate catalog/policy migrations: trusted new bundle; history remains readable, current unknown/retired variant held; pending recommendations revalidate. Use Drift migration helpers/schema snapshots and test generated/handwritten migration paths only after authorization; SQL/native compatibility verified first. Backup payload migration independent, no raw DB import.

## Generation lifecycle
```mermaid
stateDiagram-v2
 [*] --> Ready
 Ready --> Preflight
 Preflight --> Staging
 Staging --> Verified
 Verified --> Activating
 Activating --> StartupCheck
 StartupCheck --> Ready
 Preflight --> Recovery
 Staging --> Recovery
 Verified --> Recovery
 Activating --> Recovery
 StartupCheck --> Recovery
 Recovery --> Ready
```
- Preflight: exclusive maintenance admission (drain writes, pause session, close/release readers), check auth/action+revision, provider/key, versions and storage capacity for old + stage + sidecars + safety margin; preserve original. Verify protected rollback before risky replacement; if unavailable refuse. No universal disk multiplier.
- Stage: provider-aware consistent encrypted copy or logical transform into new protected generation; old untouched; keep own matching key and sidecars. Apply migration steps in transaction/stage, validate schema/version/integrity/FK, business invariants, counts, current revisions, sample logical identity and deletion policy. Supported transform may change count with explicitly expected mapping; no blind count equality.
- Verified: close/checkpoint and sync staged generation using reviewed native semantics; verify key, DB, sidecars and manifest digest/provenance. Durable activation intent references old/new generation, operation kind, verification state, expected current token and key alias (no personal values/raw keys). Exact manifest integrity and crash-safe publication Phase IV.
- Activating: no readers/writers; durable authoritative selection of complete new generation, not independent renames of DB/WAL/key. Recovery chooses valid committed selection or preserved old only when operation allows rollback; no mixing. If ambiguous/corrupt metadata fail closed to recovery, never guess newest mtime. Verify startup and invariants before ready; old preserved protected for up to 7 days after verified startup candidate, never delete sole recoverable copy. Restore with no old data requires explicit confirmation too.
- Postactivation: invalidate local command capabilities/old generation tokens, rebuild projections, verify exclusions, clear temporary artifacts, configure timer/notification and local lock. Restore revalidation holds future targets. Report success only after durable verified state; no automatic downgrade. Old key retire only after verified recovery retention and privacy obligations.

## Selective deletion protocol (different from ordinary rollback)
Explicit selection (set/session/date/category/health/decision), dependency preview at revision R, confirmation with required auth, reject stale preview. Inventory all personal copies: actual revisions/components/drafts, readiness/restriction references, equipment and plan snapshots where selected, decision dependencies/events/effect/context, receipt digests/references, projection payloads, staging, rollback generations and logs. Keep truly nonpersonal public variant metadata only. Deleting evidence invalidates proposals, safety status unknown/reassess; deletion of dose ledger evidence marks affected review budget unknown/reassessment_required, prohibits positive additions rather than granting new headroom; historic applied decisions must lose selected personal copies and references, may retain minimal nonpersonal structural record only if no identifying linkage. Preserve unrelated history and frozen target where not selected and not containing selected data. Domain FK semantics: remove dependent owned rows, null/replace optional refs with explicit unknown, never fake zero; where deleting referenced data would break required FK, delete dependent personal row or reconstruct sanitized valid structural record by explicit preview; no orphan. Date selection based on original recorded local day, include all revisions of selected fact. No hidden retention for audit.
- Proposed safe ordering: acquire maintenance lease, prepare and validate sanitized new encrypted generation (or verified atomic in-place purge with equivalent invariant); before commit ensure any pre-deletion rollback/staging with selected data is identified. If it is sole usable recovery copy or cannot be removed, explain tradeoff and block pending explicit choice; offer user independent backup warning that it can resurrect data. Do not delete original before sanitized generation verified.
- Publish durable deletion intent/epoch and sanitized generation selection as one recoverable maintenance protocol. The deletion barrier must be independently recoverable from outside the old generation; a missing or ambiguous barrier blocks automatic recovery, never chooses a potentially deleted generation. No private IDs or data values in this operational marker. Phase IV must establish crash durability and authentication/integrity of this marker. After deletion activation is committed, old generation is **not eligible for automatic rollback**, even if newer generation later fails. Mark cleanup pending, deny training/private display until selected copies cleaned; resume cleanup after crash. Before commitment cancellation may preserve old data with no deletion success claim. If cleanup fails, report pending/failed and retry; if sanitized generation corrupt, recovery requires explicit compatible backup restore with resurrection warning, not silent old fallback. Never claim deletion completed before verifying all app-controlled accessible personal copies and caches cleaned. Physical flash remnants/OS snapshots/external files cannot be guaranteed erased. No universal cryptographic erase claim; evaluate per-generation independent keys and retirement Phase IV; secure_delete/WAL checkpoint/VACUUM only with encrypted provider validation.
- Full reset: separate explicit destructive confirmation and native auth policy; durable reset intent outside data being erased (minimal nonpersonal metadata), stop service, clear DB/sidecars/keys/rollback/staging/cache/receipts/logs/drafts/notifications, restart completes unfinished reset before new onboarding. External files untouched. No auto reset on key loss; no fallback on missing credential.

## Recovery matrix
| Failure | Response |
|---|---|
| Process kill during normal write | recover committed or rolled-back transaction, reconcile operation receipt |
| Full disk / IO | no false confirmation, old committed history intact on healthy storage, release temp safely; retry after fix |
| Key missing/invalid | preserve ciphertext/sidecars, no new key over old store; protected recovery help |
| Corrupt DB/schema mismatch | stop writes and progression; preserve original, integrity diagnostics redacted; use verified backup or approved recovery |
| Unsupported future version | no writes or downgrade, compatible version guidance |
| Migration/restore crash before activation | old valid generation; stage can resume/clean |
| Crash after activation | complete verified new or old allowed rollback; never mixed key/sidecars; deletion exception above |
| Rollback expiry | delete only after verified active generation and policy; never sole copy |
| Reset interrupted | resume reset, no old data exposure |
| No usable backup / damaged hardware | explain limitation, explicit reset only; no promised salvage |
| External backup older than deletion | explicit preview/resurrection warning and replacement, no merge |
No recovery file uploaded. Rollback is not independent backup. RPO ordinary acknowledged commit zero on healthy storage; device loss limited to last independent verified backup; RTO targets unmeasured. Redacted logs 14d/1MiB candidate, staging cleanup after operation/cancel/restart, no personal note/key or external path. Review recovery with synthetic fault injection after permission.


2026-12-01: [FV05 reconciliation](../feasibility/FV05_BACKUP_RESTORE_FEASIBILITY_REVIEW.md) clarifies explicit ordinary rollback only with eligible matching generation, known anchor and floor, no silent restoration below floor. External independent backup may intentionally resurrect logical data only by warned explicit restore with new generation, floor unchanged. Actual durability not verified.

# DEV06.2A WP05/WP07 — Fault injection matrix and bounded trial proposal
2026-12-02; 870ac401bf75d0695a63d97ab090d7e1b9b03b1e. FE009–012, P01–P08, PROPOSED_FEASIBILITY_EXPERIMENT_BOUNDARIES H4/N1, GENERATION_RECOVERY_PROTOCOL. All NOT RUN. Labels local, not new mandatory product test IDs. No executable authority.
## Fault matrix
Use exact approved A0/A2/A4 pre and corresponding A1/A3/A5 post, independent copies. Staged stable intent exists before dispatch. Compare entire tuple at authorized reopen.
| Label | Boundary | Expected evidence | FE |
|---|---|---|---|
| F01 | wrong provider/missing probe | no private read or replacement | 009/010 |
| F02 | wrong/missing key, stock reader | no sentinel, ciphertext preserved, no empty fallback | 010 |
| F03 | corrupt required authenticated page or committed WAL page in isolated copy | no silent corrupted fact; fail closed or verified valid recovery, preserve original | 011 |
| F04 | forced ancillary write/checkpoint/spill | protected artifacts, no sensitive plaintext, effective settings unchanged | 011 |
| F05 | revoked fixture access | pre, locked, zero receipt lookup | 012 |
| F06 | wrong generation/epoch | pre, stale, zero receipt lookup | 012 |
| F07 | death after durable staging before transaction | pre with draft/intent, authoritative reconcile | 012 |
| F08 | failure after actual/components | pre on known rollback | 012 |
| F09 | failure after pointer/status/progress | pre on known rollback | 012 |
| F10 | failure after draft clear/timer | pre on known rollback | 012 |
| F11 | failure after invalidation/revision/receipt/settlement before commit | pre on known rollback | 012 |
| F12 | disk full/I/O failure | pre if rollback proven, otherwise uncertain, pre or post on recovery | 012 |
| F13 | process kill at commit boundary | pre or post, no mixed tuple, no false acknowledgement | 012 |
| F14 | lost reply after commit | post, reconcile/replay original result, no duplicate | 012 |
| F15 | same ID changed intent or stale new ID | unchanged, conflict/stale | 012 |
| F16 | competing intent/busy | at most one effect; exact race WP02, no blind retry | 012 |
| F17 | lock during admitted commit | pre or post; private response concealed; test-only admission | 012/014 |
| F18 | maintenance admission races command | serialized admission; admitted effect complete or rollback, no generation switch | 012/015 |
F03 provider-specific corruption offsets and expected recoverable vs irrecoverable disposition require independent review: arbitrary WAL byte mutation is not necessarily required to fail open if valid rollback/recovery possible. F04 canary absence alone not encryption proof. F08–11 only where command has those changes; fault placement inside transaction independently reviewed. F17/18 supplemental, not native auth or barrier proof. Process death not power-loss durability. No hardware disruption, actual credential reset, restore/delete/rekey/backup or live DB.
## Proposed authorization packet — NOT READY / NOT AUTHORIZED
| Label | Bounded next action | Required entry and separate authority |
|---|---|---|
| T0 | independent paper review WP01–07, digest vectors, exact schema/negative seeds and source gaps | EA-READ/CONTRACT only, named reviewers and custody |
| T1 | approved artifact acquisition and hook-free resolution if separable | separate scoped EA-HOST, exact immutable allowlist/digests/caps, PR12 and applicable EG01/02/03; stop on implicit hooks |
| T2 | author/review isolated test-only harness | explicit source-authoring authority, approved exact oracles/config/schema; no execution |
| T3 | H4 host supplemental FE009–012, one candidate/run | separate EA-HOST execution; reviewed graph/bytes/hooks, eligible EG03, applicable prerequisite evidence |
| T4 | N1 Android then iOS, same oracles, one provider/platform/run | separate EA-NATIVE development build/install, EG04/PR12/14/18, approved device/lab/artifacts |
| T5 | independent result review, candidate disposition | applicable P01–08, original downstream native/backup/resource/security/signed checks and owner selection |
Labels not permissions; H0–H2 owner-assumed/unverified/deferred, no repeat diagnostics. Original prerequisites not waived; absent evidence blocks relevant trial. No automatic provider admission from H4/N1 or approval of this document. No production signing/EA-OPT/CI/IMPLEMENT/RELEASE.
## Proposed limits (not approved or enforced)
Rp0 hard ceiling, no new account/payment/global cache/config/production credentials. One isolated workspace/provider, no parallel execution. <=2h supervised per approved batch; <=20 runs per batch, one fixture session/set/three successful revisions per chain; independent fault copies. Proposed process-tree peak <=512MiB, disposable DB+sidecars <=32MiB for narrow fixture only, not performance budget; measurement method and capacity independently review. Exact download and workspace caps, archive allowlist/origins/digests, lab, toolchain, cleanup and reviewer identity UNSET => acquisition/execution blocked. Runtime egress denied; separate approved allowlist for acquisition only. No forced termination outside disposable process; no real data or production access.
## Stop and evidence
Stop on unknown artifact/graph/hooks, unexpected network/permission, unresolved advisory, untrusted provenance, spend, wrong provider/key accepted, sensitive plaintext, corruption accepted, mixed state or false ack, resource cap, incomplete oracle or reviewer. Preserve encrypted original and minimal redacted evidence; teardown only approved disposable objects, no deletion of sole copy. Record fixture/schema/encoding revision, exact candidate/source/digest and reviewed attestation, effective settings, ABI/build class, FE/F label, expected/observed tuple and result, fault boundary, resources, cost, reviewer and custody. No keys, raw intent digest/private paths or real records in repo.
## Exit
Seven WPs paper-delivered; independent QA/security approval, digest computation, exact physical harness/config, source/advisory revalidation and artifact/graph/lab admission still pending. No SDK tests added/executed; 96 existing declarations pending. 45 contexts/full scope unchanged; H0–H2 deferred, EG01/02 not passed, EG03 not ready, both providers HOLD, P01–08 HOLD; 20 TF/14 EB/10 DD/6 EC/R17 open, 0/950 product checks. No provider acquisition, installation, runtime/DDL/native integration, CI, signing, spend or technical freeze. DEV06.3+ not authorized.

2026-12-02: [Owner approval](CONTROLLED_PARALLEL_OWNER_AUTHORIZATION.md) recorded. Independent review and executable trial pending; no gate waived.

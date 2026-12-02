# Development milestones, dependency boundaries and entry decision
2026-12-02; pinned owner-approved sign-off 11ed96f7fc7f1ba8010ad0bd2e81a2284349d128. Planning only; proposal labels are scheduling identifiers, not new product requirements, test cases or routes. Source authority: Master PRD v0.8, Master System Architecture v1.0 / ARD-008, TF12 owner scope, approved UX01–08. H0–H2 DEFERRED BY OWNER / H0 NOT ADMITTED / H1,H2 NOT AUTHORIZED, NOT RUN. EG01/02 NOT PASSED; EG03 NOT READY; both encrypted providers HOLD. 20 TF,14 EB,10 DD,6 EC,R17 OPEN. 950 planned product checks, zero executed. No production implementation, scaffolding, acquisition, installation, host remediation, feasibility experiment, CI/build/signing, spend or technical freeze authorized. No actual private data. Zero incremental cash budget for this planning task only; future labor, review, devices and distribution feasibility unconfirmed.

## Milestones (evidence-based, no calendar commitment)
| Milestone | Planned scope | Entry / exit condition | Current state |
|---|---|---|---|
| M0 — Provisional design baseline | VS00 documentary portion | UX01–08 and approved Master PRD/architecture; consolidated planning delivered, owner planning review pending | Design approved; plan delivered |
| M1 — Technical entry readiness | VS00 executable-entry portion | Original EG/staged entry, applicable FZ closure, R17 semantic review, separate exact authorized evidence; source/license/reviewer/device/cost verified | BLOCKED / H0–H2 deferred |
| M2 — Protected foundation | VS01–04 | Separate implementation approval after applicable FZ; verified root/store/receipt, backup core and content/gear seams | BLOCKED |
| M3 — Training core | VS05–06 | Reviewed seed/catalog, protected shell, truthful logging, interruption/timer/stop and mode-specific tests | BLOCKED |
| M4 — Full V1 capability | VS07–10 | Adaptive/sport, analytics, eight included slices and protected lifecycle; all Must, no silent deferral | BLOCKED |
| M5 — Integrated synthetic alpha | VS11 | Applicable integration/security/content/native/UX/PB evidence; no real data | BLOCKED |
| M6 — Protected pilot then signed RC/stable | VS12 | Distinct owner pilot, signing and promotion approvals; PIL/REL, G01–10, both OS actual parity, independent reviewers | BLOCKED |
| M7 — Maintenance/sunset | VS13 | Support/update/renewal/incident and data access; G10 remains mandatory before stable | BLOCKED |
Milestone labels M0–M7 are planning stages, not the architecture module IDs M01–M11. No time estimate until host, dependency, device and reviewer feasibility established. Zero incremental cash constraint: use already available authorized resources only. If qualified independent review, iOS distribution/membership or hardware cannot meet budget, HOLD and return to owner; no unpaid availability assumed, no waiver or external spending authorized. Android-first verification is sequencing only, no stable parity waiver.
## Dependency graph and ownership
```mermaid
flowchart TD
 VS00[VS00 planning and gates] --> VS01[VS01 foundation]
 VS01 --> VS02[VS02 protection and safe root]
 VS01 --> VS04[VS04 reviewed content and gear]
 VS02 --> VS03[VS03 backup core]
 VS02 --> VS05[VS05 onboarding and plan]
 VS04 --> VS05
 VS05 --> VS06[VS06 workout]
 VS06 --> VS07[VS07 intelligence and sport]
 VS06 --> VS08[VS08 analytics]
 VS07 --> VS08
 VS06 --> VS09[VS09 included optionals]
 VS07 --> VS09
 VS08 --> VS09
 VS03 --> VS10[VS10 data lifecycle UX]
 VS05 --> VS10
 VS08 --> VS10
 VS09 --> VS11[VS11 integrated synthetic QA]
 VS10 --> VS11
 VS11 --> VS12[VS12 pilot and release]
 VS12 --> VS13[VS13 maintenance]
```
Original WP dependencies also apply, including WP07 early and WP08 reviewer/rights, WP09 after WP08, WP15 after WP04–13 plus included slices. Diagram is not permission to execute.
| Boundary | Allowed dependency | Forbidden shortcut | Future proof |
|---|---|---|---|
| Presentation → application | Scoped immutable VM, explicit command/query, semantic theme | Direct DB/native auth decision, mutation from render/router/timer tick, UI policy | Dependency/boundary and widget/AST tests |
| Application → domain | Pure deterministic rules and validated value objects | Flutter, OS, DB, network in domain; invented safety thresholds | Independent DF/property/decision oracles |
| Application → persistence | Serialized transaction port, one authoritative encrypted generation; stable intent + expected revision + epoch | Multiple writers, optimistic saved, blind retry, plaintext fallback | DBT/FI, receipts, crash/migration/rollback |
| Application → native ports | Narrow scoped proof, key, file picker/lifecycle; opaque request continuity | Fake native prompt, UI auth boolean, key/passphrase logging or reuse | SAT/native physical device evidence |
| Query projection → UI | generation/deletion epoch/source revision/session/request tokens, immutable data | stale mutation authority, deleted cached record, fabricated metric | CAT/AST, independent metric oracle |
| Catalog/content → domain/UI | reviewed exact immutable offline variant/version/role and rights | remote media, unreviewed prescription, arbitrary executable import | manifest/content/rights review, CAT/KB |
| Data lifecycle | bounded authenticated wire, separate proof, exclusive maintenance and recovery barrier | merge, unverified success, silent drop, below-floor rollback, automatic reset | CV-009, DBT/SAT/FI, FV05 |
| Release/supply chain | reviewed immutable dependencies and signed provenance, least privilege | unreviewed hook, real secrets, runtime network, automatic deployment | TF15/16/18, G05/07/08 |
No final library, API, physical schema, encryption provider or signing route selection. Riverpod/go_router candidates only. No product code/commands supplied. 
## Entry conditions and allowed next actions
[A/B/C original gates](../architecture/ARCHITECTURE_EXIT_CRITERIA.md): A design direction accepted; B technical freeze not passed; C implementation permission not granted. No automatic progression. [TF register](../architecture/TECHNICAL_FREEZE_REGISTER.md) controls FZ/PIL/REL. [First-slice checkpoint](../feasibility/FIRST_SLICE_ENTRY_CLOSURE_CHECKPOINT.md) and [proposed authorization](../feasibility/FIRST_SLICE_PROPOSED_AUTHORIZATION_PACKET.md) remain authoritative; later H0–H2 deferral controls timing, no pass. CV001 Argon2id RFC9106, CV002 IETF ChaCha20-Poly1305 RFC8439, no replacement with XChaCha. No diagnostic/resolver/harness or experiment now. Original staged entry rule must be reviewed, no implicit predecessor waiver. 
| Decision group | Open evidence |
|---|---|
| TF01–02 | Actual private host/device, toolchain compatibility/provenance, security/recovery/containment |
| TF03–05 | Encrypted provider (both HOLD), native proof/key, durable barrier/record format |
| TF06–09 | Physical schema, DD domain, exact bounded wire, independent crypto interoperability |
| TF10–13 | State/navigation, reviewed catalog, included optional technical scope, metric oracle |
| TF14–16 | Stress/performance, repository/CI controls, security review standard |
| TF17–20 | Rights/legal, signed device route, R17 semantic trace, reviewer/maintenance capacity |
All 20 rows retain exact gate/owner/evidence in source; selected grouping not new closure requirements. EG01/02 exits not passed, EG03 not ready. Owner may review planning now and select subsequent narrow nonproduction work or maintain deferral; no executable work inferred. Do not repeat host assessment simply to produce documentation. Re-entry requires exact scoped authority and applicable evidence. Independent reviewers not assigned or engaged. 

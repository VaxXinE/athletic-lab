# Unresolved technical decisions and freeze boundaries
All OPEN. Owner direction approvals do not freeze details. Priority labels design blockers, not vulnerabilities. Gate FZ before applicable production implementation, PIL before real data, REL before stable. No executable activity authorized now.
| ID | Decision / conflict | Candidate / required evidence | Owner role | Dependency | Gate |
|---|---|---|---|---|---|
| TF01 | Actual devices/OS/Mac/build route | FS-01 private capability, patch and cost review | Owner/architect | none | FZ |
| TF02 | Flutter/Dart/native build versions | DA01–09 pinned source, ABI/16KiB, licenses and build compatibility | Architect | TF01 | FZ |
| TF03 | Encrypted provider ADR-006 | SQLCipher vs sqlite3mc, actual source/patch, key/wrong key/sidecars/WAL FULL | Data/security | TF02 | FZ |
| TF04 | Native key hierarchy and auth | Scoped proof, credential fallback/OS lock, separate DEK and metadata key | Security | TF01–03 | FZ/PIL |
| TF05 | Durable control and barrier format | Exact record/chain/slot/metadata and reset cleanup, fault evidence | Data/native | TF03/04 | FZ/PIL |
| TF06 | Physical schema and enums | 40 table candidate, ID/FK/constraints/typed unions/checked bounds, draft seq/intent | Data/domain | TF03/07 | FZ |
| TF07 | Domain DD-01–10 | Freshness/comparability, RIR bounds, batch mixed changes, review reset, deload rounding/phase | Domain/qualified reviewer | product policy | FZ/PIL |
| TF08 | Backup wire | 64-byte candidate header, 35 collection allowlist, nested registry/UTF-8/limits, local fields excluded | Data/security | TF06/07 | FZ |
| TF09 | Crypto interoperability | CV-009 independent vectors, both native libs, bounded KDF/AEAD resource and no downgrade | Security | TF02/08 | FZ/PIL |
| TF10 | State/navigation library | Scoped lifecycle proof, protected onboarding/draft recovery, package pin | App/native | TF02/04/06 | FZ |
| TF11 | Catalog/taxonomy/manifest | 79 mapping candidates, concrete profiles, reviewed roles/rights, precise schema and bounds | Content reviewer | TF07/06 | FZ/PIL |
| TF12 | Optional measurement/PR/CSV/editor | Owner scope decision approved (8 included/4 deferred); storage/payload/taxonomy/QA review and technical freeze pending; no core removal | Owner | TF06/08/11 | FZ |
| TF13 | Mathematical metric oracle | Independently verify 29 metrics, adherence pending and unknown, exact rounding | QA/domain | TF07/11 | FZ |
| TF14 | Stress dataset and performance | valid lifecycle fixture, 100k workload interpretation, query indexes/memory/PB evidence | QA/architect | TF03/06/08/13 | FZ/REL |
| TF15 | Repository safeguards and CI | Actual settings/privilege review, owner-approved workflow/runner and secret boundary | Maintainer | TF01/02 | FZ |
| TF16 | Security test standard | Exact immutable MASTG revision/profile/status and internal oracles, independent reviewer | Security QA | TF04/09 | PIL/REL |
| TF17 | Code license/media/legal | Owner explicit license/rights/privacy review, no assumed open source | Owner/rights | TF11 | PIL/REL |
| TF18 | Android/iOS identity and signing | APK/Ad Hoc actual route, stable IDs, expiry/renewal, owner custody | Release | TF01/02/15 | REL |
| TF19 | R17 semantic trace | Review 259 ARQ, 20 RF, 164 product IDs, 116 rules, priority/coverage and implementation mappings | Product/QA | all relevant | FZ |
| TF20 | Reviewer and maintenance capacity | Independent professional/security reviewer, owner cost and support/incident ownership | Owner | none | PIL/REL |
Freeze only affected contracts once evidence and review recorded; no global stack freeze until all applicable FZ decisions resolved. Do not use code to settle open safety policies without explicit approval; no real data in synthetic spikes. References rechecked 2026-12-01: [SQLite WAL](https://www.sqlite.org/wal.html), [MASTG tests](https://mas.owasp.org/MASTG/tests/), [Android verification](https://developer.android.com/developer-verification). No current version pinned, no device evidence.

ARD-008 approved design direction 2026-12-01; all 20 TF entries remain open. [Freeze evidence matrix](../feasibility/FREEZE_EVIDENCE_MATRIX.md) maps scoped experiment evidence and release retests. No freeze closure or executable permission.

EG01 read-only review approved and partial 2026-12-01. [14 planning blockers](../feasibility/EG01_BLOCKER_REGISTER.md); all TF01–20 remain open. No freeze decision, trial permission or implementation.

Controlled Parallel Feasibility option B approved 2026-12-01: EA-CONTRACT for EG02 and existing EA-READ for EG01 only. [Design contract review](../feasibility/EG02_DESIGN_CONTRACT_REVIEW.md) records candidate refinements and six open findings; all TF01–20 and R17 remain open. No technical freeze or executable authority.

TF12: owner selected C for review only; [selective slice proposal](../feasibility/TF12_SELECTIVE_FEATURE_SCOPE.md) awaiting explicit owner scope decision. All TF01–20 and R17 remain open. Scope approval is not technical freeze.

TF12 owner product scope approved: [exact slice decision](../feasibility/TF12_SCOPE_APPROVAL.md). Earlier pending scope note historical; technical TF12 and all TF01–20 remain OPEN. [TF06](../feasibility/EG02_TF06_SCHEMA_REFINEMENT.md) and [TF08](../feasibility/EG02_TF08_WIRE_REFINEMENT.md) refinements candidate only; R17 open. No executable authority.

TF07 domain-first review authorized, [candidate v0.3](../feasibility/EG02_TF07_DOMAIN_GOVERNANCE.md) and [cross-contract reconciliation](../feasibility/EG02_TF07_SCHEMA_WIRE_RECONCILIATION.md) documented; DG01–08 owner/domain/QA review pending. All DD01–10, TF01–20, EC01–06 and R17 OPEN; TF12 product scope unchanged. No technical freeze.

TF07 DG01–08 provisional owner direction approved, [record](../feasibility/TF07_PROVISIONAL_DIRECTION_APPROVAL.md). Exact [domain](../feasibility/EG02_TF07_EXACT_DOMAIN_CONTRACT.md) and [schema/wire](../feasibility/EG02_TF07_EXACT_SCHEMA_WIRE.md) candidates, [R17 focused review](../feasibility/EG02_R17_DOMAIN_SEMANTIC_REVIEW.md) 51 ARQ + 541 oracle references structurally located; no independent review closure. All TF01–20, DD01–10, EC01–06, R17 open; no freeze.


2026-12-01: Integrated candidate review delivered, all TF01–20/DD01–10/EC01–06/R17 remain OPEN; no technical freeze. [Review](../feasibility/EG02_INTEGRATED_REVIEW_CHECKPOINT.md)


2026-12-01: Closure candidate v0.6 and consolidated blocker assessment delivered. All TF01–20/DD01–10/EC01–06/EB01–14/R17 OPEN; no freeze. [Closure review](../feasibility/CONSOLIDATED_BLOCKERS_AND_EXIT_ASSESSMENT.md)


[Controlled readiness checkpoint](../feasibility/CONTROLLED_PARALLEL_READINESS_CHECKPOINT.md) and [reviewer packet](../feasibility/INDEPENDENT_REVIEWER_PREPARATION_PACKET.md) prepared. All TF/DD/EC/EB/R17 OPEN; no independent signoff, executable activity or technical freeze.


2026-12-01: Provisional development topology and residual v0.8 review recorded; TF01/02/06/08/10/18/19 remain open along with all other TF/DD/EC/EB/R17. No technical freeze. [Review](../feasibility/PROVISIONAL_DEVELOPMENT_DIRECTION.md)


2026-12-01: Technical Candidate Consolidation recorded, all TF01–20/DD01–10/EC01–06/EB01–14/R17 remain OPEN; EG01/02 NOT PASSED, no freeze. [Review](../feasibility/TECHNICAL_CANDIDATE_CONSOLIDATION_CHECKPOINT.md)


2026-12-01: Integrated candidate packet TC-D01–08 proposed only; all TF01–20/DD01–10/EC01–06/EB01–14/R17 OPEN. No technical freeze. [Decision review](../feasibility/INTEGRATED_TECHNICAL_CANDIDATE_DECISION_PACKET.md)


2026-12-01: All TC-D01–08 provisional directions owner-approved, no exact technical decision closed. All TF/DD/EC/EB/R17 open, EG03 entry NOT READY. [Readiness review](../feasibility/GATE_EVIDENCE_READINESS_CHECKPOINT.md)


2026-12-01: [FV05 desk review](../feasibility/FV05_BACKUP_RESTORE_FEASIBILITY_REVIEW.md) retains all TF open, no crypto/protocol/schema/provider freeze or runtime evidence; next FV06.


2026-12-01: [FV06 review](../feasibility/FV06_PERFORMANCE_RESOURCE_FEASIBILITY_REVIEW.md) retains TF13/14 open and all other TF/DD/EB/EC/R17 open. No actual evidence or freeze.


2026-12-01: FV07/FV08 review only; TF11/17 content/rights and TF15/16/18 platform evidence pending along with all other TF/DD/EB/EC/R17. [Review](../feasibility/FV08_PLATFORM_FEASIBILITY_REVIEW.md).


2026-12-01: [Final desk-review decision packet](../feasibility/FINAL_DESK_REVIEW_DECISION_PACKET.md) consolidates all20 TF and related evidence. No exact decisions frozen; qualified and independent review and actual evidence remain required. Provisional UX handoff is requirements only, no implementation permission.

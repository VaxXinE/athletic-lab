# DCR-07 — Domain acceptance evidence preparation
2026-12-02; pinned fa0c7a0d3094fe5477ed4a5cf0b25d755f2814c0. IARC Lane B, owner-authorized desk consolidation only. No independent QA, qualified approval, professional engagement, asset creation, physical verification, test execution, runtime change or gate closure. This packet indexes existing obligations; local evidence/queue labels do not create new requirement, test, severity or gate IDs.

## Authority and source baseline
[Authorization](../feasibility/EXECUTION_AUTHORIZATION_REGISTER.md), [IARC lane authorization](IARC_SIMULATOR_RECEIPT_AND_DOMAIN_LANE_AUTHORIZATION.md), [readiness plan](../feasibility/READINESS_AND_EXECUTION_PLAN.md), [gate matrix](../feasibility/GATE_EVIDENCE_READINESS_MATRIX.md), [freeze register](../architecture/TECHNICAL_FREEZE_REGISTER.md), [TF07 direction approval](../feasibility/TF07_PROVISIONAL_DIRECTION_APPROVAL.md), [TF07 exact candidate](../feasibility/EG02_TF07_EXACT_DOMAIN_CONTRACT.md), [TF11](../feasibility/EG02_TF11_EXECUTION_PROFILE_REVIEW.md), [TF13](../feasibility/EG02_TF13_METRIC_ORACLE_RECONCILIATION.md), [R17](../feasibility/R17_INDEPENDENT_QA_PREPARATION.md), [TF12 scope](../feasibility/TF12_SCOPE_APPROVAL.md), [FE specifications](../feasibility/EXPERIMENT_SPECIFICATIONS.md), [release gates](../architecture/RELEASE_QUALITY_GATES.md), [reviewer packet](../feasibility/INDEPENDENT_REVIEWER_PREPARATION_PACKET.md), [evidence templates](../feasibility/EVIDENCE_TEMPLATES.md), [prerequisites](../feasibility/PREREQUISITE_CHECKLIST.md), [consolidated blockers](../feasibility/CONSOLIDATED_BLOCKERS_AND_EXIT_ASSESSMENT.md), [alpha residual risk](IARC_RESIDUAL_RISK_ACCEPTANCE_PACKET.md).
ARD-008 design baseline and TF07 DG01–08 provisional owner directions are approved, not exact technical or numerical safety policy. TF12 17 Must retained, 8 included/4 deferred slices; no optional scope change. Older execution register entries are historical; narrow synthetic alpha authorizations do not authorize new experiments. This turn is documentation only; no EA-CONTENT engagement/asset scope, FE execution, provider admission, build/CI, H0–H2 repeat or spend.
Status vocabulary: DESK = document/source reconciliation; REPORTED = owner-transmitted observation, provenance limitations; PENDING = required reviewer/fact/decision absent; NOT RUN = actual FE evidence absent; HOLD = blocked authority; PASS only exact applicable observed oracle with approved scope and reviewer. Do not aggregate these into percent production readiness.

## Master acceptance evidence matrix
| Existing scope | Available evidence and immutable blob | Missing acceptance evidence | Proposed accountable role / disposition |
|---|---|---|---|
| DCR-01 [seed](DCR_01_SEED_CANDIDATE_LINKAGE.md) | 29efb15aed3c17852fd4b53d9a72695775ac744f; 22/22 rows, 24 distinct strength candidates, 52 seed union | exact enabled profile versions, purpose, guarded alternatives and owner scope | Content/domain + QA; DESK |
| DCR-02 [six pilots](DCR_02_PILOT_PROFILE_EVIDENCE.md) | 88bb593893c00106b488dd98bda4bb1626d5a93e; contextual references, six records | exact claim/profile match, floor press exact reference missing, technique/dose/roles | Qualified reviewer; DESK |
| DCR-03 [equipment](DCR_03_04_EQUIPMENT_DOMAIN_RECONCILIATION.md) | bc7f9aad3df9838084ebbbd38517d6d30e6b0374; synthetic arithmetic and facts checklist | exact physical model/lot/fit/rating basis/condition, verified dynamic suitability, reviewed allocation/bounds | Owner supplies facts; qualified equipment/domain reviewer + QA; DESK |
| DCR-04 [domain](DCR_03_04_EQUIPMENT_DOMAIN_RECONCILIATION.md) | same blob; typed seven-mode gap and metric handoff | exact DG/DD, channel/role/purpose, RIR, epoch/calendar and lifecycle | Domain + data/QA; DESK |
| DCR-05 [worksheets](DCR_05_QUALIFIED_CONTENT_REVIEW_WORKSHEETS.md) | 30aae9a78f7e14be5f2d54f4f0025908d220cbb0; six blank reviewer returns | qualified dispositions per exact profile, rights and reviewed digests | Content/rights; DESK |
| DCR-06 [catalog](DCR_06_CATALOG_REVIEW_PREPARATION.md) | efacfca618bcbe9ec83d3d685bec97fd44609bb2; 79 rows,109 edges,52 seed, Q1–4=6/4/44/25 | approved roles, cues, exact profile/edge closure, all required media | Content/domain/rights + QA; DESK |
| [MET01–29](DCR_DOMAIN_QA_MET01_29_ACCEPTANCE_MATRIX.md) | a9f4b305f3d4dc536e606d1006dc09053b9418a3; 29 paper rows,9 arithmetic/9 limited structural/11 not established in inspected source | independent expected outputs, exact bounds, executable evidence only after permission | Independent QA/domain; DESK |
| TF07 | DG01–08 direction approved; exact candidate contract | qualified safety decision and DD01–10 exact semantics; rejected policy returned to owner | Domain/owner/QA; OPEN |
| TF11 | 79 candidates,54 families,45 patterns; six pilots | versioned identity, reviewed role/edge/profile, schema/rights and trusted manifest | Content/data/rights/QA; OPEN |
| TF13 | 29 paper oracles | independent exact definitions, units/context/coverage, rounding and lifecycle | Independent QA/domain; OPEN |
| R17/TF19 | existing 259 ARQ/164 product/116 rules/20 groups/14 supplemental analyst scope | independent per-clause adequacy, conflicts/priority and implementation mappings; not count-based | Independent product/QA + owner; OPEN |
| FE-021 | 29 paper oracles and common P/N/B/C/D/O/R axes | independent exact oracle, reviewed boundary fixtures/lifecycle/coverage, authorized execution evidence under FV06 | Independent QA; NOT RUN |
| FE-025 | six pilot worksheets and 79 queue rows | actual qualified exact variant/profile/cue/role/safety/edge acceptance or return | Qualified exercise/content reviewer; NOT RUN |
| FE-026 | rights/alt/fallback/format plan | actual item rights/provenance, reviewed frames, static offline accessible safe render | Rights/content/accessibility; NOT RUN |
| FE-027 | illustrative 14–22 pilot frames, 2.1–3.3MB at hypothetical150kB | actual encoded bytes/decoded dimensions and clarity both platforms, documented extrapolation | QA/content; NOT RUN |
| FE-028 | candidate identity/manifest and structural coverage | reviewed manifest identity/version/hash/retirement/quarantine/seed gaps; no 60-reviewed claim from six | Content/data/QA; NOT RUN |
| G03 | zero release-reviewed; candidate count only | >=60 reviewed distinct variants incl all enabled seed/regressions, rights, all safety boundaries, engine >=90% lines | Qualified professional + domain QA; UNVERIFIED |
All blobs read at pinned revision; blob identity is document provenance, not independent approval or reviewed asset digest.

## Trace routing (all MET IDs; use full row-level matrix for exact cases)
| Metric IDs | Required evidence link | Dependency / reviewer |
|---|---|---|
| MET01,02,03,04,05 | resistance purpose, logical sets and channels, partial side, exact arithmetic | TF07/11, DCR-01/03/04/06, domain + QA |
| MET06,07,08 | support/grip, sided duration, carry context | TF11, DCR-03/05/06, content/domain + QA |
| MET09,10,11,12 | comparable profile/context, exact ratios, DG02 RIR union | TF07/11/13, DCR-04/05, domain + QA |
| MET13 | occurrence lineage, pending close, local calendar | TF07/13, R17, product/data + QA |
| MET14,15,16 | historical taxonomy and distinct role/pattern counts | TF11/13, DCR-05/06, content + QA |
| MET17 | comparable observed PR, asymmetric order | TF11/12/13, domain + QA |
| MET18 | optional manual body mass, method/context | TF12/13, data + QA |
| MET19,20 | effective revisions, cursor, frozen target and actual disposition | TF06/07/13, R17, data + QA |
| MET21,22,23,24,25 | effective sport events, provenance, exact AU and contacts | TF07/13, domain + QA |
| MET26,27,28 | airborne vs rehearsal, categorical readiness, match-window domain authority | TF07/11/13, DCR-05/06, sport/domain + QA |
| MET29 | manual jump method/type/setup/context | TF11/12/13, sport/domain + QA |
R17 legacy FR-031–050/DATA-001–015 (TC002/003/006, DT009, LT004–007, AT005/006/014); FR-051–059 (DT039/040, AT007); FR-072–085 (TC022, DT003/012/064, PT032, AT009); FR-060–071 (TC011, DT041/043/046/049, AT008); NFR001–018 (TC023/PT017/AT017) as existing QA packet navigation, not atomic review completion. Preserve FE022–024 performance/protected dependencies and TF14 workload distinction; no execution here. FE025–028 retain CAT001–009/041/043–057/107/113, KB001–022/KBR001–016 as FV07 trace. TF06/08 typed storage/wire, TF12 optional technical scope and TF17 rights not resolved by this packet.

## Dependency graph (evidence relationships, not new authorization order)
```mermaid
flowchart TD
 A[Approved design and provisional directions] --> B[DCR desk packets]
 B --> C[Physical facts and qualified domain review]
 B --> D[Independent oracle preparation]
 C --> E[Exact profiles roles guards and policy decisions]
 E --> D
 E --> F[FE025 qualified content disposition]
 D --> G[FE021 authorized independent fixture evidence]
 F --> H[FE026 actual rights and reviewed media]
 H --> I[FE027 sample measurement]
 F --> J[FE028 manifest and seed gap review]
 H --> J
 G --> K[Applicable independent gate review]
 I --> K
 J --> K
 K --> L[Separate owner decision]
```
This graph is conceptual and allows iterative review: unresolved DD/profile choices return to owner, update digest and re-review affected oracle. FE021 actual execution under FV06 entry FV03/05, EG04, PR21 and exact independent fixtures; FE025–028 actual FV07 under EG05, PR16/22/28 and explicit EA-CONTENT where applicable. FE028 candidate manifest/gap review can precede actual media; final G03 is separate. Physical evidence and independent paper review may proceed in parallel within separately approved scope; no assumption every dependency must wait for all79. Existing freeze/implementation/pilot/release gates remain distinct.

## Blocker register (existing identifiers; grouped only)
| Existing blocker/risk | Remaining evidence / next bounded action | Owner role / status |
|---|---|---|
| B4 (IARC equipment), RR05, DD05 | manufacturer exact model/specification, rating basis, dimensions/lot/count/condition and verified support/dynamic suitability; allocation review | Owner facts + qualified equipment/domain + QA; OPEN |
| B5, RR05, TF07/DD01–10 | DG01 readiness/date/epoch, DG02 RIR, DG03 mixed axis, DG04 budget, DG05 interruption, DG06 deload, DG07 phase roster, DG08 reason registry; qualified decision and QA | Domain/owner/QA; OPEN |
| RR04, TF11 | exact profiles/purpose/roles, claim evidence, graph and seed coverage, historical identity | Qualified content/domain + data; OPEN |
| TF13, FE021 | all29 independent oracle dispositions, bounds, unknown, partial, PR/adherence, correction/deletion | Independent QA; OPEN/NOT RUN |
| TF19/R17, PR27, EB14 | independent clause-level trace adequacy and conflicts; schema/wire and exact semantics | Product/QA + owner/data; OPEN |
| EB03, PR16, TF20 | actual qualified and independent reviewer availability/competency/conflict declaration; resource scope | Owner; OPEN |
| PR22/28, TF17, EB13 | separate content permission, item rights/license/consent, owner code license and sanitized repo evidence | Owner/rights/maintainer; OPEN |
| EB12, PR21, TF14 | physical platform proof, valid workloads, measured device/resource evidence | Native/QA; OPEN, outside current execution scope |
| TF06/08, RR08 | exact channel/storage/wire, revision/deletion/restore and durable provider evidence | Data/security; OPEN/HOLD |
| RR01–03 | tested-copy provenance, independent walkthrough observations and bounded owner acceptance | Independent alpha QA/owner; OPEN |
| RR06–12 (except above specific rows) | protected provider/native, durability, product gaps, security, performance, acceptance evidence | Applicable original owners; existing status preserved |
B4/B5 names here refer to IARC/CP domain handoff, not STRIDE trust boundaries. No new severity labels; no automatic blocker closure. Remaining 20 TF/14 EB/10 DD/6 EC/R17 all open; EG01/02 not passed, EG03 not ready. Both providers/P01–08 HOLD, H0–H2 deferred. G01–10 unverified.

## Reviewer responsibility (proposed roles, no assignments or contacts)
| Role | Responsibility | Cannot approve |
|---|---|---|
| Product owner | authorize exact scope/resources, provide redacted equipment facts, resolve product conflicts and permissible residual risks | independent QA, professional safety by ownership alone |
| Qualified exercise/domain professional | adult beginner resistance and recreational volleyball competence; exact DG/DD and safety/technique/dose/role applicability | unsupported clinical claims, rights or runtime evidence |
| Content/technical reviewer | exact profile identity, anatomy taxonomy, channels, edge guards, bilingual cues and per-frame technical accuracy | own authored evidence as independent; automatic eligibility |
| Rights/accessibility reviewer | item license/consent/adaptation/credits, every frame and alt, actual offline accessibility within scope | clinical/safety approval or rights from public access |
| Independent QA | derive expected outputs independently of author/implementation; R17 clause trace, MET all axes, later observed evidence | substitute paper counts for passes or waive safety |
| Data/security/native reviewer | schema/wire, scope/ownership, deletion/restore, provenance, protected/device controls | approval from fixture or simulator alone |
| Maintainer/release | source/build/license/provenance, artifact identity and gate packet | release without separate authorization and all gates |
No reviewer hired/contacted; credentials and independence not verified. One person may cover multiple roles only if qualified, conflict-free and independently permitted; no self-approval. Assistant is analyst, not independent reviewer.

## Evidence collection protocol and blank return
1. Pin exact source SHA and applicable record/profile/taxonomy/policy/metric/oracle/asset versions; identify requirement/FE/TF/R17 clause and current authority. Keep source copy verification separate from SHA assertion.
2. Collect only authorized facts: equipment model/spec source, unit/method/uncertainty, condition and applicability; no trial, forced test or inferred rating. For content use DCR-05 common blank return per exact profile; per-claim source page/scope/limitations; each guarded edge and frame. For QA derive independent expected outputs before comparing implementation. Separate design disposition from executable result.
3. Record reviewer role, competency/independence and conflict status privately, date, scope, actual observation or cited rationale, decision and limitations; distinguish accept-for-design/revise/hold/reject/conflict/explicit scoped N/A from PASS/FAIL/NOT RUN. No fabricated evidence reference. Actual execution only under separately recorded authorization with fixture digest, environment/build, procedure, raw result and failure details per EVIDENCE_TEMPLATES.
4. Verify identity/digest and applicability, record disagreement/defect and return to appropriate authority. Material change reopens affected decisions and rerun obligations; never transfer approval to another profile or artifact without impact review. Keep historical facts readable, no unreviewed prescription.
5. Restricted raw evidence custody per PR24; publish only sanitized generic summary and approved nonpersonal hashes. No serial/UDID/IMEI, personal health/training data, credentials, machine paths, private reviewer contact/consent docs or secret digests. No upload of raw evidence without permission; retention/deletion and access scope reviewed.
6. Reconcile missing/blocked/N/A rows explicitly, no counts as approval. Stop and escalate unsupported safety, scope violation, real-data exposure, rights conflict, stale or inconsistent evidence; hold affected action. Owner accepts only permissible residuals after independent review, never mandatory safety/privacy/integrity waiver.

Blank return (repeat for each applicable requirement/profile/metric/asset): evidence ref (blank); source SHA/copy/digest; existing requirement and clause; scope/authorization; reviewer role/qualification/independence/conflict; exact input/context/provenance; expected and actual observation (NOT RUN if absent); disposition/reason; limitation; required correction/re-review; private custody ref if available; reviewer date; owner decision if applicable. All blank/pending. No test ID or evidence ID fabricated.

## Closure criteria and decision boundaries
- DCR-07 desk delivery: pinned evidence inventory, all DCR01–06 +29 MET trace, FE021/025–028 status, dependencies, blockers, roles and return protocol. This is document readiness only.
- DCR-08 proposed desk checkpoint may record readiness/defer and explicit next evidence needs; cannot close substantive Lane B acceptance while B4/B5, qualified/independent evidence and exact contracts remain unresolved.
- Substantive domain/content acceptance requires applicable verified physical facts, qualified domain/content dispositions tied to exact profiles/claims/edges and reviewed policy; independent metric/R17 adequacy and authorized actual evidence as required; rights/media/manifest and device proof for applicable gates; no unresolved blocking safety/mandatory requirement. Separate owner decision and gate owners determine exact acceptance; no silent Must waiver. G03 release >=60 distinct reviewed variants including every enabled seed/regression, rights, all safety cases, engine >=90% line coverage; not satisfied by six pilots or 79 draft rows. No profile-count inflation.
- Alpha separate: owner-reported 157/157 clean analyzer and 9/9 walkthrough positive; simulator receipt references 6dda8e56dfac5ee4d7bebdbe4b1a08ac6cff76b6, observations not recorded, independence/OS/screen-reader/timing and exact tested-copy proof absent. RR01–03 remain pending; bounded alpha DEFERRED absent independent evidence and explicit owner acceptance. RR04–12 limitations not waived. Protected HOLD is denial behavior, not operation success.
- No technical freeze, implementation, native/provider, release or product acceptance promotion. 0/950 product checks unchanged; 0/60 release-reviewed; FE021/025–028 NOT RUN. DCR-07 preparation complete only. Recommendation: obtain owner-authorized reviewer availability/physical fact intake and independent paper dispositions, or DCR-08 desk defer packet; no automatic execution or professional engagement.

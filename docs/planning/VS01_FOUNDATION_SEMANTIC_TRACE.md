# VS01 foundation semantic trace — focused analyst review
2026-12-02; d5c41de26f74308aa243fd12808649f57b24a3b6. [AF](../architecture/FOUNDATION.md), [AFT](../qa/ARCHITECTURE_FOUNDATION_ACCEPTANCE.md), [atomic trace](../architecture/MASTER_ATOMIC_TRACEABILITY_MATRIX.md), [prior R17 product](../feasibility/EG02_R17_PRODUCT_RECONCILIATION.md), [prior R17 rules](../feasibility/EG02_R17_RULE_RECONCILIATION.md). H0–H2 DEFERRED BY OWNER; H0 NOT ADMITTED, H1/H2 NOT AUTHORIZED/NOT RUN. EG01/02 NOT PASSED; EG03 NOT READY; both providers HOLD. All 20 TF,14 EB,10 DD,6 EC,R17 OPEN; 950 planned product checks, zero executed. No host diagnostics, acquisition/install, resolver, feasibility experiments, scaffolding/production code, CI/build/signing/admin changes, spend or technical freeze.
## All foundation AF/AFT obligations
20 one-to-one source pairs read; classify relevance and residual, not independent acceptance.
| AF | Requirement | AFT | Existing oracle | Applicability | Analyst residual |
|---|---|---|---|---|---|
| AF-001 | Single local modular application; no runtime external service | AFT-001 | Review component graph and later signed app traffic; no network adapter or remote dependencies | Direct boundary; runtime later | Topology review cannot prove signed zero-egress; no runtime network adapter. |
| AF-002 | Shared pure Dart domain with platform-independent policy inputs | AFT-002 | Run same fixtures with same explicit context on both platforms; outputs identical | Direct WP05 | Canonical unordered facts vs observed chronology; explicit input/time/version and independent deterministic oracle. |
| AF-003 | Enforce dependency direction and feature ownership | AFT-003 | Architecture import graph contains no prohibited edges or cycles; domain imports no Flutter/DB/OS | Direct WP04/05 | All prohibited imports/cycles checked when code exists; no actual import graph. |
| AF-004 | Composition-root injection; no service locator in domain | AFT-004 | Replace ports with fakes without framework bootstrap | Direct WP04/05 | One composition root; consuming ports; fake injection without framework bootstrap. |
| AF-005 | View state distinct from committed facts | AFT-005 | Draft edit/cancel never produces actual; UI only acknowledges commit | Seam now, UI/store later | Unsaved buffer, durable draft and effective actual distinct; concealment and persistence evidence later. |
| AF-006 | Single authoritative writer and unit of work | AFT-006 | Double confirm and interruption produce one committed set with correct revision | Seam now, WP06/10 later | One writer and immutable intent; pure types do not prove atomic durability or replay. |
| AF-007 | Explicit version/revision checked command envelope | AFT-007 | Replay stale acceptance; reject/review, never auto-apply | Direct vocabulary, behavior later | Expected generation/epoch/revision, kind/owner and intent equality; gear-only stale example not exhaustive. |
| AF-008 | Safety and approval checked in service/domain boundary | AFT-008 | Invoke command outside UI with unsafe target; refuse prescription while factual log allowed | Policy boundary, qualified review later | Unsafe prescription denied outside UI; factual actual distinct; no unresolved thresholds encoded in kernel. |
| AF-009 | Encrypted native store; provider verification in release | AFT-009 | Wrong key/plain SQLite/provider mismatch fail closed; no assert-only gate | TF03 prerequisite, WP06 later | Both providers HOLD; fail-closed and wrong-key/sidecar evidence required. |
| AF-010 | Native capability adapters with typed errors and least privilege | AFT-010 | Missing credential, denied permission, canceled picker handled without bypass | TF04 prerequisite, WP06/09 later | Opaque native proof, typed failures, no generic bool; physical evidence later. |
| AF-011 | Separate device and portable key domains | AFT-011 | Cross-platform logical restore succeeds without device key; wrong passphrase fails | Downstream WP07 | Device and portable key domains separate; no crypto implementation in VS01. |
| AF-012 | Maintenance mode blocks concurrent mutations and preserves generations | AFT-012 | Kill during restore and concurrent set request; old/new complete recovery | Downstream WP06/07 | Exclusive maintenance and recoverable generation; fault evidence later. |
| AF-013 | Compute off UI thread where measured; bounded worker messages | AFT-013 | Benchmark UI responsiveness, memory and cancellation on reference devices | Downstream integration | Bounded worker, actual performance; no premature isolates. |
| AF-014 | Consistent snapshots and rebuildable analytics | AFT-014 | Correction invalidates projection; export contains one revision | Downstream WP06/12 | Consistent snapshots and versioned invalidation; no mutation by projections. |
| AF-015 | Reviewed bundled data and no executable policy import | AFT-015 | Draft/unknown media or variant does not enter prescription; historical read preserved | Downstream WP08/11 | Reviewed variant/version and no executable policy; exact mode/profile registry still needed. |
| AF-016 | Stable canonical units, IDs, explicit unknown and local time | AFT-016 | Roundtrip gram, side, partial and timezone fixtures without coercion | Direct WP05 | Canonical IDs, units, unknown and local time; exact checked bounds, DST and revision scope unresolved. |
| AF-017 | Platform parity and honest capability negotiation | AFT-017 | Report actual support; no false iOS export or notification guarantee | TF01/02 entry; stable later | Actual supported platform; simulator is supplemental. |
| AF-018 | No dependency admitted without pinned source/license/native provenance review | AFT-018 | Inspect exact versions, transitive lock, native binaries and source scripts before selection | Direct WP04 entry | Exact SDK/graph/license/hooks/native artifacts/patch evidence before admission. |
| AF-019 | Requirements refinement preserves legacy group semantics | AFT-019 | Each derived ID maps to a group and test oracle; no invented old individual definitions | Direct TF19/R17 | Full per-clause semantic/priority/oracle adequacy and independent review; counts insufficient. |
| AF-020 | Explicit architecture and feasibility gates before implementation | AFT-020 | No source scaffold or spike without authority; unresolved risks gate later approval | Hard gate | Design approval not code/spike/CI permission; applicable FZ and explicit authority. |
## Selected atomic requirement and planned oracle wording
| ARQ | Requirement | Case | Actual source stimulus / expected evidence |
|---|---|---|---|
| ARQ-015 | Separate mode-specific targets and actuals | DF-015 | Bilateral 5000g each x12 → 120 kg-reps; target unchanged |
| ARQ-016 | Partial side and skipped states distinct | DF-016 | Left complete, right missing → Partial; no complete paired set |
| ARQ-017 | Atomic idempotent confirmation | DF-017 | Retry same operation after lost reply → One actual, progress/timer/revision committed together |
| ARQ-017 | Atomic idempotent confirmation | DF-078 | Same operation ID, different payload → Conflict, no second commit |
| ARQ-036 | Pure deterministic engine with explicit context/version | DF-036 | Reorder identical canonical input facts → Same decision and reason order |
| ARQ-045 | Bind proposal to policy/catalog/dependency revision | DF-045 | Gear revision changes → Stale proposal, fresh review |
| ARQ-055 | No executable policy import or self-rewrite; local only | DF-055 | Authenticated backup with executable policy → Reject; bundled policy unchanged |
| ARQ-057 | Prefill draft only | DF-057 | Cancel prefilled set → No committed actual |
| ARQ-059 | Stable logical IDs, typed canonical units and state | DBT-002 | Stable logical IDs, typed canonical units and state → Roundtrip ID/gram/unknown unchanged; invalid union rejected |
| ARQ-062 | Atomic confirm actual, timer, revision and receipt | DBT-005 | Atomic confirm actual, timer, revision and receipt → Kill at boundaries yields zero or one committed effect |
| ARQ-062 | Atomic confirm actual, timer, revision and receipt | DBT-037 | Commit succeeded, response lost, same command retried → Same receipt, one effect |
| ARQ-062 | Atomic confirm actual, timer, revision and receipt | DBT-038 | Same operation sent twice before first reply → Serialized; one set |
| ARQ-063 | Partial/draft/skip independent states | DBT-006 | Partial/draft/skip independent states → Only both sides complete paired count; draft never evidence |
| ARQ-065 | Enforce FK, uniqueness, typed and semantic invariants | DBT-008 | Enforce FK, uniqueness, typed and semantic invariants → Orphan, duplicate current and mismatched owner rejected |
| ARQ-065 | Enforce FK, uniqueness, typed and semantic invariants | DBT-039 | FK disabled on newly opened connection → Startup refuses writer until verified |
| ARQ-065 | Enforce FK, uniqueness, typed and semantic invariants | DBT-040 | Unknown required state with numeric zero → Reject inconsistent union |
| ARQ-065 | Enforce FK, uniqueness, typed and semantic invariants | DBT-041 | Two active/paused sessions attempted → Reject duplicate active |
| ARQ-065 | Enforce FK, uniqueness, typed and semantic invariants | DBT-042 | Two current actual revisions attempted → Reject duplicate current |
| ARQ-092 | Generation-scoped operation identity and intent binding | DBT-035 | Generation-scoped operation identity and intent binding → Same ID same intent replay; different intent conflict; old generation rejected |
| ARQ-092 | Generation-scoped operation identity and intent binding | DBT-070 | Same operation ID different payload → Conflict; no mutation |
| ARQ-092 | Generation-scoped operation identity and intent binding | DBT-071 | Receipt purged during deletion then old retry → Reject stale deletion epoch/generation before receipt lookup; no resurrection |
| ARQ-126 | Clear private route stacks and view state on lock or generation change | AST-005 | Clear private route stacks and view state on lock or generation change → Offscreen branch/overlay cannot reveal old data |
| ARQ-126 | Clear private route stacks and view state on lock or generation change | AST-052 | Lock with hidden tab chart mounted → Destroy private scope, no flash after unlock |
| ARQ-133 | Distinct queued/committed/uncertain outcomes | AST-012 | Distinct queued/committed/uncertain outcomes → Lost reply reconciled, no duplicate |
| ARQ-133 | Distinct queued/committed/uncertain outcomes | AST-060 | Commit succeeded then process killed → Existing receipt reconciled after auth |
| ARQ-133 | Distinct queued/committed/uncertain outcomes | AST-061 | Known rollback vs ambiguous disk error → Different recovery result; no automatic new ID |
| ARQ-143 | Serialize writes, admission checks, bounded queues | AST-022 | Serialize writes, admission checks, bounded queues → Double tap/maintenance race one committed effect or typed busy |
| ARQ-143 | Serialize writes, admission checks, bounded queues | AST-071 | Double confirm concurrent with maintenance → Admission serialized; one commit or denied |
| ARQ-144 | Durable draft acknowledgement distinct from unsaved input | AST-023 | Durable draft acknowledgement distinct from unsaved input → Kill recovers acknowledged draft only; no lifecycle guarantee |
| ARQ-144 | Durable draft acknowledgement distinct from unsaved input | AST-072 | OS kills without pause callback → Only durable drafts recovered |
| ARQ-153 | Pure policy evaluation separate from UI commands | AST-032 | Pure policy evaluation separate from UI commands → No widget/provider safety calculation |
| ARQ-153 | Pure policy evaluation separate from UI commands | AST-084 | Direct command bypass UI → Domain safety still enforced |
| ARQ-161 | View model/use case ownership and typed errors | AST-040 | View model/use case ownership and typed errors → Dependency inspection and fake-port unit design; no direct SQL |
| ARQ-161 | View model/use case ownership and typed errors | AST-093 | View model uses fake repository via direct SQL → Architecture check rejects boundary |
| ARQ-210 | Master verification registry and execution records | RAT-001 | Master verification registry and execution records → Preserve 839 old IDs; case/version/result evidence, planned not passed |
| ARQ-210 | Master verification registry and execution records | RAT-041 | Historical case overlap → Retain IDs and map duplicates; no count-based sufficiency |
| ARQ-211 | Pure deterministic and decision table tests | RAT-002 | Pure deterministic and decision table tests → Same canonical input gives same ordered outcome on both platforms |
| ARQ-211 | Pure deterministic and decision table tests | RAT-042 | Permutation of semantically unordered inputs → Same canonical output |
| ARQ-227 | Zero runtime network and offline parity verification | RAT-018 | Zero runtime network and offline parity verification → Static/dynamic attributed egress, airplane mode |
| ARQ-227 | Zero runtime network and offline parity verification | RAT-069 | Airplane mode passes but connected DNS egress → Fail F17 |
| ARQ-227 | Zero runtime network and offline parity verification | RAT-070 | User-selected cloud provider traffic → Attribute separately, warn; no app-originated upload |
| ARQ-228 | Actual Android/iOS physical device matrix | RAT-019 | Actual Android/iOS physical device matrix → Min/current/owner device capabilities; emulator supplemental |
| ARQ-228 | Actual Android/iOS physical device matrix | RAT-071 | Simulator pass only → Physical gate not passed |
| ARQ-228 | Actual Android/iOS physical device matrix | RAT-072 | 16KiB native library fails alignment/runtime → Block affected support/release |
| ARQ-231 | Dependency admission and transitive artifact inventory | RAT-022 | Dependency admission and transitive artifact inventory → Review origin/license/scripts/patch/ABI before execution |
| ARQ-231 | Dependency admission and transitive artifact inventory | RAT-076 | Native build hook downloads unreviewed binary → Block admission |
| ARQ-231 | Dependency admission and transitive artifact inventory | RAT-077 | License unknown → Block distribution until review |
| ARQ-233 | Untrusted PR isolation and least privilege | RAT-024 | Untrusted PR isolation and least privilege → No secrets/writes or trusted artifact promotion |
| ARQ-233 | Untrusted PR isolation and least privilege | RAT-079 | Fork PR artifact reused by signing → Reject untrusted provenance |
| ARQ-233 | Untrusted PR isolation and least privilege | RAT-080 | PR metadata interpolated as script → Reject workflow design |
| ARQ-234 | Pinned CI inputs and controlled clean build | RAT-025 | Pinned CI inputs and controlled clean build → Action SHAs/toolchain/lock/checksum review |
| ARQ-234 | Pinned CI inputs and controlled clean build | RAT-081 | Mutable action tag only → Not admitted |
| ARQ-243 | Repository governance and admin authorization | RAT-034 | Repository governance and admin authorization → Verify actual rules/settings; no unauthorized change |
| ARQ-243 | Repository governance and admin authorization | RAT-093 | No ruleset observed, legacy protection unknown → Verify before claiming status; admin changes separately approved |
| ARQ-247 | Regression/change impact and evidence invalidation | RAT-038 | Regression/change impact and evidence invalidation → Changed artifact triggers required retest |
| ARQ-247 | Regression/change impact and evidence invalidation | RAT-097 | Fix changes catalog/policy digest → Re-review and impacted regression |
| ARQ-248 | Independent review and residual scope | RAT-039 | Independent review and residual scope → No unsupported MASVS/SLSA certification |
| ARQ-248 | Independent review and residual scope | RAT-098 | MASTG mapping only or SBOM generated → No compliance or SLSA level claim |
| ARQ-249 | Separate design, feasibility, implementation and release permission | RAT-040 | Separate design, feasibility, implementation and release permission → No code/CI/build until explicitly authorized |
| ARQ-249 | Separate design, feasibility, implementation and release permission | RAT-099 | User approved ARD but no executable permission → Docs only, no workflow/build/test run |
| ARQ-250 | Keep language/theme/accessibility preferences usable without changing domain policy | XAT-001 | Display setting changed with canonical mass and safety policy unchanged → Only presentation changes |
| ARQ-251 | Local draft intent identity and sequence never enter portable payload; restore only validated review-only draft facts | XAT-002 | Draft saved with operation identity and local seq → Export contains no command namespace or local seq |
| ARQ-251 | Local draft intent identity and sequence never enter portable payload; restore only validated review-only draft facts | XAT-003 | Restore draft with old base revision → Review-only; no replay or automatic confirm |
| ARQ-253 | Freeze explicit portable field allowlist independently from physical columns; reject local security/command metadata | XAT-005 | Authenticated payload includes native handle or unknown local field → Reject before activation; no live change |
| ARQ-256 | Separate evidence count category from freshness/context eligibility; unresolved tolerance holds escalation | XAT-008 | Two comparable records but freshness unknown → No positive progression; D count alone not eligibility |
| ARQ-259 | Require explicit owner-approved design exit and separate execution permission, no unresolved technical contract silently frozen | XAT-011 | Architecture approval only, no spike permission → No executable experiment or implementation |
| ARQ-259 | Require explicit owner-approved design exit and separate execution permission, no unresolved technical contract silently frozen | XAT-012 | All doc checks pass but provider/wire unresolved → Design review ready only; technical freeze and real-data gates blocked |
## Eight focused semantic findings
| Concern | Trace | Existing oracle scope and residual | Proposed review within original case obligations |
|---|---|---|---|
| Identity and numeric state | AF-016; ARQ-059/065; DBT-002/040 | Roundtrip ID/gram/unknown and invalid union rejection cover examples, not final type-specific bounds, canonical ID, overflow or local day. | Reviewed kind/owner and exact bounds, checked intermediate arithmetic, min/max/outside and invalid union/timezone examples within existing oracles. |
| Mode-aware facts | ARQ-015/016/063; DF-015/016, DBT-006 | One bilateral load×reps example, missing side partial and draft-not-evidence do not prove all reviewed channel/purpose unions. TD-006 navigation to optional ARQ-021 cannot replace mandatory canonical field semantics. | Exact TF06/07/11 registry; all approved modes, partial/skip/N/A, no fictitious values. |
| Determinism | ARQ-036/211; DF-036, RAT-002/042 | Permutation of semantically unordered inputs is not arbitrary reordering of observed chronology. | Separate eval/observation/commit time; canonical ordering, ties, explicit versions and independent expected outcomes. |
| Stale identity and replay | ARQ-045/092; DF-045, DBT-035/070/071 | Gear stale, changed payload conflict and old epoch rejection are sound examples, not all dependency or crash timing cases. | Generation/epoch + kind/owner/revision, immutable intent; no old receipt resurrection. Pure types cannot establish durability. |
| Draft and portable authority | ARQ-057/144/251/253; DF-057, AST-023/072, XAT-002/003/005 | Canceled prefill not actual; durable draft only on kill; portable excludes local intent/seq/native handles; restore review-only. | Separate portable facts/local authority; EC02 high-water and confirm intent unresolved, no generic serialization or fake receipt. |
| Layer ownership and typed errors | AF-003/004; ARQ-161/153; AST-040/093/032/084 | Fake ports/no direct SQL and direct-command safety show necessary examples, not all forbidden imports or exhaustive error unions. | Keep AFT-003/004, inspect graph when authorized, reconcile conceptual and precise UC/native/recovery errors; no bool/string flattening. |
| Repository and admission | ARQ-231/233/234/243; RAT-022/076/077/024/079/080/025/081/034/093 | Unreviewed hook, mutable tag, privileged PR and unknown repo protection require actual evidence. Docs push proves none. | Sanitized actual rules/legacy protection/bypass and license, exact locked graph/artifact review; no admin changes inferred. |
| Authority and semantic adequacy | ARQ-210/247/248/249/259; RAT-001/041/038/097/039/098/040/099; XAT-011/012 | Case overlap preserved; changed digest retest; docs passing does not freeze unresolved provider/wire; no false compliance. | Independent full R17 review, applicable FZ + separate permission. No new test ID or count inflation. |
Proposals are review questions and future original-oracle parameter strengthening, not new case IDs or adopted technical details. Selected shorthand in findings denotes original IDs. All 34 selected ARQ and 67 explicit oracle references resolved in five QA sources; 20 AFT match AF, all 259 ARQ source rows retained. Exact R17 adequacy across 259 ARQ/20 RF/164 product/116 rules remains independent work; no count-only closure, no product tests. Nine explicitly named TF dependency closure (TF19 all relevant open-ended). 

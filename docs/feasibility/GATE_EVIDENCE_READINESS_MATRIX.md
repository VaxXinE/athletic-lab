# Gate evidence and prerequisite readiness matrix v0.1
2026-12-01; baseline c9c893d13b7c2af5032e2389fad1b289a61038b1. Owner approved TC-D01–08 provisional directions, continued EA-READ/EA-CONTRACT and documentation push only. This matrix reconciles all existing PR01–28, EB01–14, TF01–20 and FE-001–032; does not create new obligations or close gates. Evidence = exact source, independently reviewed oracle, actual observed result or explicit authorization as applicable. D = documented decision/policy only, P = pending/partial, NOT RUN = executable evidence absent, not permission. Private prerequisite facts deliberately not published. No new source/advisory verification, dependency acquisition, runtime tests or measured results in this review.
## PR01–28: entry evidence
| Existing ID | Prerequisite | Current status | Available evidence (public generic) | Exact remaining evidence / decision | Gate |
|---|---|---|---|---|---|
| PR01 | ARD-008 design sign-off | D — approved design only | ARD-008 baseline and explicit owner approval retained. | None for design authority; no freeze or execution inferred. | EG00 |
| PR02 | execution authorization | D — EA-READ/CONTRACT only | TC-D01–08 directions approved; all executable scopes unapproved. | Owner must approve exact bounded slice after entry review. | EG01+ |
| PR03 | intended Android device | P — private evidence not published | Coarse intake performed privately, no actual OS/patch/page-size verified here. | Exact intended device/OS/ABI/patch/page-size/install route with private consent; runtime page-size check later only authorized. | EG01 |
| PR04 | intended iPhone | P — private evidence not published | Generic iOS scope retained; no physical availability claim. | Physical iOS access and supported OS/credential class confirmed privately; simulator not substitute. | EG01 |
| PR05 | available development computer | P — conditional | Generic dual-host direction approved, no host admitted. | Exact secure supported host/toolchain/resource headroom privately confirmed; diagnostic separately authorized. | EG01 |
| PR06 | reference physical device access | P — unverified | Reference matrix planned. | Min/current Android/iOS, second OEM and relevant 4/16KiB evidence; no procurement. | EG04 |
| PR07 | Apple development account route | P — conditional route | Free personal development route candidate only. | Actual eligibility and expiry/renewal at time of scoped native permission; no registration/signing now. | EG04 |
| PR08 | Android development installation route | P — conditional route | Personal Android candidate, current route recheck required. | Actual eligible lab device and permitted install channel; no bypass. | EG04 |
| PR09 | isolated environment | P — proposed | Isolated workspace policy and proposed boundaries prepared. | Owner-selected host, exact disposable workspace, least privilege, no production access, teardown review. | EG03 |
| PR10 | budget | D — cash ceiling only | Zero incremental cash authorization; effort and actual resource availability not verified. | Owner approves effort and resource cap per slice; no payment profile/account change. | EG01 |
| PR11 | toolchain inventory | P — partial source | CVM candidates and compatibility review, not actual host inventory. | Exact SDK/toolchain/source digests and privately confirmed installed/available state; no commands now. | EG01 |
| PR12 | dependency source review | P — partial source | DA01–07 and selected hook/tag review only. | Exact trial-specific source closure, license, security, script/redirect/digest and artifact policy; resolver output cannot substitute preflight. | EG03 |
| PR13 | synthetic data policy | D — policy only | Synthetic-only and P1/P2 paper inputs. | Independent exact test input approval and private custody; no real data. | EG03 |
| PR14 | provisional physical contract | P — candidate | v0.8 typed overlay, 40/35 conditionally retained. | Review minimal synthetic schema and exact key/FK/constraint oracles; no production DDL. | EG03 |
| PR15 | provisional portable contract | P — candidate | Suite1, empty/P1 exact candidate text, P2 ledger. | Exact approved fixture-specific registry and byte contract for intended test; full P2 still unresolved. | EG03 |
| PR16 | qualified exercise reviewer | P — review pending | Qualified reviewer packet prepared. | Actual qualified review of applicable domain policy and profile/method boundaries, no engagement assumed. | EG02/05 |
| PR17 | independent security reviewer | P — review pending | Security review agenda prepared. | Actual independent reviewer and exact applicable MASTG/profile evidence; no self-approval. | EG04/06 |
| PR18 | fault lab | P — lab pending | Fault scenarios and fail-closed candidate protocol. | Expendable synthetic lab and explicit approved disruption scope; no personal data/OS reset. | EG04 |
| PR19 | native auth lab | P — lab pending | Scoped native proof proposed. | Exact allowed credential scenarios on controlled lab; no personal enrollment change or biometric manipulation. | EG04 |
| PR20 | file provider lab | P — lab pending | Native file grants and readback proposed. | Approved local document provider and narrow synthetic scope; external/cloud route excluded by default. | EG04 |
| PR21 | performance lab | P — lab pending | Workload and performance target paper review. | Valid exact fixtures, independent metrics, physical device and resource/thermal conditions. | EG04 |
| PR22 | content sample scope | P — content pending | Pilot and rights plan only. | Separate EA-CONTENT authorization, source/rights and reviewer; no sample generation now. | EG05 |
| PR23 | repository settings evidence | P — partial | Repository evidence limited, prior read access incomplete. | Sanitized owner settings/branch policy and license; no admin change; no credentials. | EG01/06 |
| PR24 | evidence custody | P — proposed | Private raw/public redacted evidence rule. | Exact storage/access/retention and publication consent; no private device facts in repo. | EG03 |
| PR25 | teardown plan | P — proposed | Teardown boundaries drafted. | Exact owned disposable artifacts/key/grants and separate destructive approval if needed; no cleanup command now. | EG03 |
| PR26 | release boundary | D — boundary only | All release/build/signing/CI scopes denied. | Separate EA-NATIVE/OPT/CI/RELEASE when applicable; no production signer in trial. | EG03–06 |
| PR27 | R17 semantic review | P — analyst prepared | R17 259/164/116,20 groups/14 supplemental analyst review. | Independent per-clause source-to-atomic oracle adequacy and conflict/priority sign-off. | EG02/06 |
| PR28 | source/media licensing | P — rights pending | Original-first rights and source license requirements. | Explicit owner code-license decision and item-level content rights; no publication of real samples. | EG05/06 |
D on PR01/02/10/13/26 is deliberately limited to recorded design authority, scope, cash ceiling, synthetic policy and release boundary; none establishes runtime readiness. Remaining evidence reviewed privately or by independent qualified reviewer, no individual facts published.
## EB01–14: current closure criteria and stage
| Existing ID | Baseline blocker | Exact next evidence | Stage boundary | Status |
|---|---|---|---|---|
| EB01 | Owner Android/iPhone/patch/page size unknown | Private intended/reference device capability evidence and consent; actual page size, credential and native tests later. | EG01/04 | OPEN |
| EB02 | Mac/Xcode/host resources unknown | Private supported host/security/toolchain/storage compatibility and access; actual diagnostics separate. | EG01/03/04 | OPEN |
| EB03 | Budget, lab and qualified reviewers unknown | Zero-cost already approved; actual lab and qualified independent review resources/effort needed. | EG01/02/04/05 | OPEN |
| EB04 | Actual Android/iOS install/renewal eligibility | Current official route and actual private eligibility, provisioning/renewal separately authorized. | EG01/04/08 | OPEN |
| EB05 | Exact dependency graph/SDK/package archive identity unresolved | Exact trial candidate source/manifest/archives/license and known graph review; actual resolver/lock only explicitly allowed. | EG01/03 | OPEN |
| EB06 | sqlite3 default plaintext and external link modes | Explicit nonplaintext provider configuration, exact hook/asset target, native wrong-provider/key fail closed and no sidecar leak. | EG01/03/04 | OPEN |
| EB07 | SQLite3MC 2.7.0 changelog vs 2.7.1 source recipe | Resolve version discrepancy through immutable source recipe, artifact manifest/digest and actual linked identity. | EG01/04 | OPEN |
| EB08 | SQLCipher Android OpenSSL 4.1.0 advisory applicability | Exact OpenSSL config/patch and advisory reachability; require verified patched artifact or backport, not vendor version alone. | EG01/04 | OPEN |
| EB09 | Native provenance / mutable upstream workflow and cache | Exact trusted builder/materials/attestation, actual verified native bytes, SBOM and reviewed hook/network/cache behavior. | EG01/03/04 | OPEN |
| EB10 | Crypto backend independence and CV-009 incomplete | Independent backend source/license/version and reviewed fixture bytes, CV001/002 then CV009, resource and physical parity. | EG02/03/04 | OPEN |
| EB11 | State/navigation transitive graph and lifecycle proof | Exact source graph, SDK-first comparison and service-bound lifetime evidence; no UI authority. | EG02/03/04 | OPEN |
| EB12 | Native permissions/file export/ABI proof pending | Native auth descriptor, file scope/readback and actual ABI/permissions/physical capability. | EG02/04 | OPEN |
| EB13 | Repo protection unreadable / source license undecided | Owner sanitized settings and explicit own-code license; no admin or CI change. | EG01/06 | OPEN |
| EB14 | R17, exact contracts and optional scope still open | Exact dynamic enum/history/typed union, domain qualified review, P2 and independent R17 per-clause adequacy; TF12 scope already approved. | EG02/06 | OPEN |
## TF01–20: evidence routing
| Decision | Existing primary evidence | Exact remaining gate evidence | Gate | Status |
|---|---|---|---|---|
| TF01 | FV01 FE001–004 | Private exact supported host/device/route and verified security/resources; no public details. | FZ | OPEN |
| TF02 | FV02 FE005–008, FV03 | Trial-specific exact dependency and SDK graph/source/archives/license/hooks/advisory review; actual locked graph and native compatibility. | FZ | OPEN |
| TF03 | FV03 FE009–012 | Both HOLD: actual provider cipher/config/key/sidecars/ABI/patch/durability evidence, independent choice and later signed retest. | FZ | OPEN |
| TF04 | FV04 FE013–014 | Exact native action descriptor and platform credential/key binding, physical scoped proof and lockout/late/replay cases. | FZ/PIL | OPEN |
| TF05 | FV04 FE015–016 | Exact ALGEN/ALCTRL/ALANCH/ALBARR descriptor/genesis/publication/rewrap/reset contract; fault and durability evidence. | FZ/PIL | OPEN |
| TF06 | FV03/04/05, FE012/019 | v0.8 typed branches, all fields/enums/FKs and profile history, channel and lifecycle/ownership constraints; exact test schema and independent review. | FZ | OPEN |
| TF07 | EG02 domain review, FV06 FE021 | Qualified DG/DD safety policy and precise context/roster/weekly budget/phase; candidate numbers not safety validation. | FZ/PIL | OPEN |
| TF08 | FV05 FE017–020 | Exact payload/versioned nested registry, canonical and parser bounds, supported historical optional data, no local auth/metadata. | FZ | OPEN |
| TF09 | FV05 FE017/018, FV06 FE024 | Independent implementation source identity and exact fixtures incl P2, golden bytes, resource and physical reciprocal restore. | FZ/PIL | OPEN |
| TF10 | FV02/04 FE005/014, scoped state harness if authorized | SDK-first vs alternatives scoped service/lifecycle/security evidence and exact chosen graph; no UI coding now. | FZ | OPEN |
| TF11 | FV07 FE025–028 | 79 candidate variants, zero release-reviewed; exact trusted profiles/taxonomy/rights and reviewed seed/edge coverage. | FZ/PIL | OPEN |
| TF12 | EG02 owner scope review | TF12 product slices approved; exact storage/wire/acceptance and enabled/deferred parity evidence remains open. | FZ | OPEN |
| TF13 | FV06 FE021 | Independent 29 metric definitions/oracles incl RIR, adherence, PR, observed day, coverage and unknown. | FZ | OPEN |
| TF14 | FV06 FE021–024 | Valid both workload interpretations, actual measured tails/resources and production signed PB checks later. | FZ/REL | OPEN |
| TF15 | FV02/08 FE005/006/031 | Sanitized actual repo governance, source/provenance and exact later CI boundary; no admin change. | FZ | OPEN |
| TF16 | FV04/05/08 FE014/018/029/030 | Exact current security standard/profile, independent native and final artifact assessment incl network/backup. | PIL/REL | OPEN |
| TF17 | FV07 FE026 | Owner code license and item-level offline content rights, privacy and provenance. | PIL/REL | OPEN |
| TF18 | FV01/08 FE003/031/032 | Actual supported install/renewal/signing custody and final verified route; no account changes. | REL | OPEN |
| TF19 | EG02, FE021, AE03 | Independent per-clause review 259 ARQ/164 requirements/116 rules/20 groups/14 supplements, no ID-count pass. | FZ | OPEN |
| TF20 | FV01/07 FE004/025 | Actual qualified and independent reviewer availability, zero-cost resource viability and support responsibility. | PIL/REL | OPEN |
## FE-001–032: exact evidence split
FE IDs below are existing evidence cases, not new acceptance test IDs. FE-001–008 remain partial/blocked read-only; FE-009–032 NOT RUN. Proposed future boundaries in companion plan are not approved.
| FE | Current status | Earliest relevant scoped stage | Required missing evidence / pass boundary |
|---|---|---|---|
| FE-001 | PARTIAL / BLOCKED — read-only | EG01 | Privately verified intended device/host/patch/ABI; unknown stays blocked. |
| FE-002 | PARTIAL / BLOCKED — read-only | EG01 | Exact supported SDK/host/native device matrix; actual 4/16KiB later. |
| FE-003 | PARTIAL / BLOCKED — read-only | EG01 | Official route recheck at action time and private actual eligibility, no provisioning now. |
| FE-004 | PARTIAL / BLOCKED — read-only | EG01 | Actual qualified review/lab/effort available at zero incremental spend. |
| FE-005 | PARTIAL / BLOCKED — read-only | EG01 then scoped EG03 resolver | Exact named candidate manifests, dependencies and notices, known closure; later independently inspect lock before hooks. |
| FE-006 | PARTIAL / BLOCKED — read-only | EG01 preflight then separate acquisition/hook | Exact immutable script/hook inputs and allowlisted origin/redirect/archive policy; no unreviewed executable path. |
| FE-007 | PARTIAL / BLOCKED — read-only | EG01 source then EG04 native | Reconcile patch and provider source/version, actual ABI/linked identity later. |
| FE-008 | PARTIAL / BLOCKED — read-only | EG01 then explicit trial review | Trial-specific disposition and unresolved blockers; no automatic admission. |
| FE-009 | NOT RUN / BLOCKED | EG03 host supplemental / EG04 native | Correct provider+key exact synthetic marker; actual native probe; stock/wrong mode stops. |
| FE-010 | NOT RUN / BLOCKED | EG03 host supplemental / EG04 native | Wrong/missing key fails; no plaintext/new empty DB, original preserved. |
| FE-011 | NOT RUN / BLOCKED | EG04 native (host supplemental) | Actual DB/WAL/journal/SHM/temp/rollback canary and config; FULL verified, canary not standalone proof. |
| FE-012 | NOT RUN / BLOCKED | EG04 native (host transaction supplemental) | Atomic actual/components/timer/receipt and lost reply, process-kill; exact ABI/patch on both OS. |
| FE-013 | NOT RUN / BLOCKED | EG04 | Scoped key generation/open/missing and actual credential/lockout behavior; no real reset. |
| FE-014 | NOT RUN / BLOCKED | EG04 | Exact native action binding and stale/replay/late/lock scope denies, independent of L2. |
| FE-015 | NOT RUN / BLOCKED | EG04 | Fault every metadata/anchor/barrier publication and key boundary; below-floor never selected; liveness reviewed. |
| FE-016 | NOT RUN / BLOCKED | EG04 | Interrupted bootstrap/reset/key cleanup, missing witness -> recovery-only; no silent onboarding. |
| FE-017 | NOT RUN / BLOCKED | EG03 primitives / exact CV009 later | Independently sourced RFC CV001/002 exact outputs; CV009 separately approved exact input and complete golden bytes incl P2, no same-family oracle. |
| FE-018 | NOT RUN / BLOCKED | EG03 bounded parser / EG04 native restore | Header preflight and tag before parser, lexical/schema/semantic negatives; no live mutation; resource bounds. |
| FE-019 | NOT RUN / BLOCKED | EG04 both physical | Both physical directions CV008 exact facts/dates, new namespace, no approval replay or dropped optional facts. |
| FE-020 | NOT RUN / BLOCKED | EG04 | Consistent snapshot/readback, stale preview/cancel/partial output; written-unverified never verified. |
| FE-021 | NOT RUN / BLOCKED | EG02 independent paper / EG03 scoped oracle | Independent 29 metric expected outcomes and valid stress counts, not implementation copied. |
| FE-022 | NOT RUN / BLOCKED | EG04 | Measured per-device durable confirm p95 and engine eval; existing targets, raw failures and repeats. |
| FE-023 | NOT RUN / BLOCKED | EG04 | Measured bounded analytics and peak normal memory/protected staging, no stale after deletion. |
| FE-024 | NOT RUN / BLOCKED | EG03 resource screening / EG04 physical | Measured KDF+AEAD+parser+stage, full backup/restore targets and failures; no downgrade. |
| FE-025 | NOT RUN / BLOCKED | EG05 | Qualified exact sample exercise/profile/safety review; no human training experiment. |
| FE-026 | NOT RUN / BLOCKED | EG05 | Item-level rights and offline safe accessible media review. |
| FE-027 | NOT RUN / BLOCKED | EG05 | Measured sample size/decode/clarity; no full catalog inference. |
| FE-028 | NOT RUN / BLOCKED | EG05 | Reviewed content identity/trust/retirement/seed and rights, no 60-reviewed claim from pilot. |
| FE-029 | NOT RUN / BLOCKED | EG04/05 test artifact | Actual test artifact permissions/entitlements/native deps and attributed egress; final signed later. |
| FE-030 | NOT RUN / BLOCKED | EG04/05 | Actual OS backup/transfer and device-only key behavior on controlled lab, platform residuals. |
| FE-031 | NOT RUN / BLOCKED | EG04/05 | Exact test artifact provenance and permitted install/upgrade/expiry; no production keys. |
| FE-032 | NOT RUN / BLOCKED | EG08 final only | Actual final signed artifact and physical release matrix/G01–10, only separate EA-RELEASE approval. |
## Exit decision
EG00 documentation planning complete. EG01 and EG02 remain PARTIAL, exits NOT PASSED. Trial readiness is per bounded slice; do not require future runtime evidence to be produced under EA-READ/CONTRACT. Entry review must show exact approved slice input, reviewed source and oracle, security/cost/host/isolated custody and explicit permission; a scoped trial cannot bypass qualified/independent gates or be interpreted as general EG01/02 closure. If current EG03 entry interpretation requires whole prior gate exit, hold until owner formally approves a scoped staged entry rule; this review proposes no policy waiver. EG03–08 not authorized. All20 TF,14 EB,10 DD,6 EC and R17 OPEN. All 950 planned checks unchanged, zero executed. No numeric readiness score.
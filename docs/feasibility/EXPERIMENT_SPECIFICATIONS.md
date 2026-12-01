# Experiment specifications — FV01–08
FV01/FV02 read-only review approved and partial; all executable experiments NOT AUTHORIZED / NOT RUN. These are procedures to review, not runnable commands, harness source, generated fixture or build. Use exact source commit of approved spec, explicit scope, approved lab hosts, synthetic facts and test identity. Each case has independent expected oracle; record actual later, including blocked/failed. FE-001–032 are planning evidence IDs, not 32 additional executed tests or additions to 950 acceptance scenarios.
## FV01 — environment and route (FS-01)
Hypothesis: the owner's intended Android/iPhone and available development host can support an approved Flutter-first trial without additional mandatory purchases. Entry EG01, PR02–10, PR23. Read-only capability inventory, no remote access, account creation or installation. Compare candidate Android API31/iOS18 minimum to actual OS/toolchain, reference physical classes and patch policy; Mac local/borrowed/approved cloud route alternatives. Confirm developer verification and provisioning terms; separate app runtime offline from development connectivity.
| Case | Procedure / expected evidence |
|---|---|
| FE-001 | Private device/OS/ABI/patch/host inventory -> matrix PM01–08 with unknowns explicit |
| FE-002 | Match SDK deployment/build support and 4/16KiB reference coverage -> no unsupported device claim |
| FE-003 | Review Android limited distribution and Apple development/Ad Hoc route, expiry and account costs -> feasible route candidate only |
| FE-004 | Check reviewer, budget, isolated lab availability -> capped plan or blocked |
Exit: TF01 candidate capability decision, no actual signed installation proof. Risks R10/11/12/20; WP01. If no Mac/physical iPhone, Android exploration only if scoped, iOS freeze remains blocked.
## FV02 — dependency/source provenance (FS-08)
Hypothesis: smallest compatible pinned candidate graph can be reviewed before execution. Entry EG01, PR11–12/23; read-only upstream docs/repo/version metadata and static source review. Compare sqlite3mc and SQLCipher fairly, record exact native source, patches, crypto cipher, licenses, artifact origin and build hooks. Evaluate Flutter SDK, Drift, sqlite3, crypto, state/navigation, native auth/file ports. Do not run hooks, dependency resolution/build tools or download binaries under source-review permission. 
| Case | Procedure / expected evidence |
|---|---|
| FE-005 | Candidate version/source/license/maintenance matrix, direct and known transitive dependencies -> unresolved entries blocked |
| FE-006 | Inspect hook/scripts/source and network/download paths -> no unreviewed executable step |
| FE-007 | Verify upstream WAL-reset patch mapping and actual proposed native release source metadata, ABI/toolchain -> candidate evidence, actual linkage later FV03 |
| FE-008 | Compare package alternatives, minimal graph and security advisories, plan locked trial -> explicit trial approval separate from admission |
Exit: source-level reviewed-for-trial candidate list, not accepted production dependency. TF02/03/15, DA01–09. Reject unknown provenance, suspicious script, incompatible license or unsupported native target. No deprecated sqlcipher_flutter_libs or plaintext fallback.
## FV03 — encrypted relational provider (FS-02)
Hypothesis: both platforms can open an encrypted synthetic store using one reviewed candidate provider and maintain durable transaction semantics. Entry EG03 primitive host tests, EG04 native test-build permission, PR12/14/18; minimal disposable harness only, no production app. Two candidates sequentially or scoped comparison, record cipher/settings, exact library source/version, native artifact hash and actual loaded probe. Test native arm64 Android/iOS; Android 4/16KiB alignment and runtime, actual provider key before sensitive read; if optimized/release-mode linkage needed request separate build-mode approval first.
| Case | Procedure / expected evidence |
|---|---|
| FE-009 | Correct key creates/opens synthetic marker and provider-specific runtime probe; wrong provider fails closed |
| FE-010 | Wrong/missing key and stock SQLite cannot read canary; no automatic new empty DB or plaintext fallback |
| FE-011 | Inspect DB/WAL/journal/temp/rollback synthetic canary absence, verify FK and WAL/FULL actual settings; distinguish canary scan from proof of encryption |
| FE-012 | Atomic synthetic actual+components+timer+receipt, lost reply retry, process kill and reopen -> one effect or whole rollback, no false ack; measure ABI/16KiB runtime and patch identity |
Exit: candidate evidence supporting ADR-006/TF03, TF06; DBT/SAT/FI01–05 references. A host or emulator pass cannot prove native/security/release linkage; final signed checks remain. If neither works, redesign adapter/provider or revisit framework, never weaker encryption.
## FV04 — native keys, authorization and recoverable generations (FS-03)
Hypothesis: native security boundaries and durability can be enforced independently of UI. Entry FV03, EG04, PR17–19, reviewed candidate control/barrier format. Use disposable key aliases and synthetic generation files; no actual credential removal/device reset. Test Android Keystore KEK wrap and iOS device-only Keychain candidate, not claim Secure Enclave symmetric storage. 
| Case | Procedure / expected evidence |
|---|---|
| FE-013 | Create/open/wrong generation/key unavailable/enrollment changes -> separate DEK and auth key; ciphertext preserved, no auto reset |
| FE-014 | Native prompt, scoped action/revision/destination/epoch, expiry/replay/late callback/lock/background -> wrong scope cannot authorize; no UI boolean |
| FE-015 | Prepared/switch/control slot and independent deletion barrier interruption -> valid eligible generation or recovery only; no below-floor fallback |
| FE-016 | Interrupted reset cleanup and key retirement, missing/ambiguous marker -> no silent onboarding or loss of sole usable barrier-eligible copy; never restore below committed deletion floor; external process-kill evidence and explicit limits |
Exit: TF04/05 and TF10 evidence, FI06–16/21–22; detailed native crash-durability proof on both platforms before freeze. Simulated fault is not proof of power-loss durability, complete authentic OS rollback remains residual. If safe marker lifecycle cannot be proven, block and redesign.
## FV05 — portable backup (FS-04)
Hypothesis: independently reviewed implementations agree on exact candidate suite and logical payload. Entry EG02 provisional nested wire/schema review, EG03 approved libraries, EG04 cross-platform, PR15/20, FV03/04 for native restore. Candidate 64-byte header, suite1 Argon2id v19 65536KiB/t3/p4, 32-byte output, fresh 16-byte salt, IETF ChaCha20-Poly1305 12-byte nonce/full 16-byte tag, header AAD; <=256MiB total candidate cap. Exact Unicode scalar UTF-8 no normalization. No custom crypto, weaker KDF, ad hoc chunking, plaintext staging or real passphrase.
| Case | Procedure / expected evidence |
|---|---|
| FE-017 | CV-001/002 known-answer incl full ciphertext and tag; CV-003/004/005 framing/Unicode; CV-009 independent full production-profile golden vector only after exact test-only fixture input independently reviewed and pinned (not project technical freeze), two independent library implementations |
| FE-018 | Truncated/oversized/unknown header reject before KDF, tag failure before parsing; authenticated duplicate keys/IDs, unknown enum, invalid reference and local fields reject before activation; CV-006/010 |
| FE-019 | Android->iOS and reverse logical replace with frozen targets/ordered revisions, new local generation, pending approvals held, draft review-only, timer paused; no device key transfer, no merge |
| FE-020 | Consistent snapshot, readback verify or explicitly unverified; short write, stale preview, cancellation, independent backup and deletion resurrection warning; no live change before activation |
Exit: TF08/09 candidate evidence and reviewed exact nested schema, CV-009 digest and independent sign-off. Crypto vectors alone not full app verification. Resource failure triggers protocol review, no fallback. 
## FV06 — capacity and performance (FS-05)
Hypothesis: valid synthetic workloads fit candidate resource budgets without weakening controls. Entry FV03/05, EG04, PR21, TF07/13 provisional domain and metric oracles. Workloads 600/10k/100k set intents; 100k mix 85k complete+8k partial+6980 terminal nonactual+20 drafts in one active session, 108k actual revisions; exact terminal/partial lifecycle reviewed first, separate 100k actual-bearing workload if needed to meet PRD interpretation. Verify counts, one active/paused session, FK and semantic invariants before timing. No fixture generation now.
| Case | Procedure / expected evidence |
|---|---|
| FE-021 | Independent exact metric oracle, all 29 definitions and boundary fixtures; no mixed units, unknown not zero; valid lifecycle/coverage counts |
| FE-022 | Measure durable confirm latency and engine context/eval on representative devices: p95<=300ms and <=200ms targets; report queue/sync and cold/warm, raw distribution and failures |
| FE-023 | Compare bounded indexed queries/projections and memory/storage: typical analytics<=1s, candidate normal <=250MiB peak, protected WAL/rollback/stage; no stale result after delete |
| FE-024 | Export verified<=120s, restore processing<=300s, candidate peak<=450MiB, KDF/AEAD caps and resource failure; separate user waiting; never relax crypto/durability |
Protocol candidate: 5 warm-ups excluded with justification, >=30 measured ordinary operation repetitions/device/workload, >=5 full backup/restore runs per workload/device (report every run, no reliable p95 from five), >=10 process cold starts, repeat failures/thermal throttling reported not discarded. Profile/optimized synthetic harness only as specifically permitted; full app startup/UX/FPS/package/media and final signed budgets cannot be proven by harness; PB01–15 remain release checks. Record OS, build mode, page size, exact source, fixture digest, median/p95 where adequate, min/max, memory/storage, clock, temperature class, failure. Exit TF13/14 provisional evidence; no measurement or guarantee now.
## FV07 — content/media pilot (FS-07)
Hypothesis: original-first accessible offline guidance can satisfy review and size constraints. Entry EG05, PR16/22/28, explicit permission to create sample assets if needed. Candidate pilot 6 representative variants: floor press, goblet squat, one-arm row, push-up board, snap-down rehearsal, approach-jump guide (reviewed safe content only; no human performance experiment or forced exercise). Two–three static keyframes ordinary, three–five complex. Use rights-verified original assets; exact pilot choices subject to reviewer. 
| Case | Procedure / expected evidence |
|---|---|
| FE-025 | Review variant/profile/cues/regression/muscle roles and safety with qualified reviewer -> accepted or returned, no invented anatomy |
| FE-026 | Item-level license/provenance and alt-text/fallback, sanitized static formats -> no executable/remote content |
| FE-027 | Measure candidate sample bytes/clarity, extrapolate documented size range against 35MB media budget, not measured full bundle |
| FE-028 | Review manifest identity/version/hash/retirement/quarantine and seed coverage gaps -> candidate schema; no 60-reviewed claim from 6 |
Exit TF11/17 and reviewer plan, TF07 safety review dependencies. No sample created now; full 60 minimum including used seed/regressions remains G03.
## FV08 — platform security, build and distribution feasibility (FS-06/08)
Hypothesis: supported native platform route and artifact evidence can be assembled without violating offline/privacy/supply-chain rules. Entry EG04/05, FV02–05 and PR06–08/17/23/26; separate build-mode/install/provisioning permissions. Two parts: A synthetic development artifact capability, B final signed production release only EG08 later.
| Case | Procedure / expected evidence |
|---|---|
| FE-029 | A: inspect actual test artifact manifests/entitlements/native dependencies, zero app-attributed traffic under connected+airplane conditions, no unnecessary permissions; distinguish test vs release |
| FE-030 | A: verify OS backup/transfer exclusions and device-only key behavior on controlled lab routes; iOS residual documented, no universal exclusion |
| FE-031 | A: compare pinned clean trial artifact inputs and native inventory, supported development install/upgrade/provisioning capability; no real signing key or actual release build |
| FE-032 | B: actual final signed APK/iOS artifact, certificate/team/profile/expiry, SBOM/provenance, physical release matrix and G01–10; explicitly deferred until release permission |
Exit TF15/16/18 evidence by stage; no declaration of final distribution readiness from test-only artifact. Verify current official policy immediately before device/account action. No bypass of verification or OS protections.

EG01 read-only evidence and blockers in EG01_READ_ONLY_REVIEW.md, FE001–008 partial/blocked. No FE case claimed fully passed.


2026-12-01: Gate readiness review preserves FE-001–032; proposed H0–H4/N1–N4 navigation labels are NOT authorized and NOT RUN. FE-017 immutable reviewed test fixture input does not require project technical freeze; FE-016 old sole usable copy protected only if eligible under committed deletion floor. [Readiness review](PROPOSED_FEASIBILITY_EXPERIMENT_BOUNDARIES.md)


2026-12-01: FE017 H2 first slice restricted to public CV001/002 primitives, independent review and explicit permission pending, no native or production claims. [Review](H2_CV001_CV002_ORACLE_SPECIFICATION.md)


2026-12-01: [FV05 desk review](FV05_BACKUP_RESTORE_FEASIBILITY_REVIEW.md) and [existing acceptance crosswalk](FV05_BACKUP_RESTORE_ACCEPTANCE_CROSSWALK.md) clarify FE017–020/024 oracles, no new IDs or execution. Actual FV05 NOT RUN.


2026-12-01: [FV06 desk review](FV06_PERFORMANCE_RESOURCE_FEASIBILITY_REVIEW.md) and [acceptance](FV06_PERFORMANCE_ACCEPTANCE_CROSSWALK.md) clarify FE021–024, exact correctness before latency, both workload interpretations and resource accounting; actual NOT RUN. No executable permission.


2026-12-01: [FV07](FV07_EXERCISE_CONTENT_FEASIBILITY_REVIEW.md) and [FV08](FV08_PLATFORM_FEASIBILITY_REVIEW.md) refine FE025–032 acceptance and entry blockers, no new test IDs, actual NOT RUN.

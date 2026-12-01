# Phase VII — testing architecture (approved design baseline, 2026-12-01)
ARD-006 approved by owner as Phase VI design baseline; exercise content review, taxonomy, manifest schema, media rights, math verification, physical schema and performance budgets remain reviewable. ARD-007 approved 2026-12-01: Evidence-Gated Quality & Secure Release Architecture direction; technical refinements subject to review. Source 77de06ace1df46ce9df94b06c214143a3c5d67e8. DC-001–008 and ARD-001–007 binding. No executable spike, code, workflow, CI run, build, installation, keys, artifact, or software test executed. This is a plan, not verification of app behavior.
## Verification model
| Layer | Subject and oracle | Tools candidate / boundary |
|---|---|---|
| Static/design | dependency direction, schema, decision/risk trace, scope, rights, unsafe API | review, formatter/analyzer, SAST/SCA; no tool pinned |
| Unit | pure domain, value objects, safety/decision tables, metrics, solver | Dart test / flutter_test; injected clock and deterministic context |
| Property/metamorphic | all bounded valid inputs and edge invariants, negative structural inputs | reviewed generator/seed and shrinking; no new dependency required by design |
| Contract | use-case ports, lifecycle, revision tokens, native typed results | fake ports plus real adapter contract, mocks do not prove native protection |
| Integration | actual encrypted provider, atomic writes, schema, projections, import | native provider builds both platforms, synthetic store only |
| Widget | semantics, focus, localization, loading/empty/unknown, back and lock | flutter_test; golden images optional, not accessibility proof |
| E2E | whole approved flows and critical recovery | integration_test plus native XCTest/Android instrumentation/manual; Flutter integration_test cannot operate all native dialogs |
| Security/fault | crypto vectors, real OS storage/auth, hostile import, crash boundaries | controlled owned lab devices, no private data, independent review |
| Performance/content | PB01–15, B01–10, reviewed assets and mathematical oracle | physical profile/release as applicable, independent content reviewer |
Use smallest meaningful test; integration verifies seams, native signed final verifies actual distribution behavior. No arbitrary unit/integration ratio. Shared deterministic fixture results identical on Android/iOS; actual native platform results separate. No production athlete data, no private backups/keys, no live release channel experiments. Test-only fault hooks absent from signed production binary (inspect actual binary); fault-injection build evidence tied to same source/config, release external process-kill/device tests additionally required. No weakened encryption or auth in release for test convenience.
## Pure and property checks
| Property | Generator / invariant |
|---|---|
| Determinism | same canonical input + versions -> same ordered reason/delta, no clock/random/global IO; permute semantically unordered input only |
| Safety dominance | add active restriction, unknown prerequisite or more restrictive match window to otherwise eligible context -> no new affected escalation; do not assert unrelated outputs identical |
| Authority | L2 cannot apply without fresh exact acceptance; auth does not equal training approval; L1 same evidence not reused |
| Equipment | bounded small inventory enumerate all feasible allocations independently, conservation per simultaneous configuration, capacity and symmetry, smallest verified allowed step; compare deterministic tie-break |
| Dose | split batch, restart, unrelated reduction and deleted ledger cannot create extra headroom |
| Actual revisions | repeated identical command id once; new correction changes effective fact not frozen target; no duplicate effective actual |
| Metric algebra | valid complete known integer operands, exact rational sums, permutation of unordered sets invariant, unknown not zero, no mixed units |
| Coverage | duplicate descendant role joins do not inflate distinct set count; direct/indirect separate |
| Windows | local day boundaries, exact 24/48/72h and DST/clock changes, no fabricated start; preserve historical local day |
| Import | malformed framing, duplicate key/ID, wrong tag, unsupported critical fields, overflow, resource caps, semantic invalidity -> no live mutation |
Generate valid and deliberately invalid cases separately; independent small reference solver/oracle (exhaustive small domain, not same algorithm), checked integer arithmetic, capture seed and minimized counterexample plus versions. No arbitrary rejection of plausible factual actuals just because policy flags them. Candidate >=1000 generated cases per core property per planned nightly/release, fixed boundary suite every PR, resource-bound fuzz budgets defined after feasibility; count not confidence proof. No random flaky acceptance. 
## Critical journey matrix
| ID | Journey | Key evidence |
|---|---|---|
| J01 | fresh offline onboarding -> unknown readiness -> verify gear -> eligible plan -> start | safe unknowns, reviewed content, routine <=3 interactions only when eligible |
| J02 | bilateral confirm -> rest -> unilateral partial -> kill/relaunch -> finish | receipt, draft and partial semantics, no phantom sets |
| J03 | two comparable sessions -> bounded L1 -> L2 accept -> new restriction | stale approval not applied; stop/reassess |
| J04 | match moved -> reschedule -> missed slot -> gated jumps | no stacking, conservative windows |
| J05 | history correction and deletion -> chart refresh | one effective revision, old/new buckets invalidated |
| J06 | lock hidden tab -> native step-up -> picker background -> reauth | no flash, scoped single-use capability |
| J07 | export Android -> iOS restore and reverse -> repeat | verified file, logical parity, new generation, no merge or stale timer |
| J08 | wrong passphrase/tamper/disk full -> cancel -> original remains | no parser before AEAD, no destructive fallback |
| J09 | update previous schema/catalog -> key invalidation -> recovery | safe migration, historical identity, no automatic reset |
| J10 | selective delete interrupted -> cleanup; reset interrupted -> onboarding | no resurrection or sole-key loss; external copies warning |
| J11 | denied notifications, large text, screen reader, locale decimal | core usable, no color-only or hidden confirmation |
| J12 | signed install, offline launch, supported update/renewal | signer lineage, route/OS compatibility, no egress |
Each journey on both platforms; native portions on actual devices and signed final release candidate; no real training prescription in test lab. Professional exercise review separate. 
## Coverage and release triage
Engine >=90% line coverage target and all safety boundaries (decision-table clauses including precedence, negatives and exact boundaries), branch coverage report and reviewed uncovered risk. Define denominator production pure engine modules, no excluding difficult code except generated/irrelevant with written review. Mutation testing candidate for safety conditions (flipped comparator, dropped gate, reordered precedence, unknown default) to detect weak tests; surviving safety mutant blocks relevant verification until explained/fixed. Coverage alone not proof. 
P0 safety, privacy, data loss, signer compromise; P1 mandatory behavior/platform incompatibility; P2 lower-risk/Should; severity separately from priority. Any safety or unresolved high/critical exploitable risk blocks real-data/stable as applicable, no average pass rate waiver. Fail, blocked, not run, passed, conditional N/A (with rationale/evidence reviewer), deferred Should (explicit owner decision) distinct. Flaky test quarantined only noncritical with owner, issue and deadline; never mask required test. Retest fix + affected regression and invalidate old evidence for changed build. Independent professional/security reviewers required, availability unknown.
References reviewed 2026-12-01: [Flutter testing](https://docs.flutter.dev/testing/overview), [integration testing](https://docs.flutter.dev/cookbook/testing/integration/introduction). Exact package choices, native harness and device access remain open.

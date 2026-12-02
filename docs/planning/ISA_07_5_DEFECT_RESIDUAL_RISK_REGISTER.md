# ISA-07.5 — Defect and residual risk register
2026-12-02; input 5172b9fd833f2c59c15edec7d7d6d1eff4081604; baseline runtime e8dcad6e005ed70ba2638c0384a595df10d0ce55. Risk labels below local review identifiers, not replacements for TF/EB/DD/EC/ARQ or new mandatory checks. Priority indicates effect on next decision, not quantified likelihood. No independent risk acceptance.
## Defects
| ID | Finding | Disposition | Verification |
|---|---|---|---|
| S07-01 | Test double omitted optional RIR from replay identity and preservation | Patched in 5172b9fd833f2c59c15edec7d7d6d1eff4081604; test-only | Two targeted regression declarations authored, not run |
| Historical ISA-06 | Material ink and PageStorage state type collisions; five widget failures | Fixed in e8dcad6 | Recorded 155/155 retest; no remaining known failure from that run |
| Historical count | Earlier 137 versus expected 149 | Latest expected/reported count reconciled at 155; earlier cause unknown | No retroactive revision attribution |
No other concrete defect requiring a source patch was established in this bounded review. Not a claim of zero bugs.
## Residual risk register
| ID | Priority | Risk / impact | Required mitigation / evidence | Accountable role (proposed, unassigned unless owner) | Status |
|---|---|---|---|---|---|
| RR01 | P0 alpha | New test-only RIR regression not executed; replay invariant could regress | Exact current 157-test full suite, clean analyzer, no-pub in existing authorized workspace; investigate any mismatch | Engineering / owner | Open |
| RR02 | P0 alpha | Independent usability and accessibility not evidenced; actual layout/focus/stop may differ | Natural-user synthetic walkthrough, screen-reader, keyboard, orientation/insets on authorized existing devices, record defects and retest | Independent QA / accessibility reviewer | Open |
| RR03 | P0 alpha | Full natural 21 journeys/timing not measured; controlled widget paths not user acceptance | Execute applicable bounded synthetic journeys, report HOLD cases as blocked rather than pass, timing and state feedback; owner review limitations | QA / owner | Open |
| RR04 | P0 product | 79 candidates, reviewed catalog/seed profiles missing; unsafe prescription if misused | Qualified content review, reviewed IDs/versions and >=60 coverage including seed/regressions; TF11/17, rights | Qualified domain reviewer | Open |
| RR05 | P0 product | Domain/eligibility, adaptive/landing policy, equipment ratings and comparability unresolved | DD01–10, R17, exact profile registry, physical constraints, metric oracles and independent approval | Domain/engineering reviewers | Open |
| RR06 | P0 protected | Neither encrypted provider admitted, exact artifact/graph/profile/oracle missing | Existing CP-A2/DEV06.2A preflight, independent review, separate bounded trial authorization and actual evidence under gates | Security/architecture reviewer | HOLD |
| RR07 | P0 protected | Native key/proof/lock concealment and lifecycle absent | Original native gates, auth/authorization and generation/epoch checks; no fake proof or fallback | Native/security reviewer | HOLD |
| RR08 | P0 protected | No durable writer, recovery, backup/restore/delete guarantees | DEV06.1 ports only; admitted transaction, recovery, AEAD wire/key lifecycle and independent fault tests | Persistence/security reviewer | HOLD |
| RR09 | P0 product | Mutable sandbox models publicly exposed; coordinator guards bypassable by direct calls | Keep synthetic only; design real encapsulation and object-level authorization in protected implementation; independent review | Architecture/security | Open |
| RR10 | P1 product | Feature scope not complete: 15 partial, 2 placeholder, 6 gated, 2 not started | Retain all selected features, resolve original prerequisites, no scope waiver; re-audit | Product owner / engineering | Open |
| RR11 | P1 product | No native build, zero-egress runtime evidence, performance/scale or signing | Original NFR/device/release plan and verified graph; no cost/CI/signing without authority | Release/QA | HOLD |
| RR12 | P0 release | 0/950 mandatory checks, no independent semantic/security sign-off | WP/VS original gates; test each required criterion and obtain approvals | Independent QA / owner | HOLD |
## Additional source screening
Read back all 58 Dart files under sandbox/dev01/lib: 9 app/main/shared, 11 core, 38 feature files. Anchored import/export scan found only Flutter material and Dart math/async external imports. Text marker scan for MethodChannel, EventChannel, HttpClient, Socket, DynamicLibrary, MemoryFixtureWorkoutStore, File( and Directory( found no hits in runtime source. This is a limited textual screening, not a semantic call graph, exhaustive API scan, runtime packet capture, dependency or binary audit. Tree has no platform runner directories under sandbox; pubspec only SDK Flutter and flutter_test. GitHub compare from verified source shows only Markdown and two test files changed; runtime lib/manifest and design/context files untouched. Current PATH lookup neither Flutter nor Dart; no SDK invocation, install or host diagnostic. Preserve both providers/P01–08 HOLD; H0–H2 deferred; 20 TF/14 EB/10 DD/6 EC/R17 open; EG01/02 not passed EG03 not ready; 0/950. No new production authority or cost. No personal data.


2026-12-02 follow-up: [Alpha closure evidence receipt](ISA_07_ALPHA_CLOSURE_EVIDENCE.md). Owner reports clean analyzer (2.2s), 157 tests passed (9s), and all nine walkthrough checklist categories OK. Count reconciled; exact tested SHA not included in console output. RR01 reported regression satisfied subject to provenance; RR02/RR03 owner walkthrough positive, independent evidence pending. Formal alpha sign-off remains deferred; no residual-risk waiver or production gate closure.


2026-12-02: [IARC targeted source review](IARC_SOURCE_REVIEW.md) and [residual-risk acceptance packet](IARC_RESIDUAL_RISK_ACCEPTANCE_PACKET.md). Owner positive evidence accepted; source second pass delivered, no new code/test changes. Formal alpha sign-off remains deferred pending tested-copy provenance, independent human evidence and explicit bounded risk acceptance; all production gates unchanged.

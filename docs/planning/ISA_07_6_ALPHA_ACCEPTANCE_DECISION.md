# ISA-07.6 — Nonproduction alpha acceptance decision
2026-12-02; input 2aaa27cd2c8958f3608629953d1ae6e55ce4a419. Owner authorization 4c8e06cb1680fa12ff3938a4cc1881ef9275e0a5. Decision: DEFER FORMAL ALPHA SIGN-OFF. Runtime source e8dcad6e005ed70ba2638c0384a595df10d0ce55 remains the recorded SDK-verified synthetic baseline, eligible for existing bounded reviewer-only evaluation, not a new grant of authority, real data collection, training clearance, production operation or release. No independent reviewer acceptance or owner acceptance of residual risk obtained. ISA-07 review work delivered; acceptance criteria not all met.
## Evidence-based decision
| Criterion | Evidence | Disposition |
|---|---|---|
| Owner approval of baseline / review authority | ISA_07_OWNER_AUTHORIZATION | Recorded |
| SDK runtime baseline | Recorded clean analyzer and 155/155 at e8dcad6; owner output consistent; runtime unchanged | Recorded pass at prior source/test baseline |
| Current full test suite | Test-only RIR intent patch +2; expected 157, no SDK available in assistant runtime | Pending |
| 17 Must + 8 included Should | v2 audit: 15 partial, 2 placeholder, 6 gated, 2 not started | Inventory complete, product capability incomplete |
| 21 journeys and 45 contexts | Existing suite traceability and controlled 270-visit render matrix; six journey groups HOLD behavior only | Bounded regression evidence, not natural journey acceptance |
| Accessibility and usability | Selected 18 contrast pairs, keyboard/stop/layout tests in prior suite | Independent/device/screen-reader and timing pending |
| Protected boundary | Eight operations HOLD, five scoped generic panels, 58-file textual screening; receipt never durable | Source boundary retained; not production security assurance |
| Defect disposition | S07-01 patched test-only; historical widget defects verified at prior baseline | New test verification pending |
| Residual risk acceptance | RR01–RR12, original mandatory gates | Pending; no waiver |
| Production | 0/950, both providers/P01–08 HOLD, EG01/02 not passed EG03 not ready | Not authorized |
## Required next checkpoint
1. Existing authorized cached SDK workspace only: exact current source/test revision, clean analyzer and full suite, expected 157. No acquisition/install/resolver, no H0–H2 rerun. If failures, concrete fix and retest; record generic output with tested SHA, no personal paths.
2. Independent bounded synthetic acceptance review: natural journeys for available functions, HOLD cases explicitly unavailable, focus/keyboard/large text/orientation/screen-reader on authorized existing devices; record defects and retest. Do not treat missing device/reviewer as pass.
3. Owner reviews residual risks and decides bounded reviewer-only alpha sign-off after applicable evidence. Full V1 feature acceptance remains separate; preserve all 25 included capabilities and original gates. No automatic transition to DEV06 protected integration. Remaining exact domain/content review and Lane A admission depend on original prerequisites and separate authority.
## Deliverables
- ISA-07.1 edd8fece203b8fd192f96afbd620e5cc568d038b — [baseline](ISA_07_1_BASELINE_RECONCILIATION.md)
- ISA-07.2 c8191032e870c00eba37f8b35c46d2e56f711d7e — [feature audit v2](NONPRODUCTION_FEATURE_COMPLETENESS_AUDIT_V2.md)
- ISA-07.3 e86b055271aa94f5ce63edc350099726033ac6fc — [integrated review](ISA_07_3_INTEGRATED_ACCEPTANCE_REVIEW.md)
- ISA-07.4 5172b9fd833f2c59c15edec7d7d6d1eff4081604 — [security boundary](ISA_07_4_SECURITY_BOUNDARY_REVIEW.md)
- ISA-07.5 2aaa27cd2c8958f3608629953d1ae6e55ce4a419 — [defects and risks](ISA_07_5_DEFECT_RESIDUAL_RISK_REGISTER.md)
- ISA-07.6 this commit — decision, no additional runtime/test changes.
H0–H2 owner-assumed/deferred; 20 TF/14 EB/10 DD/6 EC/R17 open. No provider acquisition/install/adoption/trial, native security, production DDL, CI/signing, spending or real data. Graphite & Volt, modularity, accessibility intent, feature scope and context registry retained. No new domain policy/automatic escalation. No claim of full feature completeness, independent review, actual protected security, alpha acceptance or production readiness.


2026-12-02 follow-up: [Alpha closure evidence receipt](ISA_07_ALPHA_CLOSURE_EVIDENCE.md). Owner reports clean analyzer (2.2s), 157 tests passed (9s), and all nine walkthrough checklist categories OK. Count reconciled; exact tested SHA not included in console output. RR01 reported regression satisfied subject to provenance; RR02/RR03 owner walkthrough positive, independent evidence pending. Formal alpha sign-off remains deferred; no residual-risk waiver or production gate closure.


2026-12-02: [IARC targeted source review](IARC_SOURCE_REVIEW.md) and [residual-risk acceptance packet](IARC_RESIDUAL_RISK_ACCEPTANCE_PACKET.md). Owner positive evidence accepted; source second pass delivered, no new code/test changes. Formal alpha sign-off remains deferred pending tested-copy provenance, independent human evidence and explicit bounded risk acceptance; all production gates unchanged.


2026-12-02: [Simulator receipt and domain lane authorization](IARC_SIMULATOR_RECEIPT_AND_DOMAIN_LANE_AUTHORIZATION.md). Owner reports all nine groups Pass on named simulator and revision, observations not recorded; independent evidence and alpha sign-off remain pending. Domain/content desk work authorized; no production gate closure.

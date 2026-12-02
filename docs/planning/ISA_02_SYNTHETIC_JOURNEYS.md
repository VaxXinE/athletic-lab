# ISA-02 — End-to-end synthetic journey reconciliation
2026-12-02; input 3cf9242e1ad4ce2f1cfc6d7f7536e7c0595ff63d. Five new regression declarations in sandbox/dev01/test/isa_journey_test.dart: three coordinator integration sequences and two widget application journeys. No external packages, emulator, native or provider operation. All tests NOT RUN; authored expectations, not runtime results. Test scope mapped to UX03 J01–J21, not full product acceptance, no new mandatory IDs. ISA-JA–JE local scenario labels only. Source-level trace:
| UX03 | Authored journey / existing source | Explicit limit |
|---|---|---|
| J01 | JC | Synthetic lock/help/recovery routing; not native concealment |
| J02 | JA, JD | Sequential onboarding; no actual profile |
| J03 | JA, JD, JE | Explicit start, paused/hold handling; no eligibility proof |
| J04 | JA | Candidate ceiling and optional decline/defer; no applied program |
| J05 | Existing DEV03/catalog tests | Candidate guide navigation only; reviewed content absent |
| J06 | JA, JD | Typed partial/complete fixture, no durable confirmation |
| J07 | JA | Monotonic demo and uncertainty; no cue/reconstruction |
| J08 | JA, JE | Explicit paused finish, draft disposition, no implicit resume |
| J09 | JA | Gear fixture only; actual profile/priorities absent |
| J10 | JB | Stale review/acknowledge; no L2 authority or application |
| J11 | JB | Sport provenance and AU coverage; match policy pending |
| J12 | JB, JD | Effective snapshot and adjacent comparison; no reviewed metric coverage |
| J13 | JB, JD | Known-field correction, original retained; no durable transaction |
| J14 | JB | Mass fixture only; reviewed jump method pending |
| J15 | JC + existing theme/help tests | Safe help and theme only; actual reminders/help content pending |
| J16 | JE | HOLD-only export; no backup/verify |
| J17 | JC | HOLD-only restore; no actual activation |
| J18 | JC | Simulated lock; no native proof |
| J19 | HOLD only / existing CP-B7 registry tests | No rotation/recovery operation |
| J20 | HOLD only / existing CP-B7 registry tests | Reviewer reset is volatile fixture reset, not protected deletion |
| J21 | JA, JC | Draft preservation and timer uncertainty; no durable uncertain write |
## Expected reference outcomes
JA: 14 slots, 1 complete, 1 partial, 12 pending; draft blocks finish until explicit discard, known partial mass retained, warmup reported separately, no cooldown inference. Timer interrupted after tab switch. JB: two complete shared sets at 5000g, reps 12 then 10 => -2; correction to 13 => +1, original 10 retained; stale revision rejected. Four synthetic sport events observed 12 contacts, estimated 12, one observed zero, one unknown; AU numerator 18000 /60, 2/4 known. Body mass observation does not change review stamp. JC: lock pauses and preserves volatile draft, denies private mutation; explicit resume, scoped HOLD, recovery fixture reset (not real recovery). JD: actual widget journey onboarding -> shared record -> summary -> history correction; original 12 and effective 13 displayed. JE: hold from active readiness -> explicit paused finish without resume -> protected export HOLD. All expect permanent protected boundary; no true auth, encrypted storage or product acceptance.
## Verification and next action
ISA-01 five new tests and ISA-02 five new tests, prior 123 declarations -> 133 expected. Current SDK unavailable; source checks, exact remote readback and counts only; no claim of analyzer/compile/test result. Run full existing cached SDK suite at exact revision, then fix actual failures before alpha acceptance. Independent QA, 21 natural production journeys, 950 product checks, full feature completion and R17 still open. ISA-03+ not authorized. H0–H2 owner-assumed/deferred; both providers and P01–08 HOLD, 20 TF/14 EB/10 DD/6 EC/R17 open, EG01/02 not passed, EG03 not ready. No acquisition/install/resolution, provider trial, native security, CI/signing, production data or spending. Existing scope and Graphite & Volt unchanged.

2026-12-02 follow-up: [local SDK verification](ISA_SDK_VERIFICATION.md) reports clean analysis and 133/133 sandbox tests passed after one constructor fix. The earlier pending statement remains the historical ISA-02 delivery state; production and independent QA remain open.

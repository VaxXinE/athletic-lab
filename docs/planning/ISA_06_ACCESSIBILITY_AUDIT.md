# ISA-06 source accessibility audit and ISA-07 evidence preparation
2026-12-02. Pinned input a5c2319b27bda3d62b54b2089c87b60815bf11a9. Scope: source-level review, not rendered audit or device acceptance. 45 unique registry IDs, all declared links resolve, structural reachability 45/45 using explicit root/session entrances; no route or auth proof. Graphite & Volt unchanged. All context dispositions below remain nonproduction.
| Context | Scope | Source disposition |
|---|---|---|
| boot | safe | Safe fixture entry, no actual storage check |
| locked | safe | Explicit reviewer-only ready transition, no native auth |
| recovery | safe | Help and reset fixture only |
| maintenance | safe | Help and reset fixture only |
| public-help | safe | Local safe help and back |
| setup-profile | bootstrap | Optional choices; no real data |
| setup-gear | bootstrap | Unknown rating notice, no clearance |
| setup-plan | bootstrap | Candidate template only |
| home | privatePreview | Training CTA and readiness links |
| readiness | privatePreview | Regional report and explicit hold |
| program | privatePreview | Candidate day review and navigation |
| plan-detail | privatePreview | Candidate ceiling/rows; no apply |
| cycle-review | privatePreview | Read-only week review |
| plan-edit | privatePreview | Before/after draft, stale/decline/defer |
| catalog | privatePreview | Searchable unreviewed candidate metadata |
| guide | privatePreview | Exact active slot ID or explicitly absent; no reviewed instruction |
| sport-schedule | privatePreview | Candidate schedule and unknown match time |
| sport-log | privatePreview | Capture/cancel and provenance filters |
| train | privatePreview | Primary start/resume first; optional roster; paused finish |
| active | session | Focus, primary record, expandable roster; global stop |
| set-entry | session | Actual fields before optional RIR; explicit record/skip/discard |
| rest | session | Slot-linked visual timer; uncertainty; no cue |
| session-actions | session | Pause/explicit finish; drafts block |
| summary | privatePreview | Synthetic snapshot only |
| decision-review | privatePreview | HOLD, stale review; no effect |
| progress | privatePreview | Report/history/measurement navigation |
| metric-detail | privatePreview | Read-only coverage and filter |
| history | privatePreview | Effective snapshots, display-only filters |
| history-detail | privatePreview | Original/effective values and RIR |
| correct-actual | privatePreview | Known field correction with revision guard |
| measurements | privatePreview | Optional grams and delta; no jump trend |
| profile | privatePreview | Synthetic preferences and protected links |
| equipment | privatePreview | Arithmetic only; no physical eligibility |
| goals | privatePreview | Synthetic interests; no applied priorities |
| preferences | privatePreview | Theme menu; memory only |
| backup | privatePreview | HOLD parent; links only |
| export | scoped | Scoped HOLD; no writer |
| import | privatePreview | HOLD parent; links only |
| restore-preview | scoped | Scoped HOLD; no activate |
| security | privatePreview | HOLD parent; links only |
| key-rotation | scoped | Scoped HOLD; no native proof |
| data-management | privatePreview | HOLD parent; links only |
| deletion-preview | scoped | Scoped HOLD; no deletion |
| reset-confirm | scoped | Scoped HOLD; no reset |
| help-credits | privatePreview | Placeholder; reviewed content pending |
## Selected opaque palette contrast arithmetic
WCAG relative luminance formula applied to unchanged source token pairs, rounded only for display. Selected text pairs target 4.5:1, focus/border reference 3:1. These are token checks, not actual widget/accessibility compliance. Opacity, disabled colors, focus/adjacent controls, system chrome and semantic tree still require inspection.
| Theme | Pair | Ratio |
|---|---|---:|
| dark | text/canvas | 17.05:1 |
| dark | text/surface | 15.32:1 |
| dark | muted/surface | 9.16:1 |
| dark | onAccent/accent | 13.02:1 |
| dark | warning/raised | 10.09:1 |
| dark | danger/raised | 7.22:1 |
| dark | info/raised | 8.60:1 |
| dark | focus/surface | 13.08:1 |
| dark | border/surface | 4.08:1 |
| light | text/canvas | 15.17:1 |
| light | text/surface | 16.49:1 |
| light | muted/surface | 7.20:1 |
| light | onAccent/accent | 7.67:1 |
| light | warning/raised | 5.77:1 |
| light | danger/raised | 6.05:1 |
| light | info/raised | 5.76:1 |
| light | focus/surface | 7.67:1 |
| light | border/surface | 4.29:1 |
## Test count reconciliation
Owner output clean analyzer 2.1s and +137 passed 8s, exact tested revision/copy not supplied. Remote baseline 93f3269 independently counted in 36 files, 149 literal declarations. No assumption why 12 differ. No skipped/removed tests introduced. Per-file declaration inventory:
| File stem (test/<stem>_test.dart) | Count |
|---|---:|
| app_shell | 3 |
| component_gallery | 3 |
| component_library | 10 |
| cp_body_mass | 2 |
| cp_candidate_roster | 3 |
| cp_equipment | 4 |
| cp_integrated_accessibility | 4 |
| cp_multiset_roster | 5 |
| cp_plan_edit | 2 |
| cp_session_lifecycle | 3 |
| cp_sport_comparison | 4 |
| design_tokens | 3 |
| dev03_shell | 5 |
| dev04_logger_widget | 1 |
| dev05_reconciliation | 3 |
| dev05_review_widget | 1 |
| dev06_boundary | 3 |
| fixture_storage_ports | 15 |
| isa_analytics_completion | 5 |
| isa_feature_widget | 3 |
| isa_journey | 5 |
| isa_profile_program_equipment | 4 |
| isa_regression | 5 |
| isa_workout_completion | 4 |
| preview_navigation | 11 |
| sample_assistant | 2 |
| sample_catalog | 3 |
| sample_evidence | 3 |
| sample_history_metrics | 4 |
| sample_program | 2 |
| sample_readiness | 2 |
| sample_rest | 4 |
| sample_review | 5 |
| sample_sport | 3 |
| sample_workout | 5 |
| training_values | 5 |
New ISA-06 declarations: four in isa_accessibility_usability_test plus exact guide regression (5), one added to cp_integrated_accessibility (5 vs 4). Expected current total 155 in 37 files. Counts are source counts, not runner discovery. Prior verified baseline 133/133 dc7c646 separate. New source not executed; no Flutter/Dart on assistant PATH. Owner can compare repository SHA, clean source/test diff and exact source/test copy in existing authorized temporary workspace, then no-pub analyzer/full suite. Never overwrite owner's uncommitted work or install/resolve missing dependencies. Do not share private paths.

## ISA-07 acceptance preparation (not authorization or acceptance)
- Current revision exact clean analyzer and full test run with reconciliation of expected count; actual result and retest of failures pending.
- 40 non-root contexts × 6 configurations = 240 planned widget visits; 5 root contexts × 6 = 30 added planned root visits, total 270 matrix visits, not executed in this increment. Existing CP-B7 separate tests retained. Portrait widths 320/390/768 with 2x/1x/2x, both themes. Actual keyboard-inset/stop and selected-slot interactions authored separately. No real-device/landscape/extreme-inset/VoiceOver/TalkBack verification; physical layout and focus traversal remain gaps.
- Actual natural journey timings, error/empty states, independent accessibility review, device parity, and no safety stop regression pending. Do not infer UX acceptance from source graph.
- Source usability changes: primary start/record before optional roster, paused shortcut under hold, focus release and scroll dismissal, remove static previous metrics, exact active guide candidate ID; no instruction eligibility or new policy.
- F01–25 selected scope (17 Must + 8 included Should) unchanged, no fully implemented claim; original feature audit and residual scope still apply. No production authority; both providers/P01–08 HOLD, 20 TF/14 EB/10 DD/6 EC/R17 open, EG01/02 not passed EG03 not ready, 0/950 product checks. H0–H2 deferred. No acquisition, install, provider trial, native security, CI, signing, real data or expenditure. Alpha acceptance remains NOT READY.

## 2026-12-02 SDK follow-up
Starting from `81583a4`, the existing Flutter 3.47.4 / Dart 3.13.3 setup ran `flutter analyze --no-pub` cleanly. The first full `flutter test --no-pub` run had 150 passes and five widget failures. The failures came from a colored `PreviewPanel` hiding `ListTile` ink and from `PageStorage` sharing one key between scroll offsets (`double`) and expansion state (`bool`). The panel now supplies its own `Material` surface, and expansion tiles and text inputs have separate storage keys. Final verification: analyzer **No issues found**; full suite **155/155 passed**. No dependency resolution, native build, device test, independent QA, or production acceptance check was performed. Earlier source-only and acceptance-preparation statements above remain historical.

## Owner evidence receipt and checkpoint reconciliation
2026-12-02: Owner supplied `flutter analyze --no-pub`: No issues found! (ran in 2.0s), and `flutter test --no-pub`: 00:08 +155: All tests passed! The latest repository source follow-up `e8dcad6e005ed70ba2638c0384a595df10d0ce55` records the matching 155/155 outcome following Material surface and PageStorage fixes. Remote comparison to 81583a4 shows no changed test files. The expected 155 declarations and reported count now agree; the earlier 137-run discrepancy's cause is not established. The owner console excerpt alone does not establish its exact tested SHA; the repository follow-up provides revision-linked evidence. SDK checkpoint recorded as passed per owner/repository evidence, not independently rerun by assistant. Actual OS accessibility, real-device layout, natural journey timings, independent QA, full feature completeness and production verification remain pending. ISA-07 bounded acceptance review requires separate owner authority; this receipt is not alpha acceptance or gate closure. All original protected boundaries and zero-cost constraints remain unchanged.


2026-12-02: [ISA-07 owner authorization](ISA_07_OWNER_AUTHORIZATION.md). Verified SDK baseline accepted; bounded acceptance review authorized, no gate waiver.

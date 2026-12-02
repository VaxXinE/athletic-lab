# UX06 — High-fidelity static UI design v1.0 (provisional)
2026-12-02; pinned UX05 owner-approved commit 02604267a56fcdbbe6b8be45c7253a9abf807702. Preserve Graphite & Volt exact color tokens, 45 IA contexts, 21 UX03 journeys, 51 UC incl UC51 deferred, 26 component families, 20 state contracts. Design boards only: no UX07, Flutter, backend, cryptographic execution, Figma, production brand or media, spend, freeze. No private data.
## Artboard index
Each board has individual 390 × 844 logical frames, no final route count implied. Dark and light variants are separately authored from same semantic content and approved theme values. Static labels represent design intentions, not working controls or service state.
| Board | Contexts / variants | Dark | Light |
|---|---|---|---|
| 01-safe-and-setup | boot, locked, recovery, maintenance, public-help, setup-profile, setup-gear, setup-plan | [SVG](ux06/dark/01-safe-and-setup.svg) | [SVG](ux06/light/01-safe-and-setup.svg) |
| 02-daily-and-program | home, readiness, program, plan-detail, cycle-review, plan-edit | [SVG](ux06/dark/02-daily-and-program.svg) | [SVG](ux06/light/02-daily-and-program.svg) |
| 03-library-and-sport | catalog, guide, sport-schedule, sport-log | [SVG](ux06/dark/03-library-and-sport.svg) | [SVG](ux06/light/03-library-and-sport.svg) |
| 04-workout | train, active, set-entry, rest, session-actions, summary | [SVG](ux06/dark/04-workout.svg) | [SVG](ux06/light/04-workout.svg) |
| 05-adaptation-and-progress | decision-review, progress, metric-detail, history, history-detail, correct-actual, measurements | [SVG](ux06/dark/05-adaptation-and-progress.svg) | [SVG](ux06/light/05-adaptation-and-progress.svg) |
| 06-profile-and-backup | profile, equipment, goals, preferences, backup, export, import | [SVG](ux06/dark/06-profile-and-backup.svg) | [SVG](ux06/light/06-profile-and-backup.svg) |
| 07-security-and-data | restore-preview, security, key-rotation, data-management, deletion-preview, reset-confirm, help-credits | [SVG](ux06/dark/07-security-and-data.svg) | [SVG](ux06/light/07-security-and-data.svg) |
| 08-workout-states | home-held, set-uncertain, set-committed, active-paused, timer-uncertain, decision-stale | [SVG](ux06/dark/08-workout-states.svg) | [SVG](ux06/light/08-workout-states.svg) |
| 09-data-and-logging-states | progress-empty, progress-recalculating, backup-unverified, restore-failed, cleanup-pending, unilateral-partial | [SVG](ux06/dark/09-data-and-logging-states.svg) | [SVG](ux06/light/09-data-and-logging-states.svg) |
| 10-mode-logging | timed-entry, bodyweight-entry, bilateral-entry, carry-entry, jump-entry, warmup-entry | [SVG](ux06/dark/10-mode-logging.svg) | [SVG](ux06/light/10-mode-logging.svg) |
## Key decisions and limits
- Focused active exercise: keep target, comparable previous and actual draft separate; prominent confirm and immediate physical stop, session overview and exact guide remain accessible. Mode-specific alternatives supplement generic logging without inventing final registries.
- Five tab shell in authorized canonical branches only; detail/context surfaces return to origin. Persistent resume when an active session exists remains required (represented by train and paused variant; not shown in every branch example). No private tabs or private values in safe root. Native prompts/pickers are external, not reproduced.
- Home held state blocks start. Program, sports observations, readiness and recommendations stay fact/guard-based, no automatic phase upgrade, no clearance or unsafe override. L2 preview example is not a prescription; stale, accepted vs applied remain distinct contract states.
- Charts show explicitly labeled synthetic comparable observations with values, units and coverage; no 1RM, recovery score or invented real records. No anatomical artwork; guide uses placeholder awaiting qualified content review.
- Backup written-unverified and receipt separate; protected restore preview and activation proofs separate, no merge, resurrection warning; destructive scope and cleanup pending. Key rotation currently shown held pending prerequisites. FV05 verify intent and recovery-specific eligibility remain unresolved.
- High-fidelity static specimens use system font fallback, 390 × 844 reference only; logical sizes and icon glyphs are provisional (some compact typography, combined controls and glyphs need refinement). Reflow, scroll, keyboard-safe layout, 48 logical touch targets, focus, light/dark rendered contrast, persistent resume and independent stop require later UX07/08 and implementation checks. Some multi-option actions (Tolak/Tunda, guide/overview) are grouped labels in artboards, not a final control contract. No fake interactive affordance in deliverable.
- 18 additional visual variants are representative, not exhaustive coverage of every error/state on every screen. All UX03/04/05 state contracts remain mandatory including unillustrated cases. No production feature added, removed or activated.
## Design acceptance
45 context frames plus 18 representative variants in each theme = 126 static frames across 20 boards. Structural checks: exact context set from UX05, unique theme/id pairs, board membership, safe-root no tab, calculated vertical content/footer non-overlap and no scripts/external references. Geometry check uses declared block extents, not rendered font measurement. No independent render inspection, native screen sizing, accessibility testing, device or user testing, app build or runtime. 56 UX05 contrast pairs remain token-level evidence only. Owner review before UX07 separate authorization.
[Trace and review](UX06_TRACEABILITY_AND_REVIEW.md) · [Design data](UX06_SCREEN_SPECIFICATIONS.json).


2026-12-02: [Owner approval](UX06_OWNER_APPROVAL.md) recorded. Static baseline remains provisional; UX07 authorized, independent visual and device QA pending.

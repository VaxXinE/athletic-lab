# UX06 — Context traceability and review
2026-12-02; 02604267a56fcdbbe6b8be45c7253a9abf807702. Exact context/scope/UC/component references inherited from UX05, no new feature, requirement, test or route ID. Frame IDs are design labels only.
| Context | Scope | Existing UC | UX05 families | Dark / light board |
|---|---|---|---|---|
| boot | safe | UC01 | Shell, State surface, Help content | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| locked | safe | UC02, UC03 | Shell, State surface, Protected action panel, Help content | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| recovery | safe | UC01, UC02, UC44, UC50 | Shell, State surface, Help content | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| maintenance | safe | UC01, UC39, UC42, UC44, UC46, UC47 | Shell, State surface, Secondary action | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| public-help | safe | UC50 | Help content, Top bar | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| setup-profile | bootstrap | UC04, UC05, UC06 | Top bar, Input, Selection, Primary action, Status message | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| setup-gear | bootstrap | UC04, UC07, UC12 | Top bar, Input, Section list, Primary action, Status message | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| setup-plan | bootstrap | UC04, UC09, UC13, UC15 | Top bar, Session card, Decision delta, Primary action, Status message | [D](ux06/dark/01-safe-and-setup.svg) / [L](ux06/light/01-safe-and-setup.svg) |
| home | private | UC08, UC09, UC10, UC19, UC37 | Shell, Session card, Status message, Primary action, Section list, Backup receipt | [D](ux06/dark/02-daily-and-program.svg) / [L](ux06/light/02-daily-and-program.svg) |
| readiness | private | UC06, UC09 | Input, Selection, Status message, Safety stop, Primary action | [D](ux06/dark/02-daily-and-program.svg) / [L](ux06/light/02-daily-and-program.svg) |
| program | private | UC13, UC15 | Shell, Selection, Session card, Section list, Top bar | [D](ux06/dark/02-daily-and-program.svg) / [L](ux06/light/02-daily-and-program.svg) |
| plan-detail | private | UC09, UC12, UC13, UC14 | Session card, Section list, Guide panel, Secondary action | [D](ux06/dark/02-daily-and-program.svg) / [L](ux06/light/02-daily-and-program.svg) |
| cycle-review | private | UC15, UC14, UC27 | Decision delta, Metric card, Status message, Secondary action | [D](ux06/dark/02-daily-and-program.svg) / [L](ux06/light/02-daily-and-program.svg) |
| plan-edit | private | UC12, UC14, UC23 | Input, Selection, Decision delta, Primary action | [D](ux06/dark/02-daily-and-program.svg) / [L](ux06/light/02-daily-and-program.svg) |
| catalog | private | UC16 | Input, Selection, Section list, State surface | [D](ux06/dark/03-library-and-sport.svg) / [L](ux06/light/03-library-and-sport.svg) |
| guide | private | UC17 | Guide panel, Top bar, Status message | [D](ux06/dark/03-library-and-sport.svg) / [L](ux06/light/03-library-and-sport.svg) |
| sport-schedule | private | UC31, UC09 | Section list, Sport log, Status message, Secondary action | [D](ux06/dark/03-library-and-sport.svg) / [L](ux06/light/03-library-and-sport.svg) |
| sport-log | private | UC32, UC31 | Sport log, Input, Selection, Primary action | [D](ux06/dark/03-library-and-sport.svg) / [L](ux06/light/03-library-and-sport.svg) |
| train | private | UC09, UC18, UC19, UC24 | Shell, Session card, Status message, Primary action | [D](ux06/dark/04-workout.svg) / [L](ux06/light/04-workout.svg) |
| active | session | UC19, UC20, UC21, UC22, UC23, UC24, UC25, UC26 | Exercise focus, Session overview, Set entry, Timer, Safety stop, Status message | [D](ux06/dark/04-workout.svg) / [L](ux06/light/04-workout.svg) |
| set-entry | session | UC20, UC21 | Set entry, Input, Primary action, State surface, Safety stop | [D](ux06/dark/04-workout.svg) / [L](ux06/light/04-workout.svg) |
| rest | session | UC26 | Timer, Safety stop, Secondary action, Status message | [D](ux06/dark/04-workout.svg) / [L](ux06/light/04-workout.svg) |
| session-actions | session | UC22, UC23, UC24, UC25, UC06 | Session overview, Safety stop, Secondary action, Status message | [D](ux06/dark/04-workout.svg) / [L](ux06/light/04-workout.svg) |
| summary | private | UC25, UC27, UC29, UC33, UC35 | Metric card, Section list, Decision delta, Status message | [D](ux06/dark/04-workout.svg) / [L](ux06/light/04-workout.svg) |
| decision-review | private | UC10, UC11, UC14, UC23, UC27, UC28, UC29, UC30 | Decision delta, Primary action, Secondary action, Status message | [D](ux06/dark/05-adaptation-and-progress.svg) / [L](ux06/light/05-adaptation-and-progress.svg) |
| progress | private | UC33 | Shell, Metric card, Chart/table, Section list, State surface | [D](ux06/dark/05-adaptation-and-progress.svg) / [L](ux06/light/05-adaptation-and-progress.svg) |
| metric-detail | private | UC33 | Metric card, Chart/table, Selection, Status message | [D](ux06/dark/05-adaptation-and-progress.svg) / [L](ux06/light/05-adaptation-and-progress.svg) |
| history | private | UC33, UC35 | Section list, Selection, State surface | [D](ux06/dark/05-adaptation-and-progress.svg) / [L](ux06/light/05-adaptation-and-progress.svg) |
| history-detail | private | UC35 | History revision, Guide panel, Secondary action | [D](ux06/dark/05-adaptation-and-progress.svg) / [L](ux06/light/05-adaptation-and-progress.svg) |
| correct-actual | private | UC36 | History revision, Input, Primary action, State surface | [D](ux06/dark/05-adaptation-and-progress.svg) / [L](ux06/light/05-adaptation-and-progress.svg) |
| measurements | private | UC34, UC33 | Input, Selection, Primary action, Secondary action | [D](ux06/dark/05-adaptation-and-progress.svg) / [L](ux06/light/05-adaptation-and-progress.svg) |
| profile | private | UC05, UC06, UC11, UC48 | Shell, Section list, Top bar | [D](ux06/dark/06-profile-and-backup.svg) / [L](ux06/light/06-profile-and-backup.svg) |
| equipment | private | UC07, UC12 | Input, Section list, Status message, Primary action | [D](ux06/dark/06-profile-and-backup.svg) / [L](ux06/light/06-profile-and-backup.svg) |
| goals | private | UC11, UC14 | Input, Selection, Decision delta, Secondary action | [D](ux06/dark/06-profile-and-backup.svg) / [L](ux06/light/06-profile-and-backup.svg) |
| preferences | private | UC48, UC49 | Selection, Input, Primary action | [D](ux06/dark/06-profile-and-backup.svg) / [L](ux06/light/06-profile-and-backup.svg) |
| backup | private | UC37, UC38, UC39, UC40 | Backup receipt, Protected action panel, Primary action, Secondary action | [D](ux06/dark/06-profile-and-backup.svg) / [L](ux06/light/06-profile-and-backup.svg) |
| export | scoped | UC38, UC39 | Backup receipt, Protected action panel, Input, State surface | [D](ux06/dark/06-profile-and-backup.svg) / [L](ux06/light/06-profile-and-backup.svg) |
| import | private | UC40 | Protected action panel, State surface, Secondary action | [D](ux06/dark/06-profile-and-backup.svg) / [L](ux06/light/06-profile-and-backup.svg) |
| restore-preview | scoped | UC41, UC42 | Restore review, Protected action panel, Primary action, Secondary action | [D](ux06/dark/07-security-and-data.svg) / [L](ux06/light/07-security-and-data.svg) |
| security | private | UC43, UC44, UC03 | Protected action panel, Section list, Status message | [D](ux06/dark/07-security-and-data.svg) / [L](ux06/light/07-security-and-data.svg) |
| key-rotation | scoped | UC44 | Protected action panel, State surface, Primary action | [D](ux06/dark/07-security-and-data.svg) / [L](ux06/light/07-security-and-data.svg) |
| data-management | private | UC45, UC46, UC47 | Section list, Destructive review, Secondary action | [D](ux06/dark/07-security-and-data.svg) / [L](ux06/light/07-security-and-data.svg) |
| deletion-preview | scoped | UC45, UC46 | Destructive review, Protected action panel, Primary action, State surface | [D](ux06/dark/07-security-and-data.svg) / [L](ux06/light/07-security-and-data.svg) |
| reset-confirm | scoped | UC47 | Destructive review, Protected action panel, Primary action, State surface | [D](ux06/dark/07-security-and-data.svg) / [L](ux06/light/07-security-and-data.svg) |
| help-credits | private | UC50 | Help content, Section list, Top bar | [D](ux06/dark/07-security-and-data.svg) / [L](ux06/light/07-security-and-data.svg) |
## Representative additional states and modes
| Variant | Parent context | Board |
|---|---|---|
| home-held | home | [D](ux06/dark/08-workout-states.svg) / [L](ux06/light/08-workout-states.svg) |
| set-uncertain | set-entry | [D](ux06/dark/08-workout-states.svg) / [L](ux06/light/08-workout-states.svg) |
| set-committed | set-entry | [D](ux06/dark/08-workout-states.svg) / [L](ux06/light/08-workout-states.svg) |
| active-paused | active | [D](ux06/dark/08-workout-states.svg) / [L](ux06/light/08-workout-states.svg) |
| timer-uncertain | rest | [D](ux06/dark/08-workout-states.svg) / [L](ux06/light/08-workout-states.svg) |
| decision-stale | decision-review | [D](ux06/dark/08-workout-states.svg) / [L](ux06/light/08-workout-states.svg) |
| progress-empty | progress | [D](ux06/dark/09-data-and-logging-states.svg) / [L](ux06/light/09-data-and-logging-states.svg) |
| progress-recalculating | progress | [D](ux06/dark/09-data-and-logging-states.svg) / [L](ux06/light/09-data-and-logging-states.svg) |
| backup-unverified | backup | [D](ux06/dark/09-data-and-logging-states.svg) / [L](ux06/light/09-data-and-logging-states.svg) |
| restore-failed | recovery | [D](ux06/dark/09-data-and-logging-states.svg) / [L](ux06/light/09-data-and-logging-states.svg) |
| cleanup-pending | maintenance | [D](ux06/dark/09-data-and-logging-states.svg) / [L](ux06/light/09-data-and-logging-states.svg) |
| unilateral-partial | set-entry | [D](ux06/dark/09-data-and-logging-states.svg) / [L](ux06/light/09-data-and-logging-states.svg) |
| timed-entry | set-entry | [D](ux06/dark/10-mode-logging.svg) / [L](ux06/light/10-mode-logging.svg) |
| bodyweight-entry | set-entry | [D](ux06/dark/10-mode-logging.svg) / [L](ux06/light/10-mode-logging.svg) |
| bilateral-entry | set-entry | [D](ux06/dark/10-mode-logging.svg) / [L](ux06/light/10-mode-logging.svg) |
| carry-entry | set-entry | [D](ux06/dark/10-mode-logging.svg) / [L](ux06/light/10-mode-logging.svg) |
| jump-entry | set-entry | [D](ux06/dark/10-mode-logging.svg) / [L](ux06/light/10-mode-logging.svg) |
| warmup-entry | set-entry | [D](ux06/dark/10-mode-logging.svg) / [L](ux06/light/10-mode-logging.svg) |
21 journeys retain inherited UX04/UX05 trace; no independent semantic proof. UC51 CSV deferred; all 17 Must and 8 included slices retain original scope; other excluded/deferred slices not activated. Review checklist: actual text clipping and layout reflow (320/390/wide/200% and OS max), readable controls/labels and focus, compare dark/light, user discovers resume/overview/guide/stop, ordinary eligible start <=3 measured selections without guard bypass; check per-mode inputs, no guessed values; actual receipts and uncertain writes; timer clock uncertainty; L2 decline/defer separate controls; lock concealment; protected native auth; restore and deletion transitions; local/offline and accessibility. Link existing UX03 AST and UX04 state atlas; no new test IDs. Not performed at UX06.
H0–H2 DEFERRED BY OWNER; H0 not admitted; H1/H2 not authorized/not run. EG01/02 not passed; EG03 not ready; both providers HOLD; 20 TF/14 EB/10 DD/6 EC/R17 open, 950 planned checks retained, zero executed product tests. No independent QA or technical freeze.

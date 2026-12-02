# UX05 — Contrast calculation and context traceability
2026-12-02; 8b86c5b83d667a15dfd993f0675848f6f6b70d45. Candidate opaque color pair arithmetic only, not product test, render QA or WCAG conformance claim. WCAG sRGB relative luminance: linearize normalized channels at 0.04045, luminance .2126R+.7152G+.0722B, contrast=(lighter+.05)/(darker+.05). Text target >=4.5:1 for all designated text (even large); essential border/focus >=3:1 against designated surfaces. Unrounded values used to decide; shown 2 decimals. No other combinations approved. Focus on accent needs separation/appropriate alternate outline.
| Theme | Foreground | Background | Ratio | Min | Result |
|---|---|---|---:|---:|---|
| dark | text | canvas | 17.05 | 4.5 | PASS |
| dark | text | surface | 15.32 | 4.5 | PASS |
| dark | text | raised | 13.42 | 4.5 | PASS |
| dark | muted | canvas | 10.19 | 4.5 | PASS |
| dark | muted | surface | 9.16 | 4.5 | PASS |
| dark | muted | raised | 8.02 | 4.5 | PASS |
| dark | accent | canvas | 14.56 | 4.5 | PASS |
| dark | accent | surface | 13.08 | 4.5 | PASS |
| dark | accent | raised | 11.45 | 4.5 | PASS |
| dark | success | canvas | 10.76 | 4.5 | PASS |
| dark | success | surface | 9.66 | 4.5 | PASS |
| dark | success | raised | 8.46 | 4.5 | PASS |
| dark | warning | canvas | 12.82 | 4.5 | PASS |
| dark | warning | surface | 11.52 | 4.5 | PASS |
| dark | warning | raised | 10.09 | 4.5 | PASS |
| dark | danger | canvas | 9.18 | 4.5 | PASS |
| dark | danger | surface | 8.25 | 4.5 | PASS |
| dark | danger | raised | 7.22 | 4.5 | PASS |
| dark | info | canvas | 10.93 | 4.5 | PASS |
| dark | info | surface | 9.82 | 4.5 | PASS |
| dark | info | raised | 8.60 | 4.5 | PASS |
| dark | border | canvas | 4.54 | 3.0 | PASS |
| dark | border | surface | 4.08 | 3.0 | PASS |
| dark | border | raised | 3.57 | 3.0 | PASS |
| dark | focus | canvas | 14.56 | 3.0 | PASS |
| dark | focus | surface | 13.08 | 3.0 | PASS |
| dark | focus | raised | 11.45 | 3.0 | PASS |
| dark | onAccent | accent | 13.02 | 4.5 | PASS |
| light | text | canvas | 15.17 | 4.5 | PASS |
| light | text | surface | 16.49 | 4.5 | PASS |
| light | text | raised | 13.90 | 4.5 | PASS |
| light | muted | canvas | 6.62 | 4.5 | PASS |
| light | muted | surface | 7.20 | 4.5 | PASS |
| light | muted | raised | 6.07 | 4.5 | PASS |
| light | accent | canvas | 7.06 | 4.5 | PASS |
| light | accent | surface | 7.67 | 4.5 | PASS |
| light | accent | raised | 6.47 | 4.5 | PASS |
| light | success | canvas | 6.69 | 4.5 | PASS |
| light | success | surface | 7.27 | 4.5 | PASS |
| light | success | raised | 6.13 | 4.5 | PASS |
| light | warning | canvas | 6.30 | 4.5 | PASS |
| light | warning | surface | 6.85 | 4.5 | PASS |
| light | warning | raised | 5.77 | 4.5 | PASS |
| light | danger | canvas | 6.61 | 4.5 | PASS |
| light | danger | surface | 7.18 | 4.5 | PASS |
| light | danger | raised | 6.05 | 4.5 | PASS |
| light | info | canvas | 6.29 | 4.5 | PASS |
| light | info | surface | 6.84 | 4.5 | PASS |
| light | info | raised | 5.76 | 4.5 | PASS |
| light | border | canvas | 3.94 | 3.0 | PASS |
| light | border | surface | 4.29 | 3.0 | PASS |
| light | border | raised | 3.61 | 3.0 | PASS |
| light | focus | canvas | 7.06 | 3.0 | PASS |
| light | focus | surface | 7.67 | 3.0 | PASS |
| light | focus | raised | 6.47 | 3.0 | PASS |
| light | onAccent | accent | 7.67 | 4.5 | PASS |
56/56 calculated pairs pass. Actual rendered contrast, font, interaction states, focus geometry, color-blind chart distinction and accessibility devices not tested. 
## Structural mapping
| UX02 context | Scope | Existing UC | UX05 component families |
|---|---|---|---|
| boot | safe | UC01 | Shell, State surface, Help content |
| locked | safe | UC02, UC03 | Shell, State surface, Protected action panel, Help content |
| recovery | safe | UC01, UC02, UC44, UC50 | Shell, State surface, Help content |
| maintenance | safe | UC01, UC39, UC42, UC44, UC46, UC47 | Shell, State surface, Secondary action |
| public-help | safe | UC50 | Help content, Top bar |
| setup-profile | bootstrap | UC04, UC05, UC06 | Top bar, Input, Selection, Primary action, Status message |
| setup-gear | bootstrap | UC04, UC07, UC12 | Top bar, Input, Section list, Primary action, Status message |
| setup-plan | bootstrap | UC04, UC09, UC13, UC15 | Top bar, Session card, Decision delta, Primary action, Status message |
| home | private | UC08, UC09, UC10, UC19, UC37 | Shell, Session card, Status message, Primary action, Section list, Backup receipt |
| readiness | private | UC06, UC09 | Input, Selection, Status message, Safety stop, Primary action |
| program | private | UC13, UC15 | Shell, Selection, Session card, Section list, Top bar |
| plan-detail | private | UC09, UC12, UC13, UC14 | Session card, Section list, Guide panel, Secondary action |
| cycle-review | private | UC15, UC14, UC27 | Decision delta, Metric card, Status message, Secondary action |
| plan-edit | private | UC12, UC14, UC23 | Input, Selection, Decision delta, Primary action |
| catalog | private | UC16 | Input, Selection, Section list, State surface |
| guide | private | UC17 | Guide panel, Top bar, Status message |
| sport-schedule | private | UC31, UC09 | Section list, Sport log, Status message, Secondary action |
| sport-log | private | UC32, UC31 | Sport log, Input, Selection, Primary action |
| train | private | UC09, UC18, UC19, UC24 | Shell, Session card, Status message, Primary action |
| active | session | UC19, UC20, UC21, UC22, UC23, UC24, UC25, UC26 | Exercise focus, Session overview, Set entry, Timer, Safety stop, Status message |
| set-entry | session | UC20, UC21 | Set entry, Input, Primary action, State surface, Safety stop |
| rest | session | UC26 | Timer, Safety stop, Secondary action, Status message |
| session-actions | session | UC22, UC23, UC24, UC25, UC06 | Session overview, Safety stop, Secondary action, Status message |
| summary | private | UC25, UC27, UC29, UC33, UC35 | Metric card, Section list, Decision delta, Status message |
| decision-review | private | UC10, UC11, UC14, UC23, UC27, UC28, UC29, UC30 | Decision delta, Primary action, Secondary action, Status message |
| progress | private | UC33 | Shell, Metric card, Chart/table, Section list, State surface |
| metric-detail | private | UC33 | Metric card, Chart/table, Selection, Status message |
| history | private | UC33, UC35 | Section list, Selection, State surface |
| history-detail | private | UC35 | History revision, Guide panel, Secondary action |
| correct-actual | private | UC36 | History revision, Input, Primary action, State surface |
| measurements | private | UC34, UC33 | Input, Selection, Primary action, Secondary action |
| profile | private | UC05, UC06, UC11, UC48 | Shell, Section list, Top bar |
| equipment | private | UC07, UC12 | Input, Section list, Status message, Primary action |
| goals | private | UC11, UC14 | Input, Selection, Decision delta, Secondary action |
| preferences | private | UC48, UC49 | Selection, Input, Primary action |
| backup | private | UC37, UC38, UC39, UC40 | Backup receipt, Protected action panel, Primary action, Secondary action |
| export | scoped | UC38, UC39 | Backup receipt, Protected action panel, Input, State surface |
| import | private | UC40 | Protected action panel, State surface, Secondary action |
| restore-preview | scoped | UC41, UC42 | Restore review, Protected action panel, Primary action, Secondary action |
| security | private | UC43, UC44, UC03 | Protected action panel, Section list, Status message |
| key-rotation | scoped | UC44 | Protected action panel, State surface, Primary action |
| data-management | private | UC45, UC46, UC47 | Section list, Destructive review, Secondary action |
| deletion-preview | scoped | UC45, UC46 | Destructive review, Protected action panel, Primary action, State surface |
| reset-confirm | scoped | UC47 | Destructive review, Protected action panel, Primary action, State surface |
| help-credits | private | UC50 | Help content, Section list, Top bar |
45 unique contexts mapped to 26 design families. 21 UX03 journeys inherited via UX04 trace, no additional route/feature. UC51 remains deferred. No semantic proof or R17 independent QA. 950 planned checks, zero executed product tests. EG01/02 NOT PASSED; EG03 NOT READY; 20 TF/14 EB/10 DD/6 EC/R17 OPEN; providers HOLD; H0–H2 deferred; no technical freeze. UX06 requires owner approval.

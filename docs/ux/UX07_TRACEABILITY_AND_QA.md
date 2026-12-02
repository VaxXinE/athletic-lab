# UX07 — Prototype context trace and QA evidence
2026-12-02; baseline e21da0e6de6a67ba2d3b582d5a8406df30e94ac5. Context IDs inherited directly from UX06 (not new app routes). 45 context keys present in prototype, 90 Chromium context/theme visits as reported by local smoke script. Mock navigation and UI coverage only.
| UX06 context | Prototype review destination | Status |
|---|---|---|
| boot | boot | Visited in both themes (mock) |
| locked | locked | Visited in both themes (mock) |
| recovery | recovery | Visited in both themes (mock) |
| maintenance | maintenance | Visited in both themes (mock) |
| public-help | public-help | Visited in both themes (mock) |
| setup-profile | setup-profile | Visited in both themes (mock) |
| setup-gear | setup-gear | Visited in both themes (mock) |
| setup-plan | setup-plan | Visited in both themes (mock) |
| home | home | Visited in both themes (mock) |
| readiness | readiness | Visited in both themes (mock) |
| program | program | Visited in both themes (mock) |
| plan-detail | plan-detail | Visited in both themes (mock) |
| cycle-review | cycle-review | Visited in both themes (mock) |
| plan-edit | plan-edit | Visited in both themes (mock) |
| catalog | catalog | Visited in both themes (mock) |
| guide | guide | Visited in both themes (mock) |
| sport-schedule | sport-schedule | Visited in both themes (mock) |
| sport-log | sport-log | Visited in both themes (mock) |
| train | train | Visited in both themes (mock) |
| active | active | Visited in both themes (mock) |
| set-entry | set-entry | Visited in both themes (mock) |
| rest | rest | Visited in both themes (mock) |
| session-actions | session-actions | Visited in both themes (mock) |
| summary | summary | Visited in both themes (mock) |
| decision-review | decision-review | Visited in both themes (mock) |
| progress | progress | Visited in both themes (mock) |
| metric-detail | metric-detail | Visited in both themes (mock) |
| history | history | Visited in both themes (mock) |
| history-detail | history-detail | Visited in both themes (mock) |
| correct-actual | correct-actual | Visited in both themes (mock) |
| measurements | measurements | Visited in both themes (mock) |
| profile | profile | Visited in both themes (mock) |
| equipment | equipment | Visited in both themes (mock) |
| goals | goals | Visited in both themes (mock) |
| preferences | preferences | Visited in both themes (mock) |
| backup | backup | Visited in both themes (mock) |
| export | export | Visited in both themes (mock) |
| import | import | Visited in both themes (mock) |
| restore-preview | restore-preview | Visited in both themes (mock) |
| security | security | Visited in both themes (mock) |
| key-rotation | key-rotation | Visited in both themes (mock) |
| data-management | data-management | Visited in both themes (mock) |
| deletion-preview | deletion-preview | Visited in both themes (mock) |
| reset-confirm | reset-confirm | Visited in both themes (mock) |
| help-credits | help-credits | Visited in both themes (mock) |
## Smoke evidence
| Check | Observed result |
|---|---|
| 45 contexts × 2 themes | 90 visits, heading present, expected selector context |
| Viewport 390 × 844 | No horizontal document overflow in visited states |
| Ordinary set and timer skip | Confirmed mock receipt, rest -> active |
| Commit uncertain | Reconcile mock receipt before next set |
| Stop, lock and denied unlock | Paused mock session, safe root, denied remains locked |
| Safety hold | Start redirected to readiness |
| Export unverified | Distinct status retained |
| Restore preview denied / authorized | Denied no preview, authorized activation returns paused session |
| Cleanup pending | Review selector restricted, mock completion exits maintenance |
| Browser page errors / external HTTP requests | 0 / 0 observed |
Test used already-installed Chromium + Playwright in assistant environment, no new installs. HTML file navigation unavailable due administrator restriction, tested via set_content. No native device or product tests. Test performed after collapsible reviewer and safe-root status concealment changes. 
Local source SHA-256: 38eb5beadb732a4e97a59788767c683a908f1c7e355c6c3e4821021fe457f44d; transfer validated byte length 33786 and FNV-1a c47ccbe7. 
## UX08 review backlog
Verify real browser file open, mobile text scaling, keyboard/focus, screen readers, safe root and persistent resume, visual fidelity versus UX06, exact per-mode fields, actual vs target, timer clock anomalies, L2 stale/revalidation, full backup/restore/deletion/auth failure matrix, real usability with synthetic tasks. Review incomplete form detail, mock history/recovery and charts before claiming semantic completeness. No mandatory product test IDs added or closed; all gates unchanged.

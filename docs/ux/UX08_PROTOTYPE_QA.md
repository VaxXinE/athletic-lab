# UX08 — Prototype regression evidence
2026-12-02; exact revised local HTML SHA-256 fa0699b58f6368bdf92c7c17935bee87e8d79e8246c6ac5ee68a38519b6359e1; 40,522 UTF-8 bytes including final newline; FNV-1a 926db9b4 used for transfer consistency, not cryptographic trust. Test with existing Chromium and Playwright in assistant environment; no install, production app, CI or user host execution. Direct file navigation blocked by environment administrator; loaded source via set_content in fresh page. All assertions below passed after corrections. Exact test runner, full report and screenshots supplied in review ZIP in conversation; repository records results and source, not binary screenshot files or test runner.
| Assertion | Result |
|---|---|
| initial home | PASS |
| one action start with eligible fixture | PASS |
| heading focus on route change | PASS |
| invalid input focus and accessible error | PASS |
| invalid flag cleared on edit | PASS |
| quick stop within viewport during scroll | PASS |
| mock receipt opens rest | PASS |
| timer ticks | PASS |
| timer skip | PASS |
| mode reference and field consistent | PASS |
| unilateral partial does not invent right side | PASS |
| stop from sticky header pauses | PASS |
| paused reviewer jump cannot bypass resume | PASS |
| explicit resume | PASS |
| uncertain not recorded | PASS |
| reconcile records once | PASS |
| hold pauses and redirects | PASS |
| held cannot enter active | PASS |
| unknown gear has honest CTA | PASS |
| unknown gear blocks start | PASS |
| guide matches selected exercise | PASS |
| recovery cannot jump private | PASS |
| safe help returns to recovery | PASS |
| denied unlock safe root | PASS |
| mock unlock authorized | PASS |
| mock proof revoked when scenario denied | PASS |
| unverified status preserved | PASS |
| deleted fixture hidden from history | PASS |
| deleted fixture chart hidden | PASS |
| deleted detail blocked | PASS |
| denied restore preview revoked | PASS |
| mock restore replaces and pauses | PASS |
| cleanup safe root | PASS |
| cleanup blocks private | PASS |
| reset enters boot after cleanup | PASS |
| first launch profile | PASS |
| light theme toggle | PASS |
| 45 unique context IDs | PASS |
| 270 context/theme/width visits | PASS |
| no horizontal overflow at 320/390/768 | PASS |
| large body text no horizontal document overflow | PASS |
| no page errors | PASS |
| no external HTTP requests | PASS |
## Structural visit method
45 context IDs × 2 themes × 3 viewport widths (320, 390, 768 logical CSS px) = 270. Reset mock state between visits and seed session/setup prerequisites where required; use reviewer-level internal navigation, assert exact route and document scroll width. Not evidence of natural navigation/discoverability, actual tap counts, every field or full user journeys. No browser page errors or HTTP(S) requests observed in this run; not proof of security or all possible runtime behavior. Body font enlarged to 32px for one active-screen check; not complete WCAG resize-text verification. No real crypto/auth/data/file handling. 950 product checks still planned, zero executed. 

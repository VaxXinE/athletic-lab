# UX05 — Component and state specifications (provisional)
2026-12-02; 8b86c5b83d667a15dfd993f0675848f6f6b70d45. Documentation only, no component code or library admission. Names are design identifiers, not new requirements/routes. Use existing UX03/04 authority and states. Component variants describe future behavior, not implemented or tested.
| Component family | Contract |
|---|---|
| Shell | Safe root or authorized five-tab branch shell; current label and persistent resume in authorized branches; no private snapshot/tab on locked/recovery/maintenance. Safe area, text reflow. |
| Top bar | Current context and explicit back; no stale private breadcrumb. Overflow only optional controls; accessible names. |
| Primary action | Min height 56, label imperative, one dominant action per context; pressed/focus/busy/unavailable; no optimistic save or duplicate submit. |
| Secondary action | Outline or text with explicit label, min target 48; decline/defer/back visible; no swipe-only essential actions. |
| Status message | Icon plus text, contextual reason and recovery action; info/success/warning/danger tokens; unknown/held distinct. Not a generic status score. |
| Input | Persistent label, unit, field-level error; locale decimal input, no silent rounding; draft vs actual; keyboard-safe and accessible. |
| Selection | Radio/check/filter chips with semantic selected state; no implied readiness default; minimum 48 hit area, wrap. |
| Section list | Labeled rows, stable grouping, bounded/lazy loading; accessible row and action; distinguish selected and status. |
| Session card | Program/week/phase, readiness and current session status; show resume first; explicit start only after guard. |
| Exercise focus | Current exercise, exact mode/side, target and comparable previous; guide + overview + stop always reachable; no forced sequence. |
| Set entry | Actual draft and units, mode-specific values, partial/unknown/N/A; explicit confirm; same intent reconciliation if uncertain. |
| Session overview | Warmup/work/cooldown roster, pending/partial/skipped/confirmed; select current valid exercise; no duplicate ownership. |
| Timer | Tabular time, visual cue, adjust/skip; optional audio/haptic; uncertain clock -> review; announce transitions not every second. |
| Safety stop | Always visible independent of persistence, no modal blocking physical stop. Save/recovery feedback follows physical action. |
| Decision delta | Exact before/after, reason, evidence and scope, accepted vs applied; L0/L1 informational, L2 explicit approve/decline/defer, L3 hold. |
| Metric card | Metric unit, side, period, comparison eligibility and coverage; observed PR not calculated max; unknown not zero. |
| Chart/table | Axes and unit, non-color series encoding, accessible exact-value table; gaps for unknown, no interpolated or invented data; no prescription from chart. |
| History revision | Original target/date, effective actual, revision; correction produces new revision and invalidates affected data. |
| Guide panel | Reviewed exact variant and text sequence, optional static placeholder; no remote media or unreviewed safe claim. |
| Sport log | Known/estimated/unknown timing/exposure, role and context; no automatic clearance. |
| Protected action panel | Exact scope, consequence and fresh native proof; OS prompt placeholder not imitation; no hidden grants. |
| Backup receipt | Snapshot coverage and readback/receipt separate; written-unverified/uncertain/verified/receipt pending; reminder not reset prematurely. |
| Restore review | Preview proof, exact replace/resurrection warning, separate activation proof; no merge; stale invalid, restored session paused. |
| Destructive review | Explicit scope, irreversible boundary, cancel only before safe commit, cleanup pending; do not suggest automatic reset. |
| State surface | Loading/empty/error/locked/recovery/maintenance/uncertain/recalculating distinct; no personal values before auth; status and appropriate recovery action. |
| Help content | Offline help, accessibility and review/credits status; no raw private diagnostics, no remote sync or account. |
## State variants and content
| State | Presentation | Guard |
|---|---|---|
| Query loading | Loading label or skeleton only in authorized context | No fake zero; safe root generic |
| Empty | Explain no confirmed records and available next action | Not error or unknown |
| Unknown / N/A | Explicit label and reason if available | Never zero or assumed safe |
| Draft | Editable actual draft label | No committed styling |
| Committing / busy | Processing label; prevent new duplicate intent | Physical stop remains available |
| Committed / replayed | Saved receipt status, current set revision | Success only after durable confirmation |
| Commit uncertain | Warning, check/reconcile status | No blind retry or new set |
| Validation | Field error and label | Retain authorized input; focus error |
| Partial / skipped | Explicit reason if applicable, coverage | Not completed or zero |
| Safety hold | Danger icon + scope + stop guidance | No unsafe override; independent of storage |
| Timer uncertain | Review/reset or adjust | No fabricated elapsed |
| Stale proposal / preview | Review again; explain changed context | Invalidate approval, no hidden retry |
| Accepted vs applied | Distinct text states; receipt when applied | L1 internal not L2 approval |
| Recalculating | Label stale only in permitted same context | No stale data as mutation authority |
| Locked / credential missing | Safe shell; native reauth/help | No private tabs or data |
| Key unavailable / integrity failure | Generic recovery; preserve data | Not empty, no automatic reset |
| Written-unverified / receipt pending | Distinct backup status and recovery | No verified badge or reminder reset |
| Restore failure / unsupported | Generic reason; preserve data if safe | No silent merge, stale proof or fallback |
| Cleanup pending / maintenance | Generic progress; cancellation only pre-boundary | No deleted private data or rollback bypass |
| Permission/cue denied | Visual timer remains usable | No gating core on optional permissions |
Interaction variants default/pressed/focus/selected/busy/unavailable/error: use explicit labels, tested colors, outline/shape; no disabled low-contrast essential text; action busy prevents repeat while safety stop always reachable. Focus order follows visible reading order, modal traps only where safe with escape/back, no sticky cover or keyboard overlap. All async states use service evidence. Indonesian-first copy, exercise names international, exact unit with value, explicit optional/unknown. No guilt/persuasion for approval or completion. 
## Review scenarios
Future device checks: VoiceOver/TalkBack, large text and landscape/compact, keyboard/input focus, reduced motion, color vision, sunlight/glare and one-hand use; ordinary eligible start <=3 real interactions, no measured claim. Native proof cancellation, lock concealment, uncertain save, interrupted timer, stale L2, sport unknown, restore auth separation and deletion cleanup linked to existing UX03 AST. No new product test IDs, no actual execution. 

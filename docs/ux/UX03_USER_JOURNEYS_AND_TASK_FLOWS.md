# UX03 — User journeys and task flows v1.0 (provisional)
2026-12-02; pinned 0066f885bb2ddefd258a7160053ad2bbdced923a. Owner explicitly approved Training-Centered Five-Branch Navigation as provisional IA and authorized UX03 and generic documentation push only. Maintain Beranda/Program/Latihan/Progres/Profil, one session owner and safe root, 45 conceptual inventory entries unchanged. No UX04, wireframes/layout/visual identity/Figma/prototype, code, production assets, experiment, install/resolution, CI/build/signing/spend/freeze. H0–H2 deferred, prior H0 narrow owner-only permission unchanged, no results. Zero cash, all gates and both platforms.
## Source and method
Reopened [UX01 principles](UX01_DESIGN_PRINCIPLES_AND_RECOMMENDATIONS.md), [UX02 inventory](UX02_SCREEN_INVENTORY_AND_TRACEABILITY.md), [UX02 guards](UX02_PROTECTED_NAVIGATION_AND_DISCOVERABILITY.md), [PRD](../discovery/MASTER_PRD.md), [architecture](../architecture/MASTER_SYSTEM_ARCHITECTURE.md), [handoff](../feasibility/PROVISIONAL_UX_HANDOFF_REQUIREMENTS.md), [UC contracts](../architecture/APPLICATION_USE_CASE_CONTRACTS.md), [lifecycle](../architecture/APPLICATION_LIFECYCLE_CONCURRENCY.md), [error contracts](../architecture/APPLICATION_ERROR_AND_INTEGRATION.md), [TF07](../feasibility/EG02_TF07_EXACT_DOMAIN_CONTRACT.md), [v0.8 candidate](../feasibility/TF06_TF08_V08_RECONCILED_CONTRACT.md), [FV05](../feasibility/FV05_BACKUP_RESTORE_FEASIBILITY_REVIEW.md), [AST](../qa/APPLICATION_STATE_ACCEPTANCE.md), [atomic matrix](../architecture/MASTER_ATOMIC_TRACEABILITY_MATRIX.md). J labels organize documentary task paths, not new use cases, requirement IDs, test IDs or UI route IDs. Sequences describe intent and observable outcomes, not transaction implementation or final UI layout. No actual users, testing or empirical timings.
## Journey map (hypotheses grounded in product scope)
| Stage | User job | Friction / risk | Design response | Task references |
|---|---|---|---|---|
| Setup | Start without account; understand gear and limits | too many questions, unknown data | required core, optional decline, honest unprescribed preview | J01–02,J09 |
| Prepare | know today and available time | conflicts, missing gear, stale readiness | direct eligible start, clear held reason, alternatives | J03–05,J11 |
| Train | log accurately with limited attention | wrong unit/side, unsafe completion pressure, interruptions | mode-aware draft, explicit confirm, easy stop, timer | J05–08,J21 |
| Reflect | understand what happened | partial looks failed, optimistic save | truthful committed summary and unknown state | J08,J12–13 |
| Adapt | decide future change | opaque advice or implicit acceptance | reason+delta+authority, no coercion | J04,J09–11 |
| Track | understand progress, sport and recovery | incompatible numbers, missing data | comparable history and coverage, optional manual facts | J11–14 |
| Maintain | own data and recover safely | lock, lost key, write vs verify, destructive change | protected root, explicit backup/restore/delete, no silent reset | J15–21 |
## Conceptual primary paths
First use: safe root -> verified empty -> explicit protected onboarding -> eligibility/preview -> durable completion -> Home. Existing inconsistent store goes recovery, not onboarding. Routine: Home today -> explicit eligible start (readiness current or explicitly confirmed) -> committed session -> factual set draft -> confirm -> durable receipt -> rest/next -> explicit finish/partial -> summary -> optional decision review. L2: exact proposal -> explicit response -> accepted (not applied) -> fresh service evaluation -> committed effect or hold. Backup: select destination -> fresh scope -> consistent snapshot -> verify internal ciphertext -> write -> exact readback -> durable receipt. Restore: bounded encrypted stage -> fresh preview proof -> full auth + semantic validation -> private preview -> explicit replacement + second fresh proof -> exclusive verified activation or recovery. Deletion: scoped preview -> explicit confirmation + fresh proof -> admitted barrier/cleanup -> verified completion or recovery. None implies route-level authority.
## Detailed primary and alternate task flows
### J01 — Bootstrap, lock, resume & safe help
- Entry: Launch or return; no assumption store absent.
- Primary: UC01 checks control/barrier/key/protection. Verified first use -> J02; authorized existing incomplete -> protected milestone; existing ready -> Home/current safe destination. Optional lock enabled or continuity uncertain -> UC02 native proof then coordinator rechecks. UC03 conceal immediately on inactive. Safe help UC50 always nonpersonal.
- Alternate/failure: Canceled/late proof -> remain locked, explicit retry; missing key, ambiguous barrier, cleanup or unsupported version -> recovery/maintenance, never empty. Short return only native verified continuity; cold start with lock enabled requires prompt. No private old stack.
- Exit: Authorized fresh root or safe nonprivate state; no mutation by route.
- Contexts: boot, locked, recovery, maintenance, public-help. Existing contracts: UC01, UC02, UC03, UC50.

### J02 — First-use onboarding & resumable setup
- Entry: Verified empty or protected incomplete onboarding; special UC04 bootstrap scope.
- Primary: Explicit local setup and adult scope; optional profile/unknown limitations; confirm equipment and verified mass/config/rating; preview reviewed initial plan and eligibility; explicit initial choice; UC04 creates/persists protected store/milestones atomically as applicable. No ordinary private UC bypass before store authorized; sub-UC intents via bounded onboarding coordinator only.
- Alternate/failure: Decline optional measure -> continue; unknown restriction/gear -> unprescribed preview or hold relevant work, not fabricated safe. Interruption -> only committed milestone restored; key failure -> J01. Catalog unreviewed -> no prescription; exact bootstrap milestone contract open.
- Exit: Durably completed onboarding or explicit protected incomplete state, no automatic workout.
- Contexts: setup-profile, setup-gear, setup-plan, readiness. Existing contracts: UC04, UC05, UC06, UC07, UC09, UC12, UC13, UC15.

### J03 — Daily preparation, start & resume
- Entry: Authorized ready root with current local day.
- Primary: UC08 current summary incl due backup/pending decision; choose today or resume. UC09 evaluates; if readiness missing or changed obtain UC06. Explicit Start invokes UC18 with fresh gear/time/sport/safety and one session check; freeze target, committed session -> UC19. Existing active/paused -> explicit resume UC24 revalidate, no duplicate.
- Alternate/failure: Missed/current pending/optional distinguish; hold/unknown show reason and safe choices incl defer/stop, no stacking. New symptom stop before save; unsaved restriction holds. Time shortage remove only eligible optional work or governed change, no cut required rests. Busy/stale refresh; uncertain start reconcile same intent.
- Exit: One durable session or clear hold, no session from tab click.
- Contexts: home, train, readiness, active. Existing contracts: UC08, UC09, UC10, UC06, UC18, UC19, UC24, UC37.

### J04 — Plan, schedule, cycle, equipment & substitutions
- Entry: Authorized current plan/inventory/occurrence.
- Primary: Read effective vs candidate plan and time incl warmup/rest/both sides/setup/cooldown; solve reviewed gear, inspect phase/cycle eligibility; select bounded reschedule, substitute, repeat, maintain, deload or controlled future change; UC14/23 produce exact proposal where governed -> J10. Equipment revision UC07 factual, invalidates dependent contexts.
- Alternate/failure: Unknown capacity/fit -> hold; no equivalent variant -> honest gap; missed work not auto-stacked. Calendar alone cannot promote. Optional editor/priorities not unrestricted; new material baseline and scope. No hidden weekly reset.
- Exit: Current approved target unchanged until committed authorized effect.
- Contexts: program, plan-detail, cycle-review, plan-edit, equipment. Existing contracts: UC07, UC09, UC12, UC13, UC14, UC15, UC23, UC27.

### J05 — Offline catalog & exact exercise guidance
- Entry: Authorized catalog purpose: learning, planned/current or history.
- Primary: Search bounded local aliases/gear/mode; select exact reviewed variant/profile; display sequence/cues/equipment/safety/role, accessible text; context return to current authorized plan/session/history.
- Alternate/failure: Draft/quarantine/retired -> not prescribable; historical facts readable if supported; missing required reviewed asset -> hold affected future use, no invented guidance or remote fetch. Ambiguous alias -> explicit choice. Stale origin -> valid safe default.
- Exit: Knowledge read only, no automatic target mutation.
- Contexts: catalog, guide. Existing contracts: UC16, UC17.

### J06 — Per-mode actual logging & durable confirmation
- Entry: One active authorized session, current set and frozen target.
- Primary: Show target separate from comparable previous. Input per-mode factual draft; UC20 saves incomplete draft with seq/base; acknowledge only durable draft. Explicit confirm latest exact payload with stable operation identity UC21; validate structure and scope; atomic actual/components/timer/receipt; display confirmed only after commit/replay. Next set/rest from committed state.
- Alternate/failure: Unknown or partial sides preserved; invalid field focus; valid out-of-policy actual recorded flagged (not prescription). Double tap same intent; stale seq/base reject; known rollback explicit same-intent retry if still valid; uncertain reconcile before retry. No prior-to-actual conversion or silent rounding.
- Exit: One effective actual revision or explicit uncommitted/uncertain, no fictitious completion.
- Contexts: active, set-entry. Existing contracts: UC19, UC20, UC21.

### J07 — Rest timer & cue
- Entry: Confirmed timer state or authorized existing session timer.
- Primary: After actual commit show durable remaining/time state; visible monotonic estimate; pause/resume/adjust/skip UC26 explicit timer revision; current rest adjustment not persistent program edit. Foreground sound/haptic opt-in via preferences; visual status remains.
- Alternate/failure: Reboot/wall clock/protection uncertainty -> review/reset, no invented elapsed or duplicate cue; disabled/denied cue no impact. Lock conceals, no per-second announcement, tick never writes.
- Exit: Updated timer snapshot or explicit uncertain state; no background permission.
- Contexts: rest, active, preferences. Existing contracts: UC26, UC48, UC49.

### J08 — Safety stop, partial finish, pause & summary
- Entry: Current session; may include unresolved persistence.
- Primary: Urgent symptom/stop -> immediately stop relevant physical activity and safe generic guidance; UC06 observation/hold, UC22 skip/reduce, UC24 pause. Resolve unconfirmed inputs via keep/pause/discard/stay or explicit partial/skip as allowed; UC25 finish only explicit, committed summary completed/ended_partial with original targets and actuals; UC27 evaluate separately.
- Alternate/failure: Disk full/uncertain safety write -> runtime hold, later fresh reassessment; never require commit to stop. Partial unilateral retain performed side, skipped not zero. Dirty system back offers choices; no implicit finish. Extra/substitute via J04/J10, not arbitrary add.
- Exit: Truthful session outcome or safe stop with save status clear; no forced completion.
- Contexts: session-actions, readiness, active, summary. Existing contracts: UC06, UC22, UC23, UC24, UC25, UC27, UC33, UC35.

### J09 — Profile, goals, priorities & factual changes
- Entry: Authorized local profile and current revision.
- Primary: Review factual fields and optional unknown; save factual revision UC05/06/07. Goal and muscle priority change via UC11/14 exact L2 proposal, view impact on plan/unchanged plan eligibility -> J10. Gear solver UC12 pure.
- Alternate/failure: Cancel/decline retains current facts; unknown safety/rating cannot clear hold; new gear invalidates stale suggestions. No body mass auto-progression, no fake plan revision for profile-only effect.
- Exit: Factual revision or pending governed proposal; not hidden program edit.
- Contexts: profile, goals, equipment, readiness. Existing contracts: UC05, UC06, UC07, UC11, UC12, UC14.

### J10 — Adaptive recommendation, approval & application
- Entry: Current context and policy/evidence revision.
- Primary: UC27 evaluates pure L0/hold/candidate; show concise reason, evidence count vs eligibility, exact affected target/track and before/after. L1 UC29 internal revalidated bounded effect; not user acceptance. L2 exact proposal UC28 accept/decline/defer/modify (modify linked new proposal); UC30 separate fresh context/safety/budget/uniqueness recheck, atomic effect/event/receipt, display applied only then.
- Alternate/failure: L3 hold outranks progression; O1 stop/reduce/decline, O2 governed, O3 deny unsafe. Stale context/gear/match/revision -> re-review, no auto-accept. Unknown/evidence consumed/weekly cap -> hold. Accepted may expire/supersede; restore holds pending/accepted, applied historic. No fabricated confidence or repeated unchanged prompt.
- Exit: No mutation L0; committed bounded effect or exact accepted/applied distinction.
- Contexts: decision-review, summary, home, plan-edit, goals. Existing contracts: UC10, UC11, UC14, UC23, UC27, UC28, UC29, UC30.

### J11 — Volleyball schedule, recovery & actual exposure
- Entry: Authorized sport event and local calendar.
- Primary: UC31 record practice/match/day/start known or unknown, importance; current eligibility re-evaluated. UC32 record actual participation, role, duration/RPE, observed/estimated/unknown contacts and fatigue separately; optional jump exercise participation gated by reviewed prerequisites. UC06 readiness, UC09/27 update future hold/review.
- Alternate/failure: Moved match invalidates old approval; unknown start never midnight; no automatic elapsed clearance, no assumed jump contact for snap-down, no sensor equivalence or injury score. Correction updates same event revision. If jump eligibility unknown, no optional jump prescription.
- Exit: Durable schedule or observation revision; resistance/sport metrics separate.
- Contexts: sport-schedule, sport-log, readiness, metric-detail. Existing contracts: UC31, UC32, UC06, UC09, UC27, UC33.

### J12 — Progress, comparable reports & history
- Entry: Authorized effective revision and bounded filter.
- Primary: UC33 choose metric/window/context, show coverage, units, actual versus planned and per-mode comparable results; history keyset/UC35 current actual and revisions, frozen target, historical guide context; optional observed PR and comparative reports.
- Alternate/failure: Empty vs missing/unknown vs recalculating distinct; invalid comparison no percentage, unknown not zero. Stale worker result discard; filter change cursor reset. No mixed units, 1RM, chart-based prescription or heatmap.
- Exit: Current read-only result, no mutation.
- Contexts: progress, metric-detail, history, history-detail. Existing contracts: UC33, UC35, UC17.

### J13 — Historical actual correction
- Entry: Authorized existing effective actual, expected revision.
- Primary: Read frozen target and current actual, edit complete corrected factual payload, explicitly review correction and confirm UC36. New effective revision, original occurrence retained, dependent proposal and old/new metric bucket invalidated; requery UC33.
- Alternate/failure: Stale revision -> reload; uncertain reconcile; deleted -> safe not-found; no new set, no correction-as-new-exposure or target rewrite. PR may change; no evidence replay.
- Exit: Durable correction receipt and recalculated data or explicit failure.
- Contexts: history-detail, correct-actual, history, progress. Existing contracts: UC35, UC36, UC33, UC27.

### J14 — Optional manual measurements
- Entry: Approved optional capability available.
- Primary: Choose manual body mass or jump, explicit units and observed day/type/method/context as applicable; confirm fact UC34; UC33 comparable history. Unknown context limits comparison.
- Alternate/failure: Decline/disabled -> core unaffected; invalid unit/context -> validation; no camera, forced max, body composition, measurement-triggered progression.
- Exit: Fact revision or no change.
- Contexts: measurements, metric-detail. Existing contracts: UC34, UC33.

### J15 — Preferences, reminders, offline support
- Entry: Authorized preferences or public-safe help.
- Primary: Select theme/language/display units/accessibility and allowed foreground cue; UC48/49 persist local allowed values only. Mandatory in-app backup status UC37; schedule visible in app; UC50 vetted offline help/credits/privacy.
- Alternate/failure: Cue unavailable -> visual timer; no OS background permission; no account/network retry. Unit preference never rewrites canonical facts; no policy toggles. Public help no private records.
- Exit: Committed preference or read-only help.
- Contexts: preferences, help-credits, public-help. Existing contracts: UC48, UC49, UC50, UC37.

### J16 — Create and verify portable backup
- Entry: Authorized current generation, explicit user export intent.
- Primary: Show snapshot coverage/readback distinction and provider may sync warning. UC38 native narrow destination; return recheck and fresh scoped proof bound to destination/action/snapshot. Exact passphrase confirmation transient. UC39 consistent snapshot, bounded serialize/encrypt/internal verify, external write and exact readback, durable receipt; no private view during generic maintenance.
- Alternate/failure: Picker cancel -> no export; wrong/changed scope -> reauth; resource failure preserve original, partial external file may remain. No readback -> written_unverified; interrupted response -> uncertain, no second auto-write; file verified but receipt pending -> distinguish, reminder unchanged. Verify-again typed intent gap, no invented receipt.
- Exit: Verified recorded snapshot only on readback+receipt; all other states truthful.
- Contexts: backup, export, maintenance. Existing contracts: UC37, UC38, UC39.

### J17 — Restore preview & replace activation
- Entry: Authorized file selection or explicitly permitted recovery-specific path (contract pending).
- Primary: UC40 select immutable bounded encrypted stage, preauth framing only. UC41 fresh preview proof then full auth/decrypt before strict parse and semantic validation, protected preview current vs incoming counts/date and replacement/deletion resurrection warnings. Explicit replace and separate second fresh native proof UC42, exclusive maintenance, preserve eligible old generation, verify new stage/control/barrier/anchor/startup; UC01 fresh root; UC19 restored paused only after auth.
- Alternate/failure: Malformed header/oversize reject before KDF; wrong phrase/tamper generic no parser; unsupported schema/facts reject whole import. Background/stale rev/expiry -> clear private preview and reverify as needed; cancel only safe preboundary. Resource fail/ambiguous state -> preserve eligible original or recovery-only. No merge or imported proof replay.
- Exit: Verified new generation or safe recovery; paused restored session, timer paused/reset, pending approvals held.
- Contexts: backup, import, restore-preview, maintenance, recovery. Existing contracts: UC40, UC41, UC42, UC01, UC19.

### J18 — App lock & native authorization
- Entry: Authorized security settings; safe root for unlock.
- Primary: Inspect optional lock capability independent of encryption. Enable/disable/timeout via UC43 native proof as required; disabling sensitive fresh proof. Explicit lock or lifecycle conceal UC03. UC02 native unlock request bound and current foreground recheck.
- Alternate/failure: Cancel/denied/lockout/credential unavailable -> safe hold/OS supported enrollment guidance, no fake PIN. Late callback no authority; enrollment changes preserve ciphertext and reviewed recovery.
- Exit: Committed preference or safe locked state, mandatory step-up remains.
- Contexts: security, locked. Existing contracts: UC43, UC02, UC03.

### J19 — Key protection maintenance & eligible recovery
- Entry: Exact available native capability and explicitly permitted operation; recovery-only safe help otherwise.
- Primary: UC44 explicit scope and fresh native proof; admitted maintenance and independently protected candidate generation; verified matching key/metadata/control/anchor and safe startup. Recovery view generic; eligible rollback requires separate reviewed contract, current known barrier and explicit fresh authority; warn loss of newer facts.
- Alternate/failure: Missing key/ambiguous barrier -> recovery, no overwrite or automatic rollback. In-place rewrap not assumed; exact rotation format open. No cancel after irreversible step; preserve sole eligible recovery. Recovery-specific restore contract pending, no invented UC.
- Exit: Verified protected state or recovery-only. No guarantee physical erase or universal rollback resistance.
- Contexts: key-rotation, security, maintenance, recovery, public-help. Existing contracts: UC44, UC01, UC02, UC50.

### J20 — Selective deletion & full reset
- Entry: Authorized current generation, exact selection, no route-level privilege.
- Primary: UC45 fresh proof, nonmutating dependency impact preview; warn external backups independent. Explicit scope/confirmation and separate fresh proof UC46, exclusive sanitized generation and durable barrier; cleanup pending until verified. UC47 explicit full reset+fresh proof and reviewed durable intent; only verified cleanup -> UC01 onboarding.
- Alternate/failure: Stale/cancel preboundary no committed deletion if confirmed; postbarrier cannot undo/back; crash/ambiguous -> cleanup/recovery, never below-floor generation. Missing credential no bypass; deleted safety/dose evidence unknown, invalidate charts/approvals. No physical erase or external deletion claim.
- Exit: Verified cleanup or protected cleanup pending/recovery; fresh root clears private scopes.
- Contexts: data-management, deletion-preview, reset-confirm, maintenance, recovery. Existing contracts: UC45, UC46, UC47, UC01.

### J21 — Cross-journey interruption, uncertain writes & resume
- Entry: Any foreground loss, crash, storage/busy/conflict or lost response.
- Primary: Conceal and revoke; coordinator may finish admitted atomic transaction, no visible private result. Fresh foreground bootstrap/auth; reconcile stable operation identity and effective revision first. Committed receipt -> confirmed; known rollback -> protected draft and explicit valid retry; uncertain -> hold until reconcile. Revalidate readiness and resume exact existing session.
- Alternate/failure: No durable intent -> inspect current actual and explicit correction/continue, no inference by equal reps. Acknowledged draft only recovered, unacknowledged input may be lost; base mismatch review/discard; timer uncertain review; restore/deletion invalidates namespace. Safety stop independent of save; fresh reassessment after interruption.
- Exit: Current safe state, one session, no duplicate effect or stale disclosure.
- Contexts: boot, locked, recovery, maintenance, active, set-entry, rest, home. Existing contracts: UC01, UC02, UC03, UC19, UC20, UC21, UC24, UC26.
## Active session interaction alternatives
A full session list always visible: strong overview and jumping among exercises, but may overload mode-specific input and safety/timer on small devices. B focused current exercise/set with accessible session overview and direct guide: lower attention burden, but overview and change context must remain discoverable and no forced sequence. C separate screen per set: excessive transition overhead and risk losing context. Recommend B as behavioral priority, not a layout selection; preserve entire roster, warmup/cooldown, direct overview, contextual guide, current timer and stop, and explicit selection/skip semantics. UX04 explores physical representation only after authorization; no measured taps or screens chosen here.
## Per-mode factual logging matrix (candidate v0.8, not final field registry)
| Execution context | Target and factual inputs remain distinct | Alternate / forbidden |
|---|---|---|
| Bilateral two loads, shared reps | left/right load channels as applicable, one shared performance count; observed context separate | no duplicated L/R reps or sum twice; unknown load not inferred |
| Unilateral | reviewed L/R performance and corresponding load/config/context per side, partial actual explicit | missing side not zero/paired; preserve actual even if stop |
| Shared implement | shared total load (incl verified configuration), shared reps | not per-hand duplication |
| Bodyweight / board | reps or reviewed performance, no fictitious external load; board grip/support exact | color not capacity; no invented kg or conversion |
| Timed | duration seconds, reviewed mode/context | no reps derived from time |
| Carry | reviewed time OR distance, actual load channels and context | do not invent other measure or combine unlike units |
| Jump / contact | actual contacts, context, reviewed purpose | rehearsal nonairborne not contact; no forced jump or automatic escalation |
| Warmup / mobility / conditioning | purpose and relevant reviewed duration/reps etc | not counted automatically as resistance work |
RIR and form only according to reviewed mode/purpose; exact RIR state candidate known integer0–10 / above_range / unknown / N/A, nonnumeric states not clamped or scored. RPE separate sport scale. Optional skip reason/tempo/ROM not substitute required context. Locale display and canonical g/s/mm/count, no silent rounding. Previous comparable value may prefill draft deliberately, never actual. User can log structurally valid out-of-policy facts, excluded from escalation. Exact profiles/registry and qualified thresholds pending TF06/07/08/11; no new fields or dose decisions.
## Scope/exit
17 Must and8 included slices preserved;4 deferred incl UC51 CSV no active flow, F18c/F21b/F23c absent, no arbitrary editor/network/sensor/clinical capabilities. See [trace](UX03_TASK_FLOW_TRACEABILITY.md) and [state and accessibility contract](UX03_STATE_ACCESSIBILITY_AND_ACCEPTANCE.md). FV05 standalone verify/reconcile receipt and recovery-specific restore/rollback remain explicit design dependencies, not new executable use cases. UX03 desk deliverable completed upon verified push, UX04 not started. Actual independent QA, content/rights, native/security/provider and performance evidence pending; 20 TF/14 EB/10 DD/6 EC/R17 open, EG01/02 NOT PASSED, both providers HOLD,950 planned checks unchanged,0 executed. No technical freeze or permission to implement.
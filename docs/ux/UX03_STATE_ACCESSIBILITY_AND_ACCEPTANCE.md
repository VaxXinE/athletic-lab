# UX03 — State, interruption, accessibility and acceptance handoff
2026-12-02; 0066f885bb2ddefd258a7160053ad2bbdced923a. Documentary behavior contract, not wireframe, visual design, prototype, code or test. Keep UX01 P1–10, approved provisional UX02 IA, native/root authority, all scope and mandatory gates.
## Interaction budget (paper reasoning, not observed taps)
| Case | Candidate action count / boundary |
|---|---|
| Ordinary eligible from Home, fresh readiness already exists, current reviewed plan | explicit Start today (1); if an explicit final readiness/start confirmation is required (2); committed active result requires no extra navigation. No default readiness answer. |
| Ordinary eligible from Train branch entered from another ready branch | select Train (1), explicit Start (2), optional single final confirmation (3); same guard. |
| Missing/stale readiness, unknown gear, auth, L2 review, restriction or conflict | real additional interactions counted and reported separately; not the ordinary eligible scenario. Never compress mandatory checks to pass <=3. |
| Resume | one visible resume affordance after authorized root then fresh revalidation; if changed context need extra review, not auto resume. |
| Set logging | field entry depends on mode; explicit confirm, no mandatory confirmation modal for every ordinary set; committed feedback only after receipt. No fixed invented number for form edits. |
| Secondary discovery | UX02 <=2 selections from canonical branch candidate, not hard requirement or result; no hidden safety stop. |
Count actual taps/keyboard selections/confirmations in future usability review, not screen count. Separate data entry and auth/safety exceptions explicitly; never reclassify a routinely required step as exception just to pass. PB01–15 targets unchanged; not measured. 
## State and error recovery
Use existing result union and error presentation examples. Localized wording is provisional, exact reason registry open. No private paths, tokens, raw error/stack or diagnostic data. 
| Existing code | Source Indonesian example | Source recovery / retry |
|---|---|---|
| validation | Periksa nilai dan satuannya. | Field-specific, preserve authorized draft |
| safety_hold | Hentikan latihan terkait. Periksa kondisi sebelum melanjutkan. | Show domain scope and appropriate guidance, no unsafe override |
| stale_context | Kondisi atau program berubah. Tinjau kembali. | Refresh proposal/preview; new explicit approval if needed |
| conflict | Data berubah atau tindakan ini tidak cocok dengan sebelumnya. | Reconcile intent/revision, no blind retry |
| not_found | Data tidak tersedia. | Safe route, no stale object |
| locked | Buka kunci untuk melanjutkan. | Native reauth, no private preview |
| credential_missing | Aktifkan keamanan perangkat untuk tindakan ini. | OS enrollment or safe help; no bypass |
| canceled_before_commit | Tindakan dibatalkan. | Only if confirmed no committed effect |
| busy | Penyimpanan sedang memproses tindakan lain. | Bounded retry/query after lease; no duplicate |
| io_failure | Penyimpanan gagal. Perubahan belum dikonfirmasi. | Distinguish known rollback vs uncertain |
| commit_uncertain | Status penyimpanan belum pasti. Periksa hasil sebelum mengulangi. | Reconcile durable receipt and current set |
| resource_limit | Ruang atau memori tidak mencukupi. | Preserve live data, cleanup protected stage, no weaker crypto |
| key_unavailable | Data terkunci dan belum bisa dibuka. | Preserve ciphertext; verified recovery, never new key over old |
| integrity_failure | Penyimpanan perlu diperiksa. | Stop writes/progression; recovery safe mode |
| unsupported_version | Versi data belum didukung. | Compatible version guidance; no downgrade/reset |
| authentication_failed | File atau kata sandi tidak dapat diverifikasi. | Generic wrong passphrase/tamper; no parser |
| exported_unverified | File ditulis, tetapi belum bisa diverifikasi. | Reminder unchanged, user can verify again |
| cleanup_pending | Penghapusan sedang diselesaikan. | No old private display or automatic rollback |
| unexpected | Terjadi kendala. Coba kembali setelah pemeriksaan. | Redacted diagnostic code, no native exception payload |
Additional presentation distinctions (existing contracts, not new wire codes): query loading vs genuine empty vs unknown vs recalculating vs error; benign labeled stale only within same authorized scope and never mutation authority; unsaved buffer vs durable draft vs queued/committing vs confirmed/replayed vs uncertain. Unknown and N/A not zero. Unavailable feature honest; offline normal not error. On input validation focus first field, retain authorized draft; on stale context explain changed condition, refresh not blindly repeat. On denied auth return safe shell; never echo protected details.
## Interruption and continuity matrix
| Event | Immediate behavior | Resume / user agency |
|---|---|---|
| Switch branch/context | retain single authorized workout owner; no writes or completion from navigation | return to current valid origin; dirty input keep/discard/stay, explicit pause as needed |
| Background/OS lock/picker | conceal private stacks, revoke step-up; native registered request identity only | recheck protection/continuity/generation/session before any private view; stale callback denied; fresh proof as needed |
| Process kill before draft ack | no guarantee unacknowledged input survives | recover only protected durable draft, warn generic possible loss; revalidate safety |
| Kill after actual commit/lost reply | admitted atomic operation may finish; no optimistic status | same-intent receipt + current revision after auth; committed/replayed, known absent or uncertain; no new set while uncertain |
| Disk full/pressure | typed failure or uncertain; no plaintext spill, no fake save | safe stop immediately; current runtime hold if safety observation unsaved; new readiness after interruption |
| Timer clock/reboot anomaly | no fabricated elapsed or duplicate cue | explicit review/reset/adjust with current timer rev; no automatic replay |
| Changed gear/match/revision | stale proposal/preview invalid, no application | exact fresh re-review, hold if unknown |
| Correction/deletion | invalidate affected metrics/evidence, conceal private stale data | reload current revision; no evidence refund/replay; no deleted old route |
| Restore/new generation | clear old commands, route stacks, grants, auth, workers; paused restored session | fresh bootstrap and authorization, draft review-only; no replay/imported approval |
| Maintenance interruption | generic progress/recovery, no navigating around exclusive lease | preboundary cancel only if guaranteed; postboundary finishing/cleanup/recovery, no below-floor rollback |
## Accessibility and cognitive-load review criteria (future)
- Priority: current action, status and physical stop; optional details on demand. No mandatory safety/units/unknown/confirmation hidden in optional detail. Mode-aware fields; preserve advanced capability. No completion guilt, countdown pressure on approval or generic risk score.
- Input: labels and explicit units, locale-safe decimal and validation, no silent rounding; screen reader focus follows error/confirmation, non-color-only statuses. Candidate48 logical px, Android/iOS platform validation later; large text and reduced motion, no swipe-only essential action, one-handed access hypothesis. Dark/light contrast reference UX01. No exact visual choice.
- Timer: remaining time on demand and meaningful transitions, not per-second announcements; sound/vibration opt-in foreground only, visual alternative. Safe stop unaffected by persistence, keyboard or modal. Native OS prompts remain native, app route not proof. Long destructive warnings readable with screen reader/text scaling, explicit scope and action; no forced scroll gate as proof of understanding.
- Data/analytics: textual metric name, unit, context, coverage and undefined state; no fabricated charts; accessible alternatives later; private help separate from safe public subset. Status changes announce meaningfully without private content on lock.
## Paper acceptance scenarios (not tests executed; existing AST authoritative)
| Task | Observable future acceptance | Existing reference |
|---|---|---|
| First use / interrupted setup | unknown preserved, no signup or duplicate profile, key loss recovery | AST007/047/054/070 |
| Start/resume | <=3 ordinary eligible, one active session across Home/Train, exceptions recorded | AST002/004/035/049/051 |
| Bilateral/shared/unilateral | target vs previous vs draft vs committed; partial not zero, no duplicate receipt | AST010–013/057–063 |
| Safety with storage failure | physical stop immediate, unsaved safety hold, later reassess | AST013/044/062 |
| Timer & background | uncertain timer not fake elapsed; optional cue, no dependency on permission | AST018/019/067/068 |
| Program decision | accepted != applied, stale/modified re-review, no budget reset | AST009/033–036/056/065 |
| Sport | unknown timing/contact distinct, changes invalidate context | AST015/065 |
| Analytics correction/optional | stale query suppressed, exact effective data, decline optional | AST016/017/037/066 |
| Export | readback missing unverified, no reminder reset, picker reauth | AST019/025/074/075 |
| Restore | preview separate from fresh activation, no stale scope or merge, paused restore | AST006/026/045/053 |
| Native lock | no private state on background/late callback, no fake key recovery | AST001/005/027/028/043/047/052 |
| Delete/reset | exact fresh scope, cleanup/recovery, barrier cannot undo | AST024/029/050/073 |
| Accessibility | readable Indonesian controls/status, focus, large text, TalkBack/VoiceOver future | AST003/050, ARQ216 |
UX04 next only after separate authorization; carry 45 contexts as conceptual, not 45 fixed frames. Candidate focus-current + session overview behavior, optional details, status and protected roots require layout exploration later. Unresolved standalone Verify Backup/receipt association, recovery-specific restore/rollback, exact native mechanism, field/registry/threshold and content rights/quality remain held; no silent functionality removal. No direct usability observation, physical accessibility test, actual performance or independent QA. H0–H2 deferred, all gates unchanged,950 planned checks/0 executed.
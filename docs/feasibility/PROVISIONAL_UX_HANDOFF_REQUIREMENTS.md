# Provisional UI/UX handoff requirements — pre-design, not UI design
2026-12-01; reviewed HEAD b344ad1d4b4c056b71645677f20ed35f72743904. Companion final desk-review packet. This file records inherited requirements and future deliverable acceptance, not information architecture redesign, UX research, screen inventory design, wireframe, visual identity, prototype or code. Owner requested do not start UI/UX before Technical Decision Review completed. No UI/UX work authorized by this file. Next separate permission for provisional non-executable design only; technical freeze still blocked, production implementation requires applicable FZ and explicit permission. H0–H2 deferred; all mandatory gates and zero cash retained.
## Inputs and traceability
[Master PRD](../discovery/MASTER_PRD.md), [TF12 scope](TF12_SCOPE_APPROVAL.md), [navigation security guards](../architecture/NAVIGATION_SECURITY_GUARDS.md), [application use cases](../architecture/APPLICATION_USE_CASE_CONTRACTS.md), [domain contract](EG02_TF07_EXACT_DOMAIN_CONTRACT.md), FV03–08 desk reviews, [atomic matrix](../architecture/MASTER_ATOMIC_TRACEABILITY_MATRIX.md). Five existing candidate branches Home/Program/Train/Progress/Profile; one safe root. Not final navigation selection. Indonesian-first, bilingual exercise names, offline mobile Android/iOS. Do not add features from competitive research, visual inspiration or placeholders. Maintain trace from each design flow to existing F/UC/ARQ/oracle; no new IDs in this handoff.
## Inherited interaction requirements for future design
| Existing UC scope | Required user-visible distinction and guard | Must not imply |
|---|---|---|
| UC01–04 | safe boot/locked/recovery/maintenance before private UI; explicit verified empty onboarding, durable milestones; no personal values behind safe root | missing key=empty, route grants auth, automatic reset |
| UC05–07/11–12 | optional profile facts, unknown vs no limitation, equipment mass including handle/collar, count/compatibility/verified rating, goal L2 | mandatory body measures, invented rating, unreviewed prescription |
| UC08–10/13–15 | ordinary eligible start <=3 interactions after onboarding (mandatory safety/auth/gear resolution separately measured), persistent resume across branches, phase/time/schedule review | automatic start, missed volume stacked, forced phase promotion |
| UC16–17 | local library, exact reviewed variant/profile, guide sequence, safety/cues, accessible text; historical retired content distinguished | unreviewed safe claim, muscle activation %, remote images |
| UC18–26 | readiness and fresh revalidation; per-mode and per-side target vs actual, pending/draft/partial/skip, explicit confirm, durable receipt, rest timer; stop/reduce available even if storage unavailable | previous values actual, unknown side zero, optimistic save, unsafe activity required to complete |
| UC27–30 | L0 explanation, L1 internal bounded effect vs user approval, L2 exact before/after, reasons and scope, stale/deferred/declined/accepted/applied distinct, urgent safety priority | automatic escalation, changing goal via hidden plan revision, confidence score |
| UC31–32 | volleyball schedule/recovery, known/estimated/unknown exposure, gated skill/power, conflict/reassessment | injury prediction, automatic clearance |
| UC33–36 | correct effective actual, original date retained, comparable periods/coverage, correction invalidation, optional manual mass/jump and observed PR | 1RM/max test, unknown zero, heatmap, chart determines prescription |
| UC37–42 | snapshot coverage vs readback, verified/written-unverified/failed/uncertain/receipt pending; bounded file selection, warn external provider sync, auth before private preview then fresh activation proof, replace and deletion resurrection warning | cloud backup automatic, permanent readback guarantee, merge, unscoped grant, silent restore |
| UC43–47 | native optional lock, sensitive proof mandatory, key loss/recovery-only, explicit eligible rollback and deletion/reset scope, irreversible boundary and cleanup status | bypass native auth, rollback below floor, universal screenshot/erase guarantee, cancel after commit |
| UC48–50 | local preferences, opt-in foreground cue, in-app backup/schedule reminders, offline help/credits and accessible safe subset | background reminders, account, remote service, automatic sync |
| UC51 | CSV deferred, retain original acceptance references only | visible active feature or silent replacement of encrypted backup |
## Included/deferred product scope
F01–17 Must remain, including local profile/readiness/gear, reviewed catalog, program, per-mode logger/board, timer, adaptive engine and safety/recovery/sport, analytics, accessible Indonesian UX, encrypted durable store, backup/restore, privacy and native lock/security, both signed offline platform targets. Included: F18a observed PR; F18b optional manual body mass; F19 optional manual jump; F20a controlled future editor; F20b muscle priorities; F21a foreground opt-in cues; F23a optional structured skip/tempo/ROM; F23b comparative reports. Deferred F18c additional measurements, F21b OS/background reminders, F22 CSV, F23c anatomical heatmap. F24–26 not admitted, F27–29 excluded. No unrestricted editor, clinical function, remote AI or automatic policy learning.
## Nonfunctional requirements inherited from source (future review)
- Accessibility: large touch targets (48 logical px candidate), semantic labels/order, readable large text, contrast and non-color statuses, reduced motion, screen reader time on demand not every second. Explicit units and locale entry; no silent rounding, keyboard and error focus. Dark/light, bilingual names. No alert fatigue; cancel/back meaningful, no trap preventing stop. Native system prompt copy truthful; do not imitate native proof visually.
- UI lifecycle: loading/empty/error/unknown/recalculating/locked/recovery distinct; scope by current generation/epoch/auth/revision, stale results discarded; private stacks removed on lock/replace/delete; safe route no IDs/notes/secrets in links/log. No external deep links. Protected guidance available even when private storage unavailable.
- Performance: PB targets from FV06, lazy lists and bounded visual cache candidate; analytics viewport pagination not semantic truncation; no spinner success or premature durable save. No fabricated charts or actual measurements in prototype. Offline original-first static illustrations; synthetic abstract placeholders clearly marked unreviewed until content approved. No anatomy or exercise asset approval via UX.
- Data: no actual personal health/training records, account identifiers, backup, host details or keys in design files/repo. Synthetic examples only, clear dummy values. No design decisions that rely on a specific provider/OS version not admitted; platform differences clearly annotated.
## Handoff unresolved dependencies
TF03 provider not selected; TF04/05 exact native prompts/proof and recovery/rotation undecided; TF06/08 exact schema/receipt/typed registries and history not frozen; TF07 candidate numbers not qualified; TF11/17 actual media/roles/rights not approved; TF13/14 independent metric/benchmark pending; TF18 distribution and renewal unresolved; TF19 R17 independent semantic QA pending. UI should express unknown/held/unsupported and preserve scope, not resolve these via labels. When design depends on unresolved technical choice, record alternatives and trace, hold affected decision for owner/reviewer. No hidden permission or scope change.
## Future UX deliverable entry and acceptance (proposed sequence, no work started)
UX01 research/benchmarking: separately approved read-only public pattern review, distinguish observations from design proposals, no copying protected media or competitor UI, no private research participants; zero cash. UX02 information architecture and screen inventory: trace all applicable UC and scopes, safe root and guard boundaries, no deferred activation. UX03 journeys and task flows: main and alternate paths incl crash, unknown, storage/auth/restore failures, safety and accessibility. UX04 low fidelity only after prior design review; UX05 visual system; UX06 high fidelity; UX07 nonproduction prototype only with separate tool/interaction scope; UX08 accessibility/usability audit and developer handoff, no production implementation. These labels are workflow navigation only, not new mandatory test IDs. Owner to authorize appropriate bounded design work; no cost or asset generation implied. Maintain same project roadmap: Technical Decision Review complete first, UI/UX next, application development after applicable freeze and explicit permission, QA/release separate. Design sign-off not technical freeze; no independent QA claim.

2026-12-02: UX01 only authorized and desk research delivered; [UX01 research](../ux/UX01_RESEARCH_AND_BENCHMARKING.md), [source register](../ux/UX01_SOURCE_REGISTER.md), [principles](../ux/UX01_DESIGN_PRINCIPLES_AND_RECOMMENDATIONS.md). The previous "no work started" heading is historical pre-design status; UX02–08 not begun. No gate waiver or exact design selection.


2026-12-02: UX02 only authorized and desk IA delivered; [UX02 information architecture](../ux/UX02_INFORMATION_ARCHITECTURE.md), [screen/UC trace](../ux/UX02_SCREEN_INVENTORY_AND_TRACEABILITY.md), [protected navigation](../ux/UX02_PROTECTED_NAVIGATION_AND_DISCOVERABILITY.md). Five-branch recommendation provisional; no task flow, visual UI, wireframe or implementation. UX03–08 not begun. No gate waiver.


2026-12-02: UX03 authorized and delivered after approved provisional UX02 IA; [UX03 journeys](../ux/UX03_USER_JOURNEYS_AND_TASK_FLOWS.md), [task trace](../ux/UX03_TASK_FLOW_TRACEABILITY.md), [state/accessibility](../ux/UX03_STATE_ACCESSIBILITY_AND_ACCEPTANCE.md). No wireframe/visual design/prototype/implementation, UX04–08 not started. Actual gates remain pending.


2026-12-02: Owner elected H0–H2 deferral and authorized UX04 provisional low-fidelity desk design only; prior pause superseded. [Wireframe atlas](../ux/UX04_LOW_FIDELITY_WIREFRAMES.md), [state review](../ux/UX04_STATE_AND_REVIEW.md), [trace](../ux/UX04_WIREFRAME_TRACEABILITY.md). No host admission, technical freeze, implementation or independent review claim. UX05 requires separate authorization.


2026-12-02: [UX04 owner approval](../ux/UX04_OWNER_APPROVAL.md) recorded; UX05 provisional visual system authorized. Earlier UX05 pending statements historical. No UX06 authorization or technical gate waiver.


2026-12-02: UX05 [visual system](../ux/UX05_VISUAL_DESIGN_SYSTEM.md), [components](../ux/UX05_COMPONENT_AND_STATE_SPEC.md), [trace and contrast](../ux/UX05_CONTRAST_AND_TRACEABILITY.md) delivered for owner review. No actual UI/device verification, implementation or technical freeze. UX06 requires separate authorization.


2026-12-02: [UX05 owner approval](../ux/UX05_OWNER_APPROVAL.md) recorded; UX06 static design authorized. UX05 pending-approval status superseded. No UX07 or technical authorization.


2026-12-02: [UX06 design boards](../ux/UX06_HIGH_FIDELITY_UI_DESIGN.md) and [trace/review](../ux/UX06_TRACEABILITY_AND_REVIEW.md) delivered for owner review, not render/device/independent QA or technical approval. UX07 requires separate authorization. All mandatory gates retained.


2026-12-02: [UX06 owner approval](../ux/UX06_OWNER_APPROVAL.md); UX07 nonproduction prototype authorized. UX08 separately authorized later; no technical gate waiver.


2026-12-02: [UX07 standalone prototype](../ux/UX07_INTERACTIVE_PROTOTYPE.md) and [context/QA trace](../ux/UX07_TRACEABILITY_AND_QA.md) delivered for owner review. 45 contexts, both themes, representative mock interactions, not exhaustive semantic validation. UX08 separate authorization required; H0–H2 deferred, all gates retained.


2026-12-02: [UX07 owner approval](../ux/UX07_OWNER_APPROVAL.md); UX08 authorized. No production implementation authorization or gate waiver.


2026-12-02: [UX08 provisional design exit](../ux/UX08_DEVELOPER_HANDOFF.md) delivered with [audit](../ux/UX08_USABILITY_ACCESSIBILITY_AUDIT.md) and [mock verification](../ux/UX08_PROTOTYPE_QA.md). UX01–08 deliverables available; owner review, independent validation, applicable FZ/PIL/REL gates and separate implementation authorization outstanding.


2026-12-02: [Provisional design sign-off](../ux/UX08_OWNER_APPROVAL_AND_DESIGN_SIGNOFF.md) recorded; UX08 owner-review pending statement superseded. Development entry planning authorized, not implementation entry or independent validation.


2026-12-02: [Master UI/UX specification](../ux/MASTER_UI_UX_SPECIFICATION.md) and [development entry planning](../planning/DEVELOPMENT_ENTRY_PLAN.md) consolidate owner-approved provisional design. Original UX contracts and gate requirements unchanged. Planning review pending; independent validation and technical implementation entry remain blocked.

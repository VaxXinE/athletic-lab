# UX02 — Protected navigation and discoverability constraints
2026-12-02; 1316259fdcd858b851fc54b0c5ceb599cb270f64. Documentation only. Existing NAVIGATION_SECURITY_GUARDS, APPLICATION_STATE_ARCHITECTURE, UC contracts, FV03–08 and UX01 principles govern; no implementation or new authorization. Labels describe information access, not task sequences (UX03 not started).
## Root precedence and disclosure
| Root condition | Allowed information | Forbidden |
|---|---|---|
| lifecycle inactive/hidden/paused/detached | conceal, native app switcher protection candidate | private tabs, last frame/preview, callbacks publish |
| deletion/reset cleanup or recovery | generic status/safe help and explicitly permitted guarded recovery | old below-floor state, automatic empty, normal private UI |
| bootstrap/protection check | generic verifying status | private query, create DB solely due to missing key/marker |
| locked/credential-required | safe unlock/native guidance | private history/preview, app fake PIN, repeated prompt loop |
| maintenance | generic progress; detail only when fresh authorized | navigating around lease, false cancel after irreversible boundary |
| onboarding | verified empty explicit setup or authorized protected milestone; ephemeral input before protected store | persistent plaintext, existing ciphertext classified empty |
| ready | five branches and authorized scoped entry | route-level auth assumption or direct repository mutations |
Precedence matches APPLICATION_STATE_ARCHITECTURE. Lock disabled removes optional prompt only, not mandatory protection or sensitive step-up. On return coordinator rechecks protection/continuity/generation, step-up revoked on background. Safe help/emergency guidance not dependent on database write. Root classification distinct from private screen loading.
## Guard matrix
| Context | Admission and fallback |
|---|---|
| All private | safe root ready + authorized current session/generation/epoch before lookup; validate allowlisted internal intent/types, owner/current refs, onboarding, scope and feature; stale/missing -> safe authorized fallback, no secret/ID logging |
| Active/partial session | exactly one current active/paused session; fresh readiness/gear/sport for start/resume; frozen target distinct from draft/actual; previous value is only reference; no new session on tab selection; physical stop immediate |
| Catalog/guide | exact reviewed variant/profile/purpose and gear; retired historical facts read-only; unknown/quarantined not prescribable; no draft illustration implied safe |
| Decision | current proposal revision, evidence/context/scope; L1 internal only, L2 explicit exact acceptance and fresh revalidation, accepted != applied, stale/held/expired/rejected distinct; L3 immediate hold |
| Backup export | explicit destination picker, opaque grant, native fresh scoped proof after picker; passphrase transient, bounded verified snapshot, readback not inferred; uncertain file/receipt distinct |
| Import selection | bounded encrypted stage, framing checks; no payload before auth/decrypt; no file path in route |
| Restore preview and activation | fresh proof before private preview; separate explicit replace and fresh scoped activation proof bound to exact preview; stale re-preview; generation switch invalidates private routes and pending effects |
| App lock changes / rotate keys | native proof as required for sensitive operation, exact scope; no app-level PIN substitute; recovery on unavailable key |
| Deletion preview / commit / reset | fresh preview proof and separate fresh commit proof, exact impact/context; maintenance and committed floor; no old local below-floor rollback; external backup may retain/resurrect with explicit warned restore; cleanup pending not done |
| Recovery rollback | only verified eligible matching generation/key with known anchor/floor and explicit fresh authority; separate reviewed recovery-specific contract pending, no automatic selection |
| Optional capabilities | approved included slice plus actual available/reviewed capability; no deferred screen/action/permission; unsupported explicit, preserve facts |
No external deep links; root only for allowed generic system intents after fresh guard, F21b deferred. Never retain private route parameters in OS restoration, analytics or logs. Route mapping pure; no query/write/prompt loop in redirect. Internal contextual return re-resolves current valid scope, not old proof. Native prompts and picker OS owned, cancel/error handled typed. Application service validates every command independently; authentication != training approval.
## Navigation continuity and state semantics
One durable workout and timer owner M05/VM08/09, shared across authorized branches; not persistent private global tree. Resume affordance can exist wherever authorized, hidden on safe root/maintenance. Tab selection does not write, start, complete or change timer. Dirty input keep/discard/stay as applicable; distinguish unsaved input vs acknowledged draft; leaving may keep active or explicitly pause, no implicit finish. System back equivalent, visible accessible stop even when commit uncertain. On lock/reset/restore/deletion/generation change remove all private widgets/routes/subscriptions and invalidate caches, cancel stale reads; admitted atomic commit may finish via coordinator, no false cancellation or replay. After unlock re-resolve fresh scope; no sensitive preview restoration. Back from contextual guide should return only to valid originating context, else safe authorized default. 
| State family | Required distinction |
|---|---|
| Query | loading, content, genuine empty, unknown, error, recalculating, concealed; benign labeled stale only same authorized scope, not safety/preview/actual mutation |
| Command | idle, validating, queued, committing, committed/replayed, rejected, uncertain, canceled before commit; same-intent reconciliation on uncertainty, no optimistic actual |
| Training | target vs prior vs draft vs confirmed, unilateral partial vs paired vs skipped, safe stop, readiness hold, accepted vs applied |
| Backup | not verified, writing, written-unverified, failed/partial, uncertain, verified file but receipt pending, verified recorded snapshot; current coverage distinct |
| Maintenance | precommit safe cancel if guaranteed, finishing after irreversible step, verified completion, cleanup pending, recovery-only |
## Discoverability and accessibility review criteria (paper only)
Use named entry labels, consistent canonical ownership, avoid menu-only critical actions, text status not color/sound/haptic only, semantic labels/focus and text scaling, explicit units and native auth. Routine start <=3 actual interactions inherited; candidate secondary depth <=2 selections from canonical branch not test result. Crossbranch resume single affordance after unlock and revalidation. Future UX03 maps normal/alternate cases, UX04/06 determine physical presentation; later accessibility and usability verification. No click count or direct testing performed.
## Contract gaps preserved
FV05: standalone Verify Backup/reconcile receipt, exact snapshot baseline, recovery-specific restore and rollback operation descriptors not fully represented by 51 existing UC. Keep capability visible as conceptual backup/recovery responsibility, no invented executable UC, exact contract owner review required. F13/17 maintenance/artifact verification crosscutting not screen evidence. Scoped native descriptor, schema/wire, draft/actual lifecycle, reviewed content and metric/benchmark constraints still pending. All prior gates remain; no UI/UX approval beyond UX02 scope. UX03 not started.
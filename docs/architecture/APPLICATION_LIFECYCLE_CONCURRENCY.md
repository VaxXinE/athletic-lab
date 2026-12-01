# Lifecycle, concurrency and draft recovery — Phase V
## Root transitions
```mermaid
stateDiagram-v2
 [*] --> Bootstrap
 Bootstrap --> Recovery: inconsistent store/key/control
 Bootstrap --> Locked: protection valid and lock enabled
 Bootstrap --> Onboarding: verified empty or incomplete
 Bootstrap --> Ready: protection valid and auth ready
 Locked --> Bootstrap: successful fresh native proof
 Onboarding --> Ready: durable completion
 Ready --> Maintenance: admitted operation
 Maintenance --> Bootstrap: verified completion or recovery check
 Maintenance --> Recovery: uncertain activation
 Ready --> Concealed: inactive/background/protection loss
 Locked --> Concealed
 Onboarding --> Concealed
 Maintenance --> Concealed
 Concealed --> Bootstrap: foreground recheck
 Recovery --> Bootstrap: explicit permitted recovery
```
State diagram conceptual; use orthogonal coordinator guards rather than treating every lifecycle callback as durable state. Locked->Bootstrap passes fresh session proof only if current; no infinite prompt. Concealment immediately revokes step-up handles and private rendering. Ordinary optional app-lock timeout follows approved security policy (0/60/300s candidate); on a short return within the permitted interval, only the native/session coordinator may re-establish a new private session epoch after checking continuous process, elapsed monotonic time, no observed OS lock or protection loss, and current generation. If continuity is uncertain, require fresh native proof. No retained sensitive step-up capability and no private widgets before this check. Cold process start always prompts when lock enabled. When auth UI/picker causes inactive, conceal immediately, invalidate prior private capability, preserve only registered native request identity with no private data; callback proves exactly that request, then fresh foreground/protection/revision validation before issuing new capability. If actual background/lock or request expiry invalidates prompt, restart on explicit action. No arbitrary allowance for any inactive callback. Native OS protected-data loss and app-switcher masking independent of Flutter event ordering. Flutter lifecycle events can be skipped; cold start reconciles durable control/session/drafts. No dependence on last pause save. Stop training/reduce guidance remains accessible without private state.
## Concurrency table
| Operation lane | Admission / cancellation | Result rule |
|---|---|---|
| UI input | synchronous short update | no durable claim |
| Read query | authorized bounded snapshot; cancel on route exit | latest request + matching generation/epoch/auth/revision only |
| Draft write | coalesce per set, seq monotonic; serialized with confirm | old draft result cannot overwrite newer input or actual |
| Authoritative write | single owner, expected rev, auth and maintenance checked at admission and before transaction | once begun atomic finish or rollback; no blind cancel/retry |
| Safety event | immediate physical stop guidance, priority admission for observation/hold | no unsafe new target while unsaved/uncertain restriction; runtime hold cleared only with reassessment |
| Policy/analytics worker | explicit immutable snapshot, bounded queue/memory, cooperative cancellation | no direct DB writes, stale result discard |
| Backup export | one bounded snapshot and worker; scope-bound native destination | no long SQL lock or private disclosure after revoke; abort if required, no false verification |
| Restore/migrate/rekey/delete/reset | exclusive maintenance admission stops new work, drains admitted tx and readers | barrier determines cancellation; native durable recovery independent of route |
| Notification/timer | postcommit best-effort local OS side effect | no factual record write from notification/tick |
No multiple active DB writers. Reject queue saturation with typed busy; no unbounded event backlog. Native prompt/KDF/long file work outside transaction. UI timeout doesn't mean write failed. On lock invalidate current auth session epoch; admitted atomic write may finish but result hidden. On resume reconcile actual receipt before retry. Any new command denied while maintenance/locked. Background private cache and derived results clear best effort; persistent protected data retained. 
## Draft protocol
Per set: input buffer -> validated incomplete draft -> coalesced protected save with monotonic draft sequence and base actual rev -> durable draft receipt -> confirm intent persisted/linked atomically as needed -> authoritative write -> actual receipt -> clear draft. Debounce candidate 300–500ms, flush on explicit navigate/confirm when foreground and allowed, not a guarantee on OS kill. Exact timing and protected durable intent columns are Phase III refinement proposals, not silently added schema. Never acknowledge unsaved input as durable draft. New edits while older draft save in flight retain newer buffer; confirm captures latest exact payload, freezes operation identity, stops old draft queue; stale delayed draft rejected using base revision/seq. If storage error keep unsaved buffer only while authorized, show unsaved; no private fallback files. User can pause/stop physically without successful save. If a new restriction cannot be persisted, immediately hold affected progression and keep only the authorized transient observation if possible; after process death or uncertain interruption, require fresh readiness/reassessment before affected start/resume, never assume absence of the unsaved observation means safe. 
Cold start: verify store and auth -> identify active/paused session -> reconcile pending operation identity and effective actual revision -> if receipt valid show committed; if known rolled back show protected draft for explicit retry same intent; if uncertain no new set until reconciled. If no durable identity, inspect set current revision and ask explicit correction/continue, never infer based on identical reps. Draft base mismatch show review/discard, never apply to new target. Unconfirmed draft never evidence, only durable partial side counts as partial exposure. Restore import may keep validated drafts as review-only, active session paused; old operation IDs not portable. On lock discard transient buffers and warn on next unlock about potentially lost unacknowledged edits without exposing contents; durable drafts reloaded only after authorization. No lifecycle callback is guaranteed.
## Timer
Timer state from atomic set commit; monotonic runtime anchor and persisted wall anchor/remaining; clock anomaly/reboot uncertain with reset/review, not fabricated elapsed. Pause/resume/adjust/skip command with timer rev; tick is render only. Background no continuous polling; optional generic OS notification and best-effort cancellation. Restore paused/reset timer, no old native notification ID. Notification denied doesn't block workout.

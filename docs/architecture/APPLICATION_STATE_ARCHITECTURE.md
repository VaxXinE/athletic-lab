# System Architecture Phase V — application state and integration (approved design baseline, 2026-12-01)
Input cf7e9f6308c0659949474321c085ffa9c6f1654f. ARD-003 Revision-Based Relational Persistence and ARD-004 Balanced Native Protection explicitly approved by owner 2026-12-01, as design baselines only. Physical schema, provider, dependencies, crypto protocol, native feasibility and DD/PD/SD clarifications remain subject to review. ARD-005 approved 2026-12-01: Scoped Reactive State & Guarded Application Orchestration design baseline; state/navigation dependencies, lifecycle contracts and physical schema refinements subject to review. DC-001–008/ARD-001–005 binding. No implementation, scaffolding, packages, tests or executable spike. 

## Direction and selection
MVVM-like presentation, feature-first modular monolith, application command/query coordinator and pure domain. Immutable view state; explicit events; one authoritative encrypted store; never a UI-level policy engine. Riverpod scoped providers/notifiers and go_router declarative routes leading candidates, no version pin or dependency admission. Alternative SDK ChangeNotifier/manual composition + Navigator: fewer packages, more manual subscriptions/cleanup/guards. Bloc: explicit events/state, viable but additional conventions and dependency, no demonstrated advantage here. Riverpod candidate favored for granular subscriptions, injectable lifetime and fakes; no business logic in provider build, no generator requirement. go_router favored for root gate and nested shells; simple Navigator acceptable if guard/back semantics easier. No external deep-link registration for V1, no need URL server or public routing. Review actual source/license/maintenance/native compatibility before admission. Provider disposal is not a security boundary or guaranteed persistence. Router redirects are not authorization.

## Layer and lifetime
| State class | Authority | Lifetime / publication |
|---|---|---|
| Root control | AppCoordinator + native/store control ports | process; nonpersonal mode and opaque session/generation token; not an auth boolean |
| Durable facts | encrypted DB transaction | persists across restart; only committed source |
| Read projection | query service | current generation/epoch/revision; immutable, discard stale |
| Session interaction | workout view model + durable draft | private authorized session; one owner across screens |
| Screen interaction | feature view model | route/branch scoped; clear on lock, reset, replace |
| Input buffer | view widget | transient; no private OS restoration, clipboard autofill of secrets |
| Privileged operation | application coordinator/native broker | bounded action lifetime independent of screen; opaque handle, revoke on background |
| Timer display | visible VM monotonic estimate | ephemeral; persisted timer semantics authoritative |
No global private object tree. Root mode controls route construction; when concealed remove private branch widgets, subscriptions, route history and sensitive overlays, not just opacity. Native app switcher shield independent of Flutter rendering. Session scope created after auth/protection ready; destroy/rebuild after revocation, generation change or reset; cached providers may not retain private snapshots. Never persist passphrase/authorization handle/provider URI in state restoration, logs, preferences, analytics or public routes. Clear buffers best effort; no managed-memory zeroization guarantee.

## State model
Orthogonal inputs: lifecycle foreground/inactive/hidden/paused/detached; protection ready/unavailable; auth unlocked/locked/credential-required; store absent/initializing/verified/maintenance/recovery; onboarding incomplete/complete; operation in-flight phase. Derived root precedence: concealed (not eligible foreground) > reset/deletion cleanup or recovery-safe screen > bootstrap/protection check > locked/credential-required > maintenance-safe status > onboarding > ready shell. Protected maintenance detail only when fresh authorized; generic progress otherwise. Public help/emergency guidance accessible without personal data. No private route/query until all gates pass. First-use onboarding may collect ephemeral input before store creation, explicit consent creates verified encrypted store; no personal durable draft outside it. Existing ciphertext/marker/key mismatch never classified empty. Resume rechecks native protection, generation and app-lock timeout/continuity before route; a new authorized session epoch may be established by the coordinator within the configured timeout only if continuity is verified. Step-up handles are always revoked on background; unknown continuity requires fresh proof. Lock disabled means no optional app unlock prompt, not no authorization. Native auth session and safety checks distinct.

## View state protocol
View snapshot includes status initial/loading/content/empty/error/recalculating/concealed; data only when authorized and token current; command status idle/validating/queued/committing/committed/rejected/uncertain/canceled. Keep field-level validation localized; never optimistic-confirm training sets, approvals, deletion or backup. Query response includes generation, deletion epoch, source revision, session epoch and request sequence. View may show previous data during benign refresh only with same authorized generation and explicitly labeled stale; cannot use stale safety, actual target, draft base or preview for mutation. Projection results for deleted data are immediately hidden/invalidate; no stale fallback. On route disposal cancel subscriptions/queries; application-owned admitted writes and maintenance continue per protocol, no blind transaction cancellation. Never rely on dispose to save drafts. No mutation from build, redirect, provider recomputation, timer tick or notification callback.
```mermaid
flowchart LR
 V[View events] --> VM[Scoped view model]
 VM --> UC[Application commands]
 UC --> G[Authorization and maintenance]
 G --> D[Domain policy]
 G --> P[Store and native ports]
 P --> Q[Revision tagged queries]
 Q --> VM
 VM --> V
```
## View-model register
| ID | Model | Scope | State and responsibilities | Contracts | Constraint |
|---|---|---|---|---|---|
| VM01 | AppCoordinator | process | Bootstrap, readiness, concealment, generation, auth epoch, maintenance | UC01–03 | No private data in global state |
| VM02 | Onboarding | private route | Step, optional fields, inventory draft, readiness, candidate plan review | UC04–07 | No hidden approval; incomplete onboarding resumable only from protected durable state |
| VM03 | Home | private branch | Today, resume, readiness, decision summary, backup status | UC08,09,10 | One consistent revision; unknown distinct; no extra mandatory modal |
| VM04 | Profile | private route | Profile, goal proposal, measurements optional, safety input | UC05,06,11 | Goal changes L2; factual observation not approval |
| VM05 | Equipment | private route | Inventory, ratings, feasible config and alternatives | UC07,12 | Unknown rating visible; no automatic unsafe substitution |
| VM06 | Program | private branch | Week, slots, phase, cycle, plan review | UC13,14,15 | Approved vs candidate separate; no calendar unlock |
| VM07 | ExerciseLibrary | private route | Local search, filter, versioned guide and eligibility | UC16,17 | Historical read distinct from prescribe; no remote media |
| VM08 | Workout | private session | Session, exercise, set intent, draft, side status, confirm receipt | UC18–25 | One session across branches; durable confirmed facts only |
| VM09 | RestTimer | private session | Semantic timer snapshot, elapsed estimate and uncertainty | UC26 | One ticker only while visible; notifications not authority |
| VM10 | DecisionReview | private route | Exact delta, reason, evidence, constraints and proposal state | UC27–30 | Accepted != applied; stale proposal cannot be accepted silently |
| VM11 | SportRecovery | private route | Schedule, match importance, actual exposure and region fatigue | UC31,32 | Unknown time/contact explicit; no injury score |
| VM12 | Progress | private branch | History filters, comparable chart, unit/context and empty/error | UC33,34 | No stale chart after correction/delete; optional PR/measurement/heatmap gated |
| VM13 | HistoryDetail | private route | Frozen targets, effective actual, revision history, correction draft | UC35,36 | Correction not overwrite or new workout |
| VM14 | Backup | private route + coordinator | Backup age, stage/progress, verified/unverified/uncertain | UC37–39 | No passphrase, URI, private preview in global state |
| VM15 | Restore | private route + coordinator | Staged preview, replacement warning, activation status | UC40–42 | Second step-up and explicit confirmation; no merge |
| VM16 | SecuritySettings | private route | Lock preference, credential capability, key/recovery status | UC43,44 | Native broker authority not UI flag |
| VM17 | DataManagement | private route + coordinator | Deletion scope, impact preview, confirmation, cleanup status | UC45–47 | Deletion barrier; no cancellation after irreversible point |
| VM18 | SettingsHelp | private route or public help subset | Locale, theme, units, notification preferences, credits, recovery help | UC48–50 | Public help contains no personal values |
| VM19 | Recovery | public safe screen | Generic recoverable states, supported actions, retry/restore entry | UC01–03,40–42 | No private preview before auth, no auto reset |
VM14/15/17 progress owned by operation coordinator independent of route; private rendering separately gated. UC51 optional CSV uses VM14 or VM12 action only if feature admitted. Presentation widgets render localized reason codes and typed results; no calculations of eligibility or authorizing by hiding buttons.
## Official references reviewed 2026-12-01
[Flutter architecture guide](https://docs.flutter.dev/app-architecture/guide), [command pattern](https://docs.flutter.dev/app-architecture/design-patterns/command), [recommendations](https://docs.flutter.dev/app-architecture/recommendations), [Riverpod disposal](https://riverpod.dev/docs/concepts2/auto_dispose), [Flutter lifecycle](https://api.flutter.dev/flutter/dart-ui/AppLifecycleState.html), [Flutter navigation](https://docs.flutter.dev/ui/navigation), [go_router stateful shell](https://pub.dev/documentation/go_router/latest/go_router/StatefulShellRoute-class.html), [go_router restoration](https://pub.dev/documentation/go_router/latest/topics/State%20restoration-topic.html). Documentation review only; lifecycle events may be skipped and auto-disposal doesn't guarantee privacy or crash durability.

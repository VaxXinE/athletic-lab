# Navigation, guarded routes and UX handoff — Phase V
Information architecture proposal, not visual UI design or prototype. Five candidate branches Home/Program/Train/Progress/Profile. Keep current workout visible by resume affordance regardless branch; no duplicate active session. One root safe shell outside private navigation. Routes conceptual internal IDs, not exported URLs. All private IDs and parameters validated through authorized use case; no URI with name/health/notes/passphrase, no external deep link registration in V1. Allowlisted generic notification action may open app root only, requires fresh guard and user intent. Route state not security authority.

| Route | Scope | Entry / fallback |
|---|---|---|
| boot | safe root | verify control, key, store; no personal content |
| locked | safe root | native unlock or generic recovery/help; no private stack behind |
| recovery | safe root | typed key/integrity/unsupported/cleanup status; explicit permitted actions |
| maintenance | safe root | generic progress; authorized detail only; no route bypass |
| onboarding | private once protected | resume durable milestones; no account; explicit plan review |
| home | private branch | ready, today and resume |
| program | private branch | week/phase/cycle and reviewed plan |
| program/review | private | exact candidate and current token |
| library | private nested Program | local search, reviewed filter |
| library/variant | private | validated variant revision and purpose; retired history only |
| train | private branch | current active/paused session or today; no automatic start |
| train/readiness | private | inline/panel check; unknown blocks relevant prescription |
| train/session | private | current session identity; draft and timer |
| train/summary | private | committed completed/partial result |
| decision/review | private modal or route | current proposal; stale reload, no auto accept |
| sport | private nested Program | schedule, recovery, exposure |
| progress | private branch | metric/filter, consistent history |
| progress/history | private | validated session/actual; missing/deleted -> safe fallback |
| profile | private branch | profile, gear, goals, settings |
| profile/equipment | private | inventory and constraints |
| profile/backup | private | receipt/reminder, export/import entry |
| profile/restore-preview | private + fresh scoped auth | stage and preview token; no restoration persistence |
| profile/security | private | native lock and capability settings |
| profile/data | private + step-up for preview | deletion/reset scope and warnings |
| help | safe public subset or private | offline guidance/credits; public subset no personal values |

## Guard order
1. Root lifecycle concealment and native protection; boot/recovery before protected routes. Lock and maintenance safe shell have no private widgets mounted. 
2. Validate route allowlist, internal parameter types and current generation/session epoch; unknown route goes safe default, no private IDs in logs. 
3. Enforce onboarding complete where required, session ownership/current status, feature priority (Should disabled -> explanation), reviewed content purpose. No opening a stale workout from route ID.
4. Sensitive screen preview requires action-bound step-up; privileged write always service-side auth + exact revision/epoch and explicit confirmation; UI route access never grants write.
5. Route mapping is a pure function of coordinator state and validated intent; no queries or writes in redirect, no repeated native prompt loop. Preserve at most safe in-memory destination category while locked; after unlock re-resolve current data, not old action. Restore/reset/deletion clears all private route stacks including offscreen tabs; use fresh initial route. 
Back/navigation: dirty form offers keep draft/discard/stay; leaving workout may keep active session or explicitly pause, never implicitly complete. System back/gesture same rule and accessible cancel. During admitted maintenance before irreversible commit offer cancel only if coordinator can guarantee safe abort; after commit show finishing/recovery with no false cancel. OS process death still possible; use persistent protocol. No trap that prevents stopping physical activity. Urgent safety guidance does not depend on save success or navigation. 
## Interaction budget
Post-onboarding start ordinary eligible workout from Home: (1) Start today's workout -> readiness inline, (2) confirm readiness/start -> active session; if plan review required (3) explicit review/start when applicable. Count actual taps/confirmations, not screen count; routine flow with ready profile and reviewed target <=3 interactions. Mandatory safety, fresh auth, equipment resolution and explicit L2 changes may require additional steps; record separately, never bypass to hit metric. Resume after unlock uses one resume affordance and revalidation; no automatic start. Train branch similarly direct, no repeated entry. 
UX: numeric keyboard with explicit locale decimal display, validation not rounding silently, previous values only drafts; field labels/units, large touch targets (candidate 48 logical px with platform accessibility review), semantic names/order, large text without truncating safety/confirmation, high contrast and non-color status, dark/light, reduced motion support; Indonesian strings with bilingual names. Don't announce timer every second to screen reader; accessible remaining time on demand and meaningful transition. Error focus first invalid field; safety stops visible before details. Loading/empty/recalculating/recovery screens, no fictitious zero or chart. Confirmation dialogs only material changes/destructive operations; no alert fatigue. UX design/physical accessibility validation later.

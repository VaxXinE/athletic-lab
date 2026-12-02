# UX04 — State atlas and review checklist (paper only)
2026-12-02; source 8efb2c0c20b46315b8cb12d4cbcf260e0a57fca8. Companion [wireframes](UX04_LOW_FIDELITY_WIREFRAMES.md). The variants below preserve UX03 contracts; placement is provisional, no runtime test.
| Surface | Normal | Alternate/failure layout and recovery |
|---|---|---|
| Safe root | generic boot -> authorized shell or verified-empty onboarding | locked: no private tabs or snapshot; key/integrity failure: recovery only; maintenance generic progress/cancel only before safe boundary |
| Home / train | fresh eligible explicit start; existing session first | unknown/held: reason + readiness/gear resolution, no start bypass; pending schedule not missed; error distinct from empty |
| Active / set entry | target/previous/actual draft visually distinct; explicit confirm | validation retains draft; busy/committing status; uncertain shows reconcile, no duplicate set; committed receipt before feedback; physical stop always reachable |
| Timer | visual countdown with optional cues | clock uncertain: review/reset; no invented elapsed; after lock resume revalidate; screen reader on-demand time |
| Decision | L0 explanation; L1 bounded internal; L2 before/after/approve; L3 hold | stale re-review; accepted not applied; declined/deferred remain distinct; no safety override |
| Sport | schedule + factual log | unknown timing/exposure labeled; conflicting context blocks stale recommendation |
| Progress | comparable data with coverage | genuine empty vs unknown/recalculating/error; correction creates revision and invalidates affected metrics |
| Backup | explicit export, status of coverage and verification | written-unverified, failed, uncertain, receipt pending distinguished; reminder not reset until correct evidence; no automatic cloud |
| Restore | encrypted stage, fresh preview proof, replace warning, separate activation proof | auth denied -> safe shell; stale preview invalid; paused restored session; no merge; failure -> preserve original where safe or recovery |
| Key/deletion/reset | explicit scope, fresh proof, boundary | cancellation only before safe commit; cleanup pending; no old private view, rollback below floor, or automatic reset |
## Layout walkthroughs (not measured)
Ordinary eligible Home: explicit start (1), final explicit confirmation if required (2); active only after service result. Train branch from another tab: tab (1), start (2), optional final confirmation (3). Safety/auth/gear exceptions counted separately without bypass; never label routinely mandatory steps as exceptions merely to pass. Resume visible in authorized branch shell and after unlock, fresh revalidation required. Active focus must retain one-action access to overview, guide, and physical stop; validate with future real taps.
## Future review
- Check every primary/alternate state with synthetic scenarios, including uncertain receipt and interrupted workout, native proof cancellation, restore replacement, deletion cleanup and lock concealment. Link to existing AST in UX03; no new test IDs.
- Screen reader reading order and labels; large text/reflow, target size candidate 48 logical px, contrast non-color semantics, keyboard focus and visible stop; no visual or device measurement yet.
- Compare focused layout with whole-session list: choose focused + visible overview for reduced attention burden hypothesis, preserve all exercise selection/warmup/cooldown and no forced sequence. No user validation.
- Pending TF04/05 exact native prompts and recovery; TF06/08 schema/receipt/typed state; TF07 domain thresholds; FV05 verify intent and eligible recovery route/UC; media rights and performance. Render as conceptual unavailable/review-only until contract resolved; no hidden scope grant. 
- Owner review of layout, then separate UX05 visual system permission. H0–H2 deferred, not passed. No implementation or gate waiver.


2026-12-02: Owner approval recorded in [UX04 approval](UX04_OWNER_APPROVAL.md); independent review, usability, render and device verification remain pending.

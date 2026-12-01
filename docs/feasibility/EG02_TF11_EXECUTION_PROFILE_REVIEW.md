# TF11 execution-profile and historical taxonomy candidate v0.2
2026-12-01; input 5a155a66ca8405cdc50395fd6cfdb3ffa2440401. 79 unique candidate variant slugs, 54 families,45 pattern labels (static family-map inventory). 0 release-reviewed; at least60 reviewed eligible movements including every used seed/regression remain release gate; splitting profiles does not increase reviewed movement count. No content/media generation, professional review, exercise prescription or freeze.
## Identity choice
Prefer one historical variant_snapshot per (variant_key,content_version,execution_profile_key,profile_version,taxonomy_version), comparison_key bound to that exact reviewed profile. Alternative separate profile snapshot table only if 40-table approach cannot enforce consistency; owner review required. Role rows reference exact snapshot, not family or variant alone. Existing IX24 uniqueness cannot represent multiple profiles/taxonomy; replace candidate as above, no silent history merge. Catalog editorial revision and execution-profile material revision separate. Exact equivalence mapping may retain comparison_key only reviewed, explicit and versioned; no family/name/alias inference. Progression track and target epoch distinct: stable track reviewed scope, material target change new epoch, revision-only reschedule may carry epoch; correction/import never mints new exposure. M03 trusted installed manifest decides current eligibility; imported snapshot only historical data, never review authority. Historical taxonomy parent closure embedded in public_metadata candidate (nodes key,parent nullable, taxonomy_version), validate acyclic one parent, no conflicting same-version definitions across snapshots; role mapping to exact historical keys, unknown explicit, no reclassify on app update. If closure not safely bounded, propose separate registry/table; no new approved count. M08 comparison series metric version plus reviewed profile/context minus explicitly plotted axis, no progression authority.
## Candidate profile review queue (all 79 individually mapped to review class)
The table enumerates candidate distinctions, not approved mode/technique or actual profile IDs. Exact per-variant permitted modes/channels/purpose, equipment, anatomical roles, tolerance, cues, safety, evidence, rights and reviewer digest still required.
| Variant | Family | Pattern | Review class | Required distinctions |
|---|---|---|---|---|
| floor-press | floor-press | horizontal-press | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| paused-floor | floor-press | horizontal-press | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| wall-push | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| incline-push | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| knee-board | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| board-push | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| paused-board | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| tempo-board | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| close-board | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| wide-board | push-up | horizontal-press | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| shoulder-press | overhead-press | vertical-press | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| one-arm-row | row | horizontal-pull | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| bent-row | row | horizontal-pull | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| pullover | pullover | shoulder-extension | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| lateral-raise | lateral-raise | shoulder-abduction | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| reverse-fly | reverse-fly | horizontal-abduction | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| shrug | shrug | scapular-elevation | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| curl | elbow-flexion | elbow-flexion | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| hammer-curl | elbow-flexion | elbow-flexion | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| triceps-extension | triceps-extension | elbow-extension | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| wrist-curl | wrist-flexion | wrist-flexion | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| reverse-wrist | wrist-extension | wrist-extension | press/row external variants | external rep profile(s), exact shared vs paired vs unilateral reviewed; implement, grip, support, channels, ROM/tempo/purpose |
| bw-squat | squat | bilateral-knee-dominant | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| goblet-squat | squat | bilateral-knee-dominant | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| double-squat | squat | bilateral-knee-dominant | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| sumo-squat | squat | bilateral-knee-dominant | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| split-squat | split-stance | unilateral-knee-dominant | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| reverse-lunge | split-stance | unilateral-knee-dominant | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| lateral-lunge | lateral-lunge | lateral-knee-dominant | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| hinge-drill | hinge | hip-hinge | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| rdl | hinge | hip-hinge | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| single-rdl | hinge | hip-hinge | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| kb-deadlift | hinge | hip-hinge | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| kb-swing | ballistic-hinge | power-hinge | ballistic | reviewed ballistic external rep profile; dynamic rating, distinct from RDL/deadlift |
| bridge | bridge | hip-extension | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| single-bridge | bridge | hip-extension | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| walkout | hamstring-walkout | knee-flexion | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| hip-abduction | hip-abduction | hip-abduction | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| hip-adduction | hip-adduction | hip-adduction | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| calf-raise | calf-raise | plantarflexion | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| bent-calf | calf-raise | plantarflexion | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| single-calf | calf-raise | plantarflexion | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| tibialis | tibialis-raise | dorsiflexion | lower body rep variants | review actual resistance source, bilateral/unilateral, stance, support, ROM, channels; bodyweight vs external separate |
| dead-bug | dead-bug | anti-extension | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| front-plank | front-plank | anti-extension | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| knee-side-plank | side-plank | anti-lateral-flexion | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| side-plank | side-plank | anti-lateral-flexion | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| bird-dog | bird-dog | anti-rotation | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| reverse-crunch | reverse-crunch | trunk-flexion | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| farmer-carry | carry | loaded-carry | carry | static/timed vs walking/distance, channels, grip, route context; never merge |
| suitcase-carry | carry | loaded-carry | carry | static/timed vs walking/distance, channels, grip, route context; never merge |
| external-rotation | external-rotation | shoulder-external-rotation | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| wall-slide | wall-slide | scapular-control | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| scap-push | scapular-push | scapular-control | board/bodyweight press | bodyweight rep or reviewed rehearsal; wall/floor/board support, height, grip, knee/feet, rating, tempo |
| wall-sit | wall-sit | knee-dominant-isometric | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| single-balance | balance | balance | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| short-foot | foot-control | foot-control | core and isometric | declared reps vs timed profile, side/support and posture; purpose separate |
| march | locomotion-warmup | locomotion | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| walk | locomotion-warmup | locomotion | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| arm-circles | arm-circles | shoulder-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| shoulder-rolls | shoulder-rolls | shoulder-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| hip-circles | hip-circles | hip-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| ankle-mobility | ankle-mobility | ankle-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| ankle-circles | ankle-mobility | ankle-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| thoracic-rotation | thoracic-rotation | thoracic-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| dynamic-arm-swing | arm-swing | dynamic-shoulder-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| chest-stretch | chest-stretch | static-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| hip-flexor-stretch | hip-flexor-stretch | static-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| calf-stretch | calf-stretch | static-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| cross-body-stretch | shoulder-stretch | static-mobility | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| breathing | breathing | relaxation | conditioning and mobility | review purpose, reps vs duration, support/ROM, external load if applicable; no inferred resistance dose |
| snap-down | landing-rehearsal | landing | sport skill/rehearsal | review purpose and reps/time; snap-down nonairborne; no sport contacts inferred |
| cmj | vertical-jump | vertical-power | airborne power | review contact mode, surface/landing, effort, type/side; no automatic eligibility |
| approach-jump | vertical-jump | vertical-power | airborne power | review contact mode, surface/landing, effort, type/side; no automatic eligibility |
| approach-footwork | approach-footwork | sport-skill | sport skill/rehearsal | review purpose and reps/time; snap-down nonairborne; no sport contacts inferred |
| lateral-shuffle | lateral-shuffle | lateral-locomotion | sport skill/rehearsal | review purpose and reps/time; snap-down nonairborne; no sport contacts inferred |
| skater-bound | lateral-bound | lateral-power | airborne power | review contact mode, surface/landing, effort, type/side; no automatic eligibility |
| passing | passing | sport-skill | sport skill/rehearsal | review purpose and reps/time; snap-down nonairborne; no sport contacts inferred |
| spike-warmup | spike-warmup | sport-skill | sport skill/rehearsal | review purpose and reps/time; snap-down nonairborne; no sport contacts inferred |
79 candidate records remain; no new profile slug minted. Seed coverage 52 candidate slugs per baseline; exact reviewed versions for every used slot/alternative before activation. Edges exact source/dest profile version, hard filter before rank, no self/progression cycle, bounded search depth candidate3, no automatic substitute or vertical pull equivalence, L2 material change. No forced max test, no role activation percentages. Acceptance paper: same slug static vs walking carry separate; same variant board grip/support unknown isolated; typo reviewed equivalent vs material profile change; taxonomy parent cycle/conflicting closure reject; historical retired readable but not eligible; restored reviewed flag not trusted; unknown profile unsupported wire rejects or reviewed historical-only preservation. Review exact profiles/edges independently with qualified reviewer, QA and rights review. TF11 remains open.

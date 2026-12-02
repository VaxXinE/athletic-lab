# UX05 — Athletic Lab visual design system v1.0 (provisional)
2026-12-02; pinned owner-approved UX04 baseline 8b86c5b83d667a15dfd993f0675848f6f6b70d45. UX05 design-only, zero cash. H0–H2 deferred NOT PASSED, no executable authority or technical freeze. All existing features, 45 conceptual contexts, 21 journeys and five branches retained. No production logo, font redistribution, implementation, UX06 screens, Figma or prototype.
## Direction and rationale
Three desk directions considered: Graphite & Volt (neutral high-contrast surfaces + restrained energetic accent; candidate selected for review), Monochrome Steel (very calm but primary actions less distinctive), Navy & Ice (technical/cool but weaker athletic differentiation). No user comparative test, competitor copying or claim of final brand approval. Choose Graphite & Volt as analyst recommendation; use accent only for primary action, selection and focus, not as success status. Avoid gradients, excessive shadows, glossy surfaces, clutter, generic motivational gamification, charts without data and pressure to finish. No new feature or identity asset approved.
## Tokens
[JSON design tokens](UX05_DESIGN_TOKENS.json) is non-executable candidate data; no design-token tooling dependency selected. System typography candidate (iOS and Android system fonts, platform fallback; use tabular numerals if available; no font bundled). No custom font licensing or downloading. Typography table:
| Role | Logical size / line | Weight | Use |
|---|---|---|---|
| display | 32/40 | 700 | rare major heading |
| title | 24/32 | 700 | screen title |
| section | 20/28 | 600 | section heading |
| body | 16/24 | 400 | content and instructions |
| label | 14/20 | 600 | control text |
| caption | 12/18 | 400 | supplemental metadata only, never critical |
| metric | 40/48 | 700 | value + labeled unit |
| timer | 48/56 | 700 | countdown, accessible label |
Spacing base 4: 4/8/12/16/24/32/40/48. Page inset 16 compact, 24 wide; max content width 640 candidate, content stacks/reflows as needed, no fixed-height text boxes. Corner radius 8/12/16/24, pill only for compact filters where useful. 48 logical px min interactive target (primary min-height 56), controls grow with text; 20/24 icon glyphs inside target; semantic labels, native platform behaviors. Focus outline 2 + offset 2; use token against adjacent allowed surface, not accent on accent; verify geometry and obscuration later. Low-motion transitions 120/180/240ms candidate; system reduced-motion -> no nonessential animation. No motion or timer cue necessary to understand state. No custom shadow required; surface hierarchy and borders where meaningful.
## Theme usage
| Semantic role | Dark | Light |
|---|---|---|
| canvas | #101417 | #F4F6F2 |
| surface | #191F24 | #FFFFFF |
| raised | #222A30 | #E8EDE7 |
| text | #F4F6F5 | #18211C |
| muted | #B8C2C5 | #4B5B52 |
| border | #728087 | #6E7E74 |
| accent | #C7F45A | #315E0C |
| onAccent | #172208 | #FFFFFF |
| success | #75D9A2 | #17633D |
| warning | #FFD078 | #805000 |
| danger | #FF9B9B | #A52632 |
| info | #9CCBFF | #205C9C |
| focus | #C7F45A | #315E0C |
Opaque tokens only for tested pairs. Use text/muted/accent and semantic status foreground on canvas/surface/raised; onAccent on accent. No translucent blends, alpha dimming or untested overlays for important text. Border/focus on tested backgrounds; disabled still readable with reason, not color/opacity only. Dark/lite equal support; default follow system candidate, preference local. No red/green-only comparison. Security state label not visual proof.
## Layout and visual grammar
Mobile-first single column 320/390 logical width reference; wide candidate >=600 reflow, no new desktop product. Larger accessibility text including 200% review scenario and OS max supported size must reflow without clipping; no clamp, safe-area and keyboard-aware controls, sticky action does not obscure focus or safety stop. Native auth/picker OS-owned, no fake OS controls; safe root generic only. Five tab labels Beranda/Program/Latihan/Progres/Profil, icons supplement labels; active session context keeps overview, guide, timer and stop. Use one primary CTA except independent immediate safety stop. Secondary actions remain visible. Iconography: simple 2-unit consistent outline candidate, functional filled selected state optional, semantic labels, no final icon pack or asset license selected. Exercise media only reviewed exact variant placeholders, no generated anatomy or production assets.
## Data and chart styling
Values use tabular figures, explicit units/mode/side, period & coverage; target = labeled reference, previous = comparable labeled reference, actual = only confirmed effective data. Draft input separate. Line for comparable time series, bar for comparable discrete categories, table when comparison insufficient; axis/units/baseline honest, gap/unknown not zero, no smoothing/invented series. Distinguish series by stroke/dash/shape + direct labels, not color alone; use tested semantic colors on approved backgrounds and direct accessible exact-value table. Grid decorative only; no misleading PR/max estimation, recovery score or heatmap. No actual athlete data.
## Sources and limitations
WCAG 2.2 SC 1.4.3 and 1.4.11 are design contrast references, not blanket native conformance: https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html ; https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html . Android 48dp target https://developer.android.com/guide/topics/ui/accessibility/apps ; Apple touch target 44pt guidance https://developer.apple.com/design/tips/ ; Apple typography https://developer.apple.com/design/human-interface-guidelines/typography ; Flutter accessible UI https://docs.flutter.dev/ui/accessibility/ui-design-and-styling . Reviewed 2026-12-02. 48 logical candidate conservative across targets; verify actual dp/pt mapping. No SDK API selection. [Component contracts](UX05_COMPONENT_AND_STATE_SPEC.md), [contrast and trace](UX05_CONTRAST_AND_TRACEABILITY.md), [static specimens](UX05_COMPONENT_SPECIMENS.svg). Owner review required; UX06 awaits approval.


2026-12-02: [Owner approved Graphite & Volt as provisional visual baseline](UX05_OWNER_APPROVAL.md). UX06 authorized; no final brand/technical approval, device or independent accessibility signoff.

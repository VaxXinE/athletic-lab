# Equipment constraint solver — design only
TD-018/019/020, TBR-016–018; no executable solver or inferred user ratings.
Inventory: handle own mass, collar mass/count/compatibility, plate lots mass/count/bore/thickness, sleeve capacity, verified rating basis (total vs added load), safe condition, static/dynamic suitability, board/support stability and capacity. Unknown required physical/rating evidence prevents new affected configuration; marketed kit total not proof of capacity. Fixed weights and kettlebell independently verified.
Assign bounded nonnegative integer plate counts by lot/handle/sleeve. Total across simultaneously used handles <= inventory count. Verify collars, dimensions, rated capacity and suitability. Symmetric matched plate multiset per adjustable handle unless manufacturer-reviewed alternative explicitly supports otherwise. Bilateral equal prescribed load default unless reviewed explicit safe asymmetry; sequential unilateral can reuse same handle. Shared load one implement. Total grams=handle+collars+allocated plates. For positive current channel c, new >c and 100*new<=110*c (checked integer arithmetic); every increased channel must pass. Zero-to-loaded L2 baseline. Choose smallest safe attainable positive increment; proposed ties fewer plate changes then stable lexicographic lot/handle IDs. Finite bounded enumeration, no upward approximate solution if resource bound exceeded; return unresolved/unknown distinct from infeasible. Exact limits benchmark later. Gear revision invalidates dependent proposal/current prescription. No automatic purchase.
| Synthetic example | Result |
|---|---|
| Base1000g with three 1000g plates, symmetric | 1000/3000g if verified; 4000g not symmetric |
| Two bases1000g, four 1000g plates, request5000g each | Needs eight plates, infeasible; 3000g each candidate |
| 5000 ->5500g | 10%, L2 only if other gates pass |
| 5000 ->6000g | 20%, reject |
| Static KB rating only | No dynamic swing |
| Board rating unknown | Hold board; independently eligible reviewed alternative only |
Substitution hard filters reviewed content, purpose/pattern/primary target, gear/space/support/skill, pain/restriction, fatigue/time before ranking. Rank purpose/primary target then pattern, feasibility, fatigue, preference/time; tie stable ID, exact ranking review pending. Explain differences, no equivalence claim, new baseline and L2; no safe candidate -> gap/skip. Row not vertical pull; board grip not universal ladder; no bodyweight effective external mass or weighted push-up default. No bypass pain.

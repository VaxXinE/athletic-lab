# Feasibility cost and resource planning — estimates only
Date 2026-12-01. No spending, enrollment, cloud rental, device purchase, CI execution or supplier quotes. Cost estimates in USD for published platform fees and person-days for effort; no exchange-rate conversion or local tax estimate. No inferred owner budget. Default cash authorization is zero until explicit approval. Existing hardware, spare devices, Mac/Xcode access, reviewers and account status unknown.
## Incremental effort estimate (candidate, one person-day = 8 engineering hours)
| Work | Low days | High days | Assumption |
|---|---:|---:|---|
| FV01 capability/route | 0.5 | 1 | existing access |
| FV02 source/dependency review | 1 | 2 | small graph |
| EG02 contract/trace review | 1 | 3 | independent reviewers separately |
| FV03 encrypted provider trial | 1.5 | 3 | both native targets available |
| FV04 native security/generation | 2 | 4 | controlled lab, protocol iteration may exceed |
| FV05 backup interop | 1.5 | 3 | candidate wire registry reviewed |
| FV06 capacity/performance | 1 | 2 | synthetic fixture and physical devices available |
| FV07 sample content review coordination | 0.5 | 1 | excludes full art production/professional fees |
| FV08 platform capability | 1 | 2 | development route, excludes final release build |
| Freeze evidence and decision review | 0.5 | 1 | evidence consolidated |
| Total | 10.5 | 22 | sequential person-days, not calendar promise |
| With 20% contingency | 12.6 | 26.4 | planning allowance only |
Approximately 84–176 engineering hours base, approximately 101–211 hours with reserve. This re-estimates feasibility scope relative to Discovery's architecture/spike 8–15 person-days; architecture documentation already produced, no retroactive billed hours; don't add both estimates for same work. Full implementation estimate re-baseline after feasibility. Independent exercise/security/rights reviewer time and costs not included; obtain quotes, no assume free. 
## Cash budget scenarios
| Item | Lean local trial | If access missing / later |
|---|---|---|
| Flutter/Dart/local toolchain | no license fee assumed for standard SDK use, verify terms | hardware/time separate |
| Existing Android/iPhone/Mac | $0 incremental only if available | borrow with consent or obtain local quotes for rental/purchase, no procurement now |
| Apple free developer account | $0 candidate development-only, profiles 7-day expiry | paid Apple Developer Program $99/year before local price/tax, only if owner approves |
| Android limited distribution | $0 candidate if eligible | policy/actual device check, no registration now |
| Google Play | not needed in feasibility | optional store enrollment separate, baseline $25 one-time recheck at purchase |
| GitHub standard hosted runners on public repo | standard compute free per official docs, no CI now | larger runners/storage/other services may cost; privacy and exact billing review |
| Cloud Mac/device lab | $0 if not used | quote by approved provider/time/storage, no real user data or long-lived secrets |
| Qualified exercise and independent security review | unknown | written quote/scope required |
| Content sample assets/rights | unknown | original-first, review cost/rights separately |
| Runtime infrastructure | $0 recurring server/cloud by architecture | not total development or maintenance cost |
Scenario A existing suitable hardware + free development route, no paid tools: platform cash could be $0; labor/reviewer/media costs still unknown. Scenario B paid Apple membership if actually needed: add $99/year before local currency/tax; no automatic purchase. Scenario C missing Mac/reference devices/reviewers: total unknown until approved quotes. No promise zero-cost iOS test or permanent installation.
Budget formula: engineering person-days * owner-approved day rate + reviewer quotes + hardware/rental + authorized fees + contingency for uncertain labor/cash (do not double-count 20% person-day reserve). Track one-time/annual/usage separately; use local invoice and exchange rate only if requested/verified at decision time. Stop before spend exceeds explicit cap; no open-ended cloud billing. 
## Sources rechecked 2026-12-01
[Apple enrollment](https://developer.apple.com/help/account/membership/program-enrollment/) $99 annual; [free developer account](https://developer.apple.com/help/account/basics/about-your-developer-account/) development provisioning 7 days; [Android developer verification](https://developer.android.com/developer-verification) initial participating-store rollout in Indonesia Sep30 2026; [Nov19 official update](https://developer.android.com/blog/posts/android-developer-verification-2027) limited accounts up to 50 authorized devices; [GitHub billing](https://docs.github.com/en/actions/concepts/billing-and-usage) standard hosted public runner compute free. Rules/fees may change; no account eligibility or final invoice verified. Local pricing, hardware, reviewer and cloud quotes missing.

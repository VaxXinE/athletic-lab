# FV01 device and development prerequisite assessment — blocked on actual inventory
Read-only official policy/platform review completed at document level 2026-12-01. No access to owner computer/phones; do not infer device from chat location or connector. No diagnostics, commands, installations, registration, account change or spend. 
| Capability | Documented/candidate requirement | Actual evidence |
|---|---|---|
| Android owner device | min API31 (Android12), arm64, patch support, native credential available; current and minimum physical device matrix | Unknown |
| Android reference | 4/16KiB runtime, lower-memory 4GB candidate, second OEM; emulator supplemental | Unknown |
| iPhone owner/reference | candidate iOS18+ arm64, min/current physical, Face ID/credential capability | Unknown |
| Development host | Windows/macOS/Linux for Android supported; Mac/Xcode required native iOS | Unknown |
| Apple host | prefer Apple Silicon, Xcode26 macOS15.6–26.x or Xcode27 macOS26.6+, choose stable supported patch based on actual OS/device | Unknown |
| RAM/storage | practical planning recommendation 16GB RAM, 100GB free for local SDK/cache/one simulator/emulator, 32GB helpful if both platforms/emulators used; not official minimum or guaranteed capacity | Unknown |
| Android toolchain | Flutter3.50.1 template Gradle9.5.0/AGP9.3.1/KGP2.4.20/NDK28.2.13676358; JDK17 min, patched supported distro/version TBD | Not installed/verified |
| iOS dependency manager | SwiftPM default from Flutter3.44; inspect plugin support/fallback, no CocoaPods assumed | Unknown |
| Lab access | disposable synthetic install, no real personal data/device credential changes | Unknown |
| Account / route | free Personal Team development candidate, 7-day expiry from baseline; paid Ad Hoc later separate; Android limited distribution 50 eligible devices per Nov update; actual installer and policy recheck | Unknown |
| Budget / reviewers | zero spend authorized, existing effort estimate 10.5–22 person-days; quotes/device access/qualified reviewers TBD | Unknown |
Official Flutter3.50 deployment support Android24–37 / iOS15–27, iOS CI tested 18 and 26; not product compatibility. Android page-size guidance AGP>=8.5.1/NDK>=r28 + compatible prebuilt dependencies necessary, not proof. Exact patch/host compatibility check and reference device test mandatory. Android-first read-only planning can proceed but iOS physical feasibility cannot be waived. Do not buy Mac based only on these docs.
## Repo read-only governance
2026-12-01 GitHub rulesets API returned []; branch protection API returned 403 (integration not authorized to read). Cannot conclude no branch protection, MFA, secret scanning or permission settings. Owner-provided sanitized confirmation or explicitly granted read-only evidence needed; no admin changes.
## Intake (private/coarse, no secrets)
Owner may provide Android model/OS and patch month if known, iPhone model/OS, PC/laptop OS/CPU architecture/RAM/free storage, Mac access (own/borrow/none/unknown), spare test devices, current Apple developer membership yes/no, budget ceiling and reviewers available/unknown. No serial/IMEI/UDID, credentials, PIN, keys or actual backup. Record only coarse capability status in public repo after owner consent; no real private profile. If no Mac, consider borrowed trusted Mac or approved remote route later; no cloud procurement now. FV01 FE001/004 blocked, FE002/003 partial. 


[Private coarse intake packet](OWNER_PREREQUISITE_INTAKE_PACKET.md) prepared; all actual facts still unknown. FE001/004 blocked, FE002/003 partial; no procurement, diagnostic or device validation.


2026-12-01: Private prerequisite assessment is maintained outside the public repo; prior unknown inventory wording is historical, not a statement of current owner facts. Generic approved direction and criteria only; no actual device/host admission or published individual inventory. [Review](PROVISIONAL_DEVELOPMENT_DIRECTION.md)


2026-12-01: [FV08](FV08_PLATFORM_FEASIBILITY_REVIEW.md) rechecks generic route policy; older FAQ20 vs newer50 limited distribution discrepancy noted, Apple Personal Team7-day limitation retained. No actual private inventory, account or device admission.

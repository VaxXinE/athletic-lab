# Platform and personal distribution feasibility — v0.7 baseline companion; candidate technical parameters
DC-007 approved personal-first strategy; specific routes/devices/costs not approved by that decision. Official sources reviewed 2026-12-01; recheck current rules before actual release. No eligibility, device, build or purchase verified.

## Candidate device matrix
| Dimension | Proposed |
|---|---|
| Flutter | Pinned stable selected at architecture; observed framework 3.50 support Android API24–37/iOS15–27; framework support not app support |
| Android | Minimum Android12/API31, arm64 primary; prefer currently patched devices |
| iOS | Minimum iOS18 arm64 iPhone |
| Physical reference | Min and current OS on both; Android lower-memory 4GB candidate and second OEM, iPhone oldest supported physical model and current OS; actual owner phones privately |
| Toolchain | Flutter/Dart, Gradle/JDK/NDK, macOS/Xcode and native libraries audit; Apple Silicon Mac preferred if acquiring; iOS native build/sign needs compatible Mac environment |
| UI | Phone portrait primary, small screens/large text; no watch/desktop/web/tablet optimization requirement |

Minimum OS is proposal, not guarantee of patch support. Test actual SQLCipher candidate, keychain/keystore, biometric/fallback, file picker, OS exclusions, notifications, ABI/page-size requirements, app identity and upgrades. Emulator supplemental only. Build SDK differs from deployment minimum: ordinary Play new/update apps target API36+ since Aug 31 2026; App Store Connect requires Xcode26+ with iOS26 SDK or later since Apr 28 2026, subject to future change. Verify before submission.

## Android in Indonesia
Official guide updated Nov 30 2026: developer verification rollout began Sep 30 2026 in Indonesia/Brazil/Singapore/Thailand initially participating stores on certified devices, broader rollout 2027. Latest official update expands hobby/personal limited distribution from 20 to 50 devices, no government ID or registration fee; older pages may still say 20. Full verified distribution, limited distribution and advanced unregistered sideload are distinct routes; ADB workflow unchanged per guide. Do not assume all direct sideload is blocked today, nor that APK is guaranteed installable everywhere. Preferred personal candidate: signed APK, limited distribution via Android Developer Console where applicable; verify actual installer/OS/regional policy and updates on owner device. No disabling protections or bypass. Play optional separate decision: USD25 one-time, new personal accounts after Nov 13 2023 need 12 continuously opted-in closed testers for 14 days before applying production access (not guaranteed approval). Review health declaration, data safety, privacy policy, target SDK at submission. No store launch now.

## iOS
| Route | Constraints | Fit |
|---|---|---|
| Free Xcode Personal Team | 7-day provisioning expiry and limitations | Development only |
| Paid Ad Hoc | USD99/year membership; up to 100 registered devices per product family/year; profile/cert expiry and renewal | Personal candidate, verify actual installation, offline launch and renewal |
| TestFlight | Paid membership; build usable up to 90 days, beta processing/review as applicable | Beta only |
| App Store | Paid membership, SDK/privacy/health/metadata and review requirements | Optional future choice |
No arbitrary permanent unsigned IPA, enterprise misuse, unofficial signing or jailbreak. Alternative regional channels not assumed eligible in Indonesia. Account, team identity, device registration and signing privately owned. Verify expiry, reinstall and upgrade effects, backup before expiry, avoid uninstall when update feasible. No guarantee indefinite ad hoc execution. Store may be convenient later but not automatic. Installation/signing may use internet; offline runtime tested after installation.

## Release identity and cost
Unique stable package/bundle ID chosen and availability verified at architecture. Maintain signer lineage and IDs, test channel changes; Android apksigner, cert fingerprint and trusted artifact SHA256, iOS provisioning/entitlements and physical tests. No keys/UDIDs in repo/chat. Owner approval before accounts, purchase or signing.

Runtime server/database/cloud AI infrastructure USD0 recurring by design, not all project costs zero. Android limited distribution no registration fee if eligible; optional Play USD25 one-time; Apple paid USD99/year before local price/tax. Existing hardware may have zero incremental cost; otherwise obtain local quotes for Mac/phones. CI/macOS runner costs depend on use; prefer local build. Professional exercise/media and security review quotes needed; cannot assume free. No FX quote.

Illustrative effort after discovery, person-days: architecture/spikes 8–15; UX 6–12; foundation/security 15–25; content/media 15–30; workout/catalog 15–25; adaptive/sport 12–22; analytics/backup 10–18; QA/release 15–25. Sum 96–172 person-days, ~116–207 including 20% reserve rounded up; estimate not measured or a calendar promise. Assumes experienced engineer, >=60 reviewed variants from 79, no animations/public store launch; reviewer hours, hardware and fees separate. Re-estimate after feasibility and media pilot. Maintenance planning allowance 2–5 person-days/month in active maintenance; incidents may exceed.

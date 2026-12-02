# DEV01 — Isolated Flutter source foundation
Synthetic only, no production entry. [Authorization](../../docs/planning/DEV01_OWNER_AUTHORIZATION.md). No athlete data, workout mutation, persistence, auth, crypto, backup, telemetry, network APIs, signing or release. Five previews and theme selector only; 45 IA contexts remain target scope. Flutter/Dart candidate floors 3.27/3.6, not tested or frozen. SDK-only direct runtime dependency; SDK flutter_test dev dependency. Native runners and lockfile intentionally absent. Six sandbox tests passed locally on 2026-12-02. No production domain or fake security abstractions.

## Historical DEV01 local verification (2026-12-02; not current revision)
Using Flutter 3.47.4 / Dart 3.13.3, the optional trial below was created in a temporary directory without changing tracked platform files. `flutter pub get --offline` passed, `flutter analyze --no-pub` reported no issues, and `flutter test` passed six tests on the DEV01 revision; this historical record is not evidence for the later test files. One unused import was removed from `app_tokens.dart` after the first analyzer run; these results are from the final source. See the [verification record](../../docs/planning/DEV01_DELIVERY_AND_VERIFICATION.md).

This verifies the synthetic Flutter source with this installed SDK. It does not verify the declared minimum SDK versions, Android/iOS builds or devices, accessibility on devices, real data handling, or any production acceptance check.

## Optional local trial
Use an existing SDK and cached artifacts. From root of a local repository clone, run in a POSIX shell (use a subshell if desired). Fresh temporary workspace, no tracked overwrite. If SDK initialization or offline resolution needs downloads, stop and report; no online workaround or install under this scope. SDK tooling may perform initialization; use offline environment if strict no-egress is required.

```sh
(
  set -e
  repo_root="$(pwd)"
  work="$(mktemp -d)"
  trial="$work/athletic_lab_dev01"
  flutter create --no-pub --empty --platforms=android,ios \
    --org dev.athleticlab.sandbox --project-name athletic_lab_dev01 "$trial"
  cp "$repo_root/sandbox/dev01/pubspec.yaml" "$trial/pubspec.yaml"
  cp "$repo_root/sandbox/dev01/analysis_options.yaml" "$trial/analysis_options.yaml"
  cp -R "$repo_root/sandbox/dev01/lib/." "$trial/lib/"
  mkdir -p "$trial/test"
  cp -R "$repo_root/sandbox/dev01/test/." "$trial/test/"
  cd "$trial"
  flutter pub get --offline
  flutter analyze --no-pub
  flutter test --no-pub
  printf 'Trial directory: %s\n' "$trial"
)
```

After tests pass, an existing configured simulator/emulator may be used with cached platform artifacts: `flutter run --no-pub -d DEVICE_ID` from the trial directory (replace DEVICE_ID). No physical iOS signing/release or real data; stop if downloads are needed. No device execution here. Do not commit generated platform/lock files to production.

## Structure
app: navigation/theme; core/design: tokens and reusable UI; features/*/presentation: five preview branches; shared/fixtures: immutable display facts, no Flutter imports. Actual application/domain/infrastructure contracts remain in approved architecture and are not invented now. No cross-feature imports. Full target 11 modules, 45 contexts, 21 journeys, 51 UC and approved scope unchanged. [Delivery and verification](../../docs/planning/DEV01_DELIVERY_AND_VERIFICATION.md).


## DEV02 component gallery
Open Profil → Buka component gallery. Select theme from shell before entering. Four categories: Kontrol, Latihan, Status, Metrik. Only synthetic values, no real records. Gallery state is disposed on back; reset is only a reversible local fixture action. Stop simulasi independent of busy. Timer is display-only (no countdown or clock), decisions are mock callbacks, no actual authorization, receipt, persistence, or protected operation. See [DEV02 coverage and QA](../../docs/planning/DEV02_COMPONENT_LIBRARY_DELIVERY.md). New tests authored, not executed in assistant environment. Prior DEV01 local verification applies to its original revision only.


## DEV03 navigation
Default opens synthetic boot; choose Simulasi instalasi awal (three sequential screens) or Buka contoh siap (reviewer fixture only). Five tabs preserve their context stacks; shared destinations return to origin. Reviewer scenario menu enters lock/recovery/maintenance, clears navigation and scroll bucket; lock pauses a synthetic active session. Recovery/maintenance return only through boot. Protected contexts display HOLD, no proof or operation. Start/stop/resume/finish are in-memory navigation fixtures, not actual exercise, data, or policy. Gallery remains available from profile when session idle. No lifecycle/native concealment or process restart persistence. All sandbox tests must run on this revision; no new external packages.


## DEV04 synthetic training core
Program and catalog expose exact candidate metadata, not prescriptions. Logger uses three independent sample slots (not full seed roster); integer grams/count input, partial completion/skip, explicit draft disposition, no durable save. Rest timer is an explicit 90-second demo, interrupted by navigation/pause/lifecycle, no cue or automatic restart. Summary in memory. To run every sandbox test on a freshly copied trial using existing cached SDK: `flutter analyze --no-pub` then `flutter test --no-pub` (remove any unrelated generated template test first; no tracked source removal). No SDK result for DEV04 yet. Use synthetic values only.


## DEV05 synthetic intelligence
Seven field-mode slots (not a complete reviewed roster). Finish explicit sessions, then Progres → Riwayat sesi / Rincian metrik & laporan; history exists only in memory. Corrections preserve original snapshot and effective revisions. Beranda → Tinjau rekomendasi provides descriptive HOLD assessment, capture review, acknowledge/decline/defer, stale invalidation; no approval of program changes. Readiness and volleyball scenarios are synthetic, not clearance. All data disappears on destructive reviewer reset/restart; no real data. Run all tests in a fresh temporary trial using existing offline SDK as in DEV04. No SDK results for DEV05.


## DEV06.0 regression boundary
Run the complete suite using an existing cached SDK in the temporary workspace above. If `flutter create` produces an unrelated template test, remove only that generated file before copying tests. SDK not available in assistant runtime; no acquisition or device diagnostics. ProtectedIntegrationBoundary is permanently HOLD in this sandbox; the generic protected panel contains no callbacks, inputs or proof UI. No runtime storage adapter is wired. Synthetic session capture rejects invalid sequence before sealing. Current test evidence pending, historical DEV01 results do not transfer.


## DEV06.1 storage port specimen
Pure Dart query/command interfaces under lib/features/workout/application/ports. Test-only MemoryFixtureWorkoutStore under test/support, not imported by app. Explicit simulated receipt never durable. Run full suite with existing offline SDK; dedicated test `flutter test --no-pub test/fixture_storage_ports_test.dart`. No actual storage, provider, native proof, app wiring or real data. Current SDK evidence pending.


## ISA-01 current regression boundary
Owner-approved synthetic scope only. Current source includes CP-B1–B7, F18b and ISA reconciliation. Use an existing authorized temporary workspace with exact source from the revision under test, no generated or stale test files, existing cached SDK and package configuration. Run `flutter analyze --no-pub` and `flutter test --no-pub`; stop if configuration/cache is missing. Do not run pub resolution, SDK initialization downloads, native builds, provider code or signing under ISA authority. Record source SHA, SDK version already known/available, analyzer and suite result/count, and redacted failures; do not commit private paths or generated files. Historical DEV01 six-pass evidence is not current evidence. See ISA-01 report.

2026-12-02: [ISA local SDK verification](../../docs/planning/ISA_SDK_VERIFICATION.md) completed on the current sandbox source after one constructor fix: analyzer clean, 133/133 tests passed. Native builds and production checks remain open.


2026-12-02: [ISA-03–05 delivery and residual disposition](../../docs/planning/ISA_03_05_DELIVERY.md). Baseline 133/133 remains historical; new SDK verification pending.

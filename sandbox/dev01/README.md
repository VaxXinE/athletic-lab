# DEV01 — Isolated Flutter source foundation
Synthetic only, no production entry. [Authorization](../../docs/planning/DEV01_OWNER_AUTHORIZATION.md). No athlete data, workout mutation, persistence, auth, crypto, backup, telemetry, network APIs, signing or release. Five previews and theme selector only; 45 IA contexts remain target scope. Flutter/Dart candidate floors 3.27/3.6, not tested or frozen. SDK-only direct runtime dependency; SDK flutter_test dev dependency. Native runners and lockfile intentionally absent. Six tests authored, NOT RUN. No production domain or fake security abstractions.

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
  flutter test --no-pub test/design_tokens_test.dart test/app_shell_test.dart
  printf 'Trial directory: %s\n' "$trial"
)
```

After tests pass, an existing configured simulator/emulator may be used with cached platform artifacts: `flutter run --no-pub -d DEVICE_ID` from the trial directory (replace DEVICE_ID). No physical iOS signing/release or real data; stop if downloads are needed. No device execution here. Do not commit generated platform/lock files to production.

## Structure
app: navigation/theme; core/design: tokens and reusable UI; features/*/presentation: five preview branches; shared/fixtures: immutable display facts, no Flutter imports. Actual application/domain/infrastructure contracts remain in approved architecture and are not invented now. No cross-feature imports. Full target 11 modules, 45 contexts, 21 journeys, 51 UC and approved scope unchanged. [Delivery and verification](../../docs/planning/DEV01_DELIVERY_AND_VERIFICATION.md).

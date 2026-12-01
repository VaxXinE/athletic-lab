# TF12 — source evidence and candidate acceptance matrix
2026-12-01. EA-READ targeted public documentation review and EA-CONTRACT design review only. Input ded3154bd6d4c35403c6ff24eb817b71c4f68588. No package install, execution, app/UI, CI, build, spend or technical freeze. Source URLs below inspected through public search results on this date; not an exhaustive source audit, version pin, native test or dependency admission.

| Source | Evidence / impact |
|---|---|
| https://developer.android.com/develop/background-work/services/alarms | Inexact vs exact alarm scheduling; prefer no exact-alarm request for optional workout reminders |
| https://developer.android.com/about/versions/14/changes/schedule-exact-alarms | Most newly installed apps targeting API33+ not pregranted SCHEDULE_EXACT_ALARM under Android14; no assumption of permission |
| https://developer.android.com/develop/ui/compose/notifications/notification-permission | Android13+ notification runtime permission; denied state must not block core |
| https://developer.apple.com/documentation/UserNotifications/asking-permission-to-use-notifications | Local notification authorization and settings check; no guaranteed delivery |
| https://api.flutter.dev/flutter/services/SystemChannels/platform-constant.html | Flutter platform channel exposes HapticFeedback and SystemSound; actual effects platform-dependent, no new package proposed |
| https://pub.dev/packages/flutter_local_notifications | Plugin scheduling options and native permission/receiver configuration; comparison only, no candidate version or dependency addition |
| https://pub.dev/documentation/flutter_local_notifications/latest/index.html | timezone/transitive and exact alarm concerns; no exhaustive graph review |
| https://developer.android.com/training/data-storage/shared/documents-files | User-selected SAF document destination including potentially cloud-backed provider; no broad access |
| https://developer.apple.com/documentation/UIKit/UIDocumentPickerViewController | Native export/copy candidate; no proof of protected staging/readback |
| https://pub.dev/packages/file_selector | Published platform table lacks mobile save-location support; EB12 remains |
| https://community.owasp.org/attacks/CSV_Injection | Spreadsheet formula injection from untrusted cells; quotation alone insufficient, consumer-specific policy and testing |
| https://docs.flutter.dev/ui/accessibility/accessibility-testing | Accessibility test guidance; validate labels, contrast, targets and platform assistive technology later |
| https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html | Default sqlite3 plaintext, explicit sqlite3mc/sqlcipher alternatives, published SHA256 checks; EB06/09 remain open; not actual artifact proof |

## Trace and acceptance obligations (paper design, not new test IDs)
| Slice | Existing planned refs | Boundary to verify before release |
|---|---|---|
| F18a/b | DF-035; AST-017; CAT-021/085 | Comparable PR only, correction/delete recompute, optional known manual mass, no 1RM or inference |
| F19 | DF-031; AST-017; CAT-026/097 | Same jump method/setup/context, no forced max test; correct ownership, unknown isolated |
| F20a/b | DF-014/087; ARQ-042/050/051/255 oracles | Guarded future edits; stale approval, mixed increase and dose bypass reject |
| F21a | AST-019/068; DBT-019/056 | Optional best-effort cue, permission/revocation and core timer/backup remain functional |
| F21b deferred | ARQ-140; UC49 | No new OS schedules from optional settings/restore, Must reminders remain |
| F22 deferred | DBT-032; SAT-026; AST-041/094 | No CSV export/import route if deferred; F14 verified encrypted backup unaffected; future hostile-cell and provider checks |
| F23a/b | DF-021/035; CAT-039/111 | Missing context distinct; compare only eligible metric; no log friction or fabricated precision |
| Cross-feature | ARQ-078/108/221/253; existing FE019 and R17 | Exact supported payload preservation or whole restore rejected before activation; no silent deletion, no old authority |
Independent QA must check exact case text and missing boundaries before freeze; references are planning links, not proof. No alteration to requirement IDs or 950 planned checks. No generated fixture or test executed.

## EG01 delta and stop condition
Feature review indicates proposed initial slices can reuse the candidate core Flutter/Dart/Drift/native adapter stack; no new dependency demanded at design level. SDK feedback is not device proof. Background scheduler and CSV add native/egress risk; their deferral reduces proposed surface, not demonstrated security risk reduction. F19/F20 still add typed contract/domain work even without new package. Do not add sensors, camera, health SDK, chart library, arbitrary program interpreter, CSV library or notification plugin without explicit scope/DA review. Existing EB05/06/07/08/09/10/11/12 remain; source docs do not establish exact tagged graph, advisory applicability, binary provenance, provider behavior or independent crypto oracle. Owner hardware/Mac/lab/budget/reviewer inputs still unknown. All 14 EB remain open. EA-READ continues only; neither EG01 nor EG02 exits passed. No executable permission.

Owner subsequently approved selected slices; see [scope decision](TF12_SCOPE_APPROVAL.md). Existing planned acceptance references and independent review requirements retained. No tests executed or waived.

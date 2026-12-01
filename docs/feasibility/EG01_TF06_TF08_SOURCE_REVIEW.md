# EG01 — TF06/08 supporting source review
2026-12-01; input f39a9f546bcb00f1dc8e38dc5ec560a6255ce5de. EA-READ limited public docs and existing repository text. No package resolver/install, code execution, binaries, device access, DDL, migration, CI/build or spend. All FE001–008 partial/blocked, all 14 EB open.
| Primary source inspected | Design implication / remaining evidence |
|---|---|
| https://www.sqlite.org/stricttables.html | STRICT supported since 3.37; compatible values can be coerced; validate hostile typed input first. Actual provider version/options remain unverified. |
| https://www.sqlite.org/lang_createtable.html | CHECK NULL does not violate constraint; require explicit nonnull and state/value implications; no runtime proof. |
| https://www.sqlite.org/foreignkeys.html | NULL child key can bypass parent existence; enforce required refs and same owner; child indexes considered, per-connection enforcement verified later. |
| https://www.sqlite.org/partialindex.html | partial unique suitable for at-most-one current; not exactly-one or stable lifetime budget proof. |
| https://www.sqlite.org/pragma.html | integrity_check alone does not find FK errors; later integrity+foreign_key_check+semantic checks required. |
| https://drift.simonbinder.eu/migrations/tests/ and https://drift.simonbinder.eu/migrations/ | migration verification tools documented; not evidence of native provider compatibility. No generator or migration invoked. |
| https://www.rfc-editor.org/rfc/rfc8259.html and https://www.rfc-editor.org/rfc/rfc7493.html | interoperable integer range, UTF-8, duplicate-name hazards; stricter app closed schema and lexical rules. |
| https://www.rfc-editor.org/rfc/rfc8785.html | canonicalization reference only; candidate UTF-8 ordering and integer-only policy is not claimed JCS. |
| https://api.dart.dev/dart-convert/JsonDecoder-class.html and https://api.dart.dev/dart-convert/JsonCodec/decode.html | generic decoder produces object structures/reviver; public API alone does not prove pre-map duplicate-key rejection, raw number token preservation or resource caps. Exact tagged implementation and parser alternatives require further source review before admission. Do not assume generic jsonDecode sufficient. |
| https://pub.dev/documentation/sqlite3/latest/topics/hook-topic.html | default sqlite3 plaintext, explicit cipher source and metadata SHA256 checks; no binary/attestation proof. Both providers held. |
| https://api.flutter.dev/flutter/services/SystemChannels/platform-constant.html | system haptic/audio methods documented, no device behavior guarantee; foreground opt-in only, no added scheduler package. |
Source docs may describe latest API rather than exact candidate tag; no new version selected, no claim exact source match. No new dependency demanded by selected scope at design level; strict bounded parser choice, exact candidate graph/license/hooks/advisories, binary linkage and independent crypto oracle still unresolved. EB05/06/07/08/09/10/11/12 retained. Device/Mac/lab/reviewer/budget information still unknown. No risk reduction claimed. EG01 and EG02 partial, no trial approval.

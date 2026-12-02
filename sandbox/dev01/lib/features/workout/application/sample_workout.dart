import '../domain/training_values.dart';

/// Seven explicitly synthetic slot specimens, not a complete prescribed session.
const sampleTargets = <TrainingTarget>[
  TrainingTarget('sample-1', 'goblet-squat', ExecutionMode.sharedExternal, '8–12 reps (candidate)'),
  TrainingTarget('sample-2', 'floor-press', ExecutionMode.bilateralExternal, '8–12 reps (candidate)'),
  TrainingTarget('sample-3', 'one-arm-row', ExecutionMode.unilateralExternal, '8–12/side (candidate)'),
  TrainingTarget('sample-4', 'bw-squat', ExecutionMode.bodyweight, 'Fixture · no target'),
  TrainingTarget('sample-5', 'front-plank', ExecutionMode.timed, 'Fixture · no target'),
  TrainingTarget('sample-6', 'farmer-carry', ExecutionMode.carryTime, 'Fixture · no target'),
  TrainingTarget('sample-7', 'suitcase-carry', ExecutionMode.carryDistance, 'Fixture · no target'),
];
/// Expanded reviewer fixture only; second-set identities are stable and distinct.
final expandedSampleTargets = List<TrainingTarget>.unmodifiable([
  for (final t in sampleTargets) ...[
    t,
    TrainingTarget('${t.id}-set-2', t.exerciseId, t.mode, t.label),
  ],
]);
String sampleSlotLabel(TrainingTarget target) =>
    '${sampleExerciseName(target.exerciseId)} · Set ${target.id.endsWith('-set-2') ? 2 : 1}';

String sampleExerciseName(String id) => switch (id) {
  'goblet-squat' => 'Goblet Squat',
  'floor-press' => 'DB Floor Press',
  'one-arm-row' => 'Supported One-Arm DB Row',
  'bw-squat' => 'Bodyweight Squat',
  'front-plank' => 'Forearm Plank',
  'farmer-carry' => 'Farmer Carry (time specimen)',
  'suitcase-carry' => 'Suitcase Carry (distance specimen)',
  _ => id,
};
String fieldLabel(Field field) => switch (field) {
  Field.totalGrams => 'Massa total (g)',
  Field.leftGrams => 'Massa kiri (g)',
  Field.rightGrams => 'Massa kanan (g)',
  Field.reps => 'Repetisi',
  Field.leftReps => 'Repetisi kiri',
  Field.rightReps => 'Repetisi kanan',
  Field.seconds => 'Durasi (detik)',
  Field.millimeters => 'Jarak (mm)',
};

enum RecordResult { recorded, invalid, empty, terminal, blocked }

class SampleWorkout {
  final _actuals = <String, SampleActual>{};
  final _drafts = <String, Map<Field, String>>{};
  final _rirDrafts = <String, String>{};
  String get rirDraft => _rirDrafts[target.id] ?? '';
  bool editRir(String value) {
    if (_sealed || target.mode != ExecutionMode.sharedExternal || actual?.rir != null ||
        actual?.outcome == SetOutcome.complete || actual?.outcome == SetOutcome.skipped || value.length > 16) return false;
    if (value.isEmpty) { _rirDrafts.remove(target.id); return true; }
    if (parseWhole(value) == null) return false;
    _rirDrafts[target.id] = value; return true;
  }
  int _selected = 0;
  bool _sealed = false;
  List<TrainingTarget> _targets = sampleTargets;
  List<TrainingTarget> get targets => _targets;
  TrainingTarget get target => _targets[_selected];
  bool hasDraftFor(String id) => (_drafts[id]?.values.any((v) => v.isNotEmpty) ?? false) || _rirDrafts.containsKey(id);
  Map<String, SampleActual> get actuals => Map.unmodifiable(_actuals);
  Map<Field, String> get draft => Map.unmodifiable(_drafts[target.id] ?? const <Field, String>{});
  SampleActual? get actual => _actuals[target.id];
  bool get sealed => _sealed;

  void reset({bool expanded = false, Set<String>? includedSlots}) {
    final base = expanded ? expandedSampleTargets : sampleTargets;
    if (includedSlots != null && (includedSlots.isEmpty ||
        includedSlots.any((id) => !base.any((t) => t.id == id)))) {
      throw ArgumentError('Invalid fixture roster');
    }
    _targets = includedSlots == null ? base :
        List.unmodifiable(base.where((t) => includedSlots.contains(t.id)));
    _actuals.clear(); _drafts.clear(); _rirDrafts.clear(); _selected = 0; _sealed = false;
  }
  bool select(String id) {
    final i = _targets.indexWhere((t) => t.id == id);
    if (_sealed || i < 0) return false;
    _selected = i;
    return true;
  }
  bool edit(Field field, String value) {
    if (_sealed || !fieldsByMode[target.mode]!.contains(field) ||
        actual?.outcome == SetOutcome.complete || actual?.outcome == SetOutcome.skipped ||
        actual?.fields[field] != null || value.length > 16) return false;
    (_drafts[target.id] ??= {})[field] = value;
    return true;
  }
  RecordResult record() {
    final existing = actual;
    if (_sealed || existing?.outcome == SetOutcome.complete ||
        existing?.outcome == SetOutcome.skipped) return RecordResult.terminal;
    final fields = <Field, int?>{...?existing?.fields};
    var added = false;
    for (final entry in draft.entries) {
      if (entry.value.isEmpty || fields[entry.key] != null) continue;
      final n = parseWhole(entry.value);
      if (n == null) return RecordResult.invalid;
      fields[entry.key] = n;
      added = true;
    }
    if (!added) return RecordResult.empty;
    _actuals[target.id] = SampleActual.record(SetDraft(target, fields), rir: existing?.rir ?? parseWhole(rirDraft));
    _rirDrafts.remove(target.id);
    _drafts.remove(target.id);
    return RecordResult.recorded;
  }
  bool skip() {
    if (_sealed || actual != null || hasDraftFor(target.id)) return false;
    _actuals[target.id] = SampleActual.skip(target);
    _drafts.remove(target.id);
    return true;
  }
  void discardDraft() {
    if (!_sealed) { _drafts.remove(target.id); _rirDrafts.remove(target.id); }
  }
  bool get hasDrafts => _rirDrafts.isNotEmpty || _drafts.values.any((d) => d.values.any((s) => s.isNotEmpty));
  void seal() { _sealed = true; _drafts.clear(); _rirDrafts.clear(); }
}

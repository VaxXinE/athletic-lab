import '../../workout/application/sample_workout.dart';
import '../../workout/domain/training_values.dart';
import '../../workout/domain/sample_session_notes.dart';

/// Immutable sealed session projection. Sequence is fixture chronology, not UTC.
class SampleSession {
  SampleSession(this.sequence, Map<String, SampleActual> actuals, {List<TrainingTarget> roster = sampleTargets, this.notes = emptySessionNotes})
      : actuals = Map.unmodifiable(actuals), roster = List.unmodifiable(roster);
  final List<TrainingTarget> roster;
  final SessionNotes notes;
  final int sequence;
  final Map<String, SampleActual> actuals;
  int count(SetOutcome outcome) => actuals.values.where((a) => a.outcome == outcome).length;
  int get pending => roster.length - actuals.length;
}

class SampleHistory {
  final _sessions = <SampleSession>[];
  final _corrections = <int, List<SampleSession>>{};
  int _revision = 0;
  int get revision => _revision;
  List<SampleSession> get originals => List.unmodifiable(_sessions);
  List<SampleSession> get sessions => List.unmodifiable(
    _sessions.map((s) => _corrections[s.sequence]?.last ?? s));
  int revisionFor(int sequence) => _corrections[sequence]?.length ?? 0;
  SampleSession? find(int sequence) {
    for (final s in sessions) {
      if (s.sequence == sequence) return s;
    }
    return null;
  }
  List<SampleSession> revisionsFor(int sequence) => List.unmodifiable([
    for (final s in _sessions) if (s.sequence == sequence) s,
    ...?_corrections[sequence],
  ]);

  /// Review-only correction to an already known fact. Original session/order
  /// and target remain unchanged; no adding missing facts or changing mode.
  bool correct(int sequence, int expectedRevision, String slotId, Field field, int value) {
    final current = find(sequence);
    final old = current?.actuals[slotId];
    if (current == null || old == null || revisionFor(sequence) != expectedRevision ||
        old.outcome == SetOutcome.skipped || old.fields[field] == null ||
        value < 0 || value > 9007199254740991 || old.fields[field] == value) return false;
    final actual = SampleActual.record(SetDraft(old.target, {...old.fields, field: value}), rir: old.rir);
    final next = SampleSession(sequence, {...current.actuals, slotId: actual}, roster: current.roster, notes: current.notes);
    (_corrections[sequence] ??= []).add(next);
    _revision++;
    return true;
  }
  bool canCaptureSequence(int sequence) => sequence > 0 &&
      (_sessions.isEmpty || sequence > _sessions.last.sequence);
  bool capture(int sequence, SampleWorkout workout, {SessionNotes notes = emptySessionNotes}) {
    if (!workout.sealed || !canCaptureSequence(sequence)) return false;
    _sessions.add(SampleSession(sequence, workout.actuals, roster: workout.targets, notes: notes));
    _revision++;
    return true;
  }
  void clear() { _sessions.clear(); _corrections.clear(); _revision++; }
}

enum ObservationCoverage { complete, partial, skipped, missing, notInRoster }
String coverageLabel(ObservationCoverage coverage) => coverage == ObservationCoverage.notInRoster ? 'Tidak termasuk roster' : coverage.name;

class SlotEvidence {
  const SlotEvidence(this.sequence, this.actual, {this.inRoster = true});
  final bool inRoster;
  final int sequence;
  final SampleActual? actual;
  ObservationCoverage get coverage => !inRoster ? ObservationCoverage.notInRoster : switch (actual?.outcome) {
    SetOutcome.complete => ObservationCoverage.complete,
    SetOutcome.partial => ObservationCoverage.partial,
    SetOutcome.skipped => ObservationCoverage.skipped,
    null => ObservationCoverage.missing,
  };
}

/// Retain every session in original fixture order, including adverse gaps.
/// Matching a fixture slot is NOT proof of reviewed comparison context.
List<SlotEvidence> slotEvidence(List<SampleSession> sessions, String slotId) =>
    List.unmodifiable(sessions.map((s) => SlotEvidence(s.sequence, s.actuals[slotId], inRoster: s.roster.any((t) => t.id == slotId))));

/// Only identical structural slot/mode and same known external masses.
/// Descriptive candidate pairs, never production-comparable evidence.
bool sameFixtureLoad(SampleActual a, SampleActual b) {
  if (a.outcome != SetOutcome.complete || b.outcome != SetOutcome.complete ||
      a.target.id != b.target.id || a.target.exerciseId != b.target.exerciseId ||
      a.target.mode != b.target.mode) return false;
  final massFields = switch (a.target.mode) {
    ExecutionMode.sharedExternal => [Field.totalGrams],
    ExecutionMode.bilateralExternal || ExecutionMode.unilateralExternal => [Field.leftGrams, Field.rightGrams],
    _ => <Field>[],
  };
  return massFields.isNotEmpty && massFields.every((f) => a.fields[f] != null && a.fields[f] == b.fields[f]);
}

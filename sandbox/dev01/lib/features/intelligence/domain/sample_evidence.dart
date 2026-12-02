import '../../workout/application/sample_workout.dart';
import '../../workout/domain/training_values.dart';

/// Immutable sealed session projection. Sequence is fixture chronology, not UTC.
class SampleSession {
  SampleSession(this.sequence, Map<String, SampleActual> actuals)
      : actuals = Map.unmodifiable(actuals);
  final int sequence;
  final Map<String, SampleActual> actuals;
  int count(SetOutcome outcome) => actuals.values.where((a) => a.outcome == outcome).length;
  int get pending => sampleTargets.length - actuals.length;
}

class SampleHistory {
  final _sessions = <SampleSession>[];
  int _revision = 0;
  int get revision => _revision;
  List<SampleSession> get sessions => List.unmodifiable(_sessions);
  bool capture(int sequence, SampleWorkout workout) {
    if (!workout.sealed || sequence <= 0 ||
        (_sessions.isNotEmpty && sequence <= _sessions.last.sequence)) return false;
    _sessions.add(SampleSession(sequence, workout.actuals));
    _revision++;
    return true;
  }
  void clear() { _sessions.clear(); _revision++; }
}

enum ObservationCoverage { complete, partial, skipped, missing }

class SlotEvidence {
  const SlotEvidence(this.sequence, this.actual);
  final int sequence;
  final SampleActual? actual;
  ObservationCoverage get coverage => switch (actual?.outcome) {
    SetOutcome.complete => ObservationCoverage.complete,
    SetOutcome.partial => ObservationCoverage.partial,
    SetOutcome.skipped => ObservationCoverage.skipped,
    null => ObservationCoverage.missing,
  };
}

/// Retain every session in original fixture order, including adverse gaps.
/// Matching a fixture slot is NOT proof of reviewed comparison context.
List<SlotEvidence> slotEvidence(List<SampleSession> sessions, String slotId) =>
    List.unmodifiable(sessions.map((s) => SlotEvidence(s.sequence, s.actuals[slotId])));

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

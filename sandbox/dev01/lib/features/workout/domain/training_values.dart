/// Sandbox-only typed structural facts, not a frozen domain registry.
enum ExecutionMode { sharedExternal, bilateralExternal, unilateralExternal, bodyweight, timed, carryTime, carryDistance }
enum SetOutcome { partial, complete, skipped }
enum Field { totalGrams, leftGrams, rightGrams, reps, leftReps, rightReps, seconds, millimeters }
const fieldsByMode = <ExecutionMode, List<Field>>{
  ExecutionMode.sharedExternal: [Field.totalGrams, Field.reps],
  ExecutionMode.bilateralExternal: [Field.leftGrams, Field.rightGrams, Field.reps],
  ExecutionMode.unilateralExternal: [Field.leftGrams, Field.leftReps, Field.rightGrams, Field.rightReps],
  ExecutionMode.bodyweight: [Field.reps],
  ExecutionMode.timed: [Field.seconds],
  ExecutionMode.carryTime: [Field.totalGrams, Field.seconds],
  ExecutionMode.carryDistance: [Field.totalGrams, Field.millimeters],
};

/// Null is unknown, never zero. A representation ceiling, NOT a training limit.
int? parseWhole(String text) {
  if (!RegExp(r'^[0-9]{1,16}$').hasMatch(text)) return null;
  final n = int.tryParse(text);
  return n != null && n >= 0 && n <= 9007199254740991 ? n : null;
}

class TrainingTarget {
  const TrainingTarget(this.id, this.exerciseId, this.mode, this.label);
  final String id;
  final String exerciseId;
  final ExecutionMode mode;
  final String label;
}

class SetDraft {
  SetDraft(this.target, Map<Field, int?> fields)
    : fields = Map.unmodifiable(fields) {
    if (fields.keys.any((key) => !fieldsByMode[target.mode]!.contains(key)) ||
        fields.values.any((v) => v != null && (v < 0 || v > 9007199254740991))) {
      throw ArgumentError('Invalid sandbox field representation');
    }
  }
  final TrainingTarget target;
  final Map<Field, int?> fields;
  bool get hasObservation => fields.values.any((v) => v != null);
  bool get complete => fieldsByMode[target.mode]!.every((key) => fields[key] != null);
}

/// In-memory result only. Not a durable receipt or evidence eligibility.
class SampleActual {
  SampleActual.record(SetDraft draft, {this.rir})
    : target = draft.target, fields = draft.fields,
      outcome = draft.complete ? SetOutcome.complete : SetOutcome.partial {
    if (!draft.hasObservation) throw ArgumentError('No observation');
    if (rir != null && (target.mode != ExecutionMode.sharedExternal || rir! < 0 || rir! > 9007199254740991)) {
      throw ArgumentError('Invalid fixture RIR representation');
    }
  }
  SampleActual.skip(this.target) : fields = const {}, outcome = SetOutcome.skipped, rir = null;
  final int? rir;
  final TrainingTarget target;
  final Map<Field, int?> fields;
  final SetOutcome outcome;
}

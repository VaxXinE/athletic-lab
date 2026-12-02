import '../../workout/domain/training_values.dart';

/// Exact arithmetic specimen of MET03–05, not a reviewed volume metric.
/// No summing unlike exercises/modes; no PR or progression eligibility.
BigInt? externalGramReps(SampleActual? actual) {
  if (actual == null || actual.outcome != SetOutcome.complete) return null;
  BigInt n(Field field) => BigInt.from(actual.fields[field]!);
  return switch (actual.target.mode) {
    ExecutionMode.sharedExternal => n(Field.totalGrams) * n(Field.reps),
    ExecutionMode.bilateralExternal => (n(Field.leftGrams) + n(Field.rightGrams)) * n(Field.reps),
    ExecutionMode.unilateralExternal => n(Field.leftGrams) * n(Field.leftReps) + n(Field.rightGrams) * n(Field.rightReps),
    _ => null,
  };
}

import '../../workout/domain/training_values.dart';
import 'sample_evidence.dart';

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

/// Adjacent same-slot fixture comparison only; no production comparability.
typedef FixtureFieldDelta = ({Field field, int before, int after, BigInt delta});
List<FixtureFieldDelta> adjacentRepDeltas(List<SlotEvidence> rows) {
  if(rows.length<2)return const [];
  final a=rows[rows.length-2], b=rows.last;
  final old=a.actual, next=b.actual;
  if(!a.inRoster || !b.inRoster || old==null || next==null ||
      !sameFixtureLoad(old,next))return const [];
  return List.unmodifiable([
    for(final field in [Field.reps,Field.leftReps,Field.rightReps])
      if(old.fields[field]!=null && next.fields[field]!=null)
        (field:field,before:old.fields[field]!,after:next.fields[field]!,
          delta:BigInt.from(next.fields[field]!)-BigInt.from(old.fields[field]!)),
  ]);
}

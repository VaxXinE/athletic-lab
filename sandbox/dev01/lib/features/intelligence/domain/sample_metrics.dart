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

/// Read-only reporting scope, never used to select progression evidence.
enum FixtureHistoryFilter { all, unresolved, corrected }
List<SampleSession> filterHistory(SampleHistory history, FixtureHistoryFilter filter) =>
    List.unmodifiable(history.sessions.where((session) => switch(filter) {
      FixtureHistoryFilter.all => true,
      FixtureHistoryFilter.unresolved => session.pending > 0 ||
        session.count(SetOutcome.partial) > 0 || session.count(SetOutcome.skipped) > 0,
      FixtureHistoryFilter.corrected => history.revisionFor(session.sequence) > 0,
    }));

/// Contiguous suffix by original fixture order, not a calendar period.
List<SlotEvidence> latestFixtureRows(List<SlotEvidence> rows, int? limit) {
  if(limit!=null && limit<=0) throw ArgumentError('Positive display limit required');
  return List.unmodifiable(limit==null || rows.length<=limit ? rows : rows.skip(rows.length-limit));
}
class FixtureSlotReport {
  FixtureSlotReport(List<SlotEvidence> rows)
    : total=rows.length,
      coverage=Map.unmodifiable({for(final c in ObservationCoverage.values)c:rows.where((r)=>r.coverage==c).length}),
      rirValues=List.unmodifiable(rows.where((r)=>r.inRoster && r.actual?.target.mode==ExecutionMode.sharedExternal &&
        r.actual?.outcome==SetOutcome.complete && r.actual?.rir!=null).map((r)=>r.actual!.rir!).toList()..sort()),
      rirApplicable=rows.where((r)=>r.inRoster && r.actual?.target.mode==ExecutionMode.sharedExternal &&
        r.actual?.outcome==SetOutcome.complete).length;
  final int total, rirApplicable;
  final Map<ObservationCoverage,int> coverage;
  final List<int> rirValues;
  /// Exact twice-median (denominator 2); no floating-point rounding.
  BigInt? get rirMedianTwice {
    final n=rirValues.length;
    if(n==0)return null;
    return BigInt.from(rirValues[(n-1)~/2])+BigInt.from(rirValues[n~/2]);
  }
}

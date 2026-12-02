import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';

SampleWorkout recorded(String mass, String reps) => SampleWorkout()
  ..edit(Field.totalGrams, mass)..edit(Field.reps, reps)..record()..seal();
void main() {
  test('unsealed and duplicate snapshots rejected; reset does not mutate history', () {
    final h = SampleHistory(); final w = recorded('5000', '12');
    expect(h.capture(1, SampleWorkout()), isFalse);
    expect(h.capture(1, w), isTrue);
    expect(h.capture(1, w), isFalse);
    w.reset();
    expect(h.sessions.single.actuals['sample-1']!.fields[Field.reps], 12);
    expect(h.sessions.single.pending, 6);
  });
  test('missing and skipped sessions stay in chronology', () {
    final h = SampleHistory();
    h.capture(1, recorded('5000', '12'));
    h.capture(2, SampleWorkout()..seal());
    h.capture(3, SampleWorkout()..skip()..seal());
    final rows = slotEvidence(h.sessions, 'sample-1');
    expect(rows.map((r) => r.coverage), [ObservationCoverage.complete, ObservationCoverage.missing, ObservationCoverage.skipped]);
    expect(rows.map((r) => r.sequence), [1, 2, 3]);
  });
  test('same known external masses only; partial and changed mass excluded', () {
    final a = recorded('5000', '12').actual!;
    expect(sameFixtureLoad(a, recorded('5000', '13').actual!), isTrue);
    expect(sameFixtureLoad(a, recorded('6000', '12').actual!), isFalse);
    expect(sameFixtureLoad(a, recorded('5000', '').actual!), isFalse);
  });
}

import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('one fixture per typed mode, unique slot ids', () {
    expect(sampleTargets.map((t) => t.mode).toSet(), ExecutionMode.values.toSet());
    expect(sampleTargets.map((t) => t.id).toSet().length, 7);
  });
  test('all modes record only declared fields', () {
    final w = SampleWorkout();
    for (final target in sampleTargets) {
      expect(w.select(target.id), isTrue);
      for (final field in fieldsByMode[target.mode]!) {
        expect(w.edit(field, '0'), isTrue);
      }
      expect(w.record(), RecordResult.recorded);
      expect(w.actual!.fields.keys.toSet(), fieldsByMode[target.mode]!.toSet());
      expect(w.actual!.outcome, SetOutcome.complete);
    }
    expect(w.actuals.length, 7);
  });
  test('carry channels are mutually exclusive and bodyweight has no invented mass', () {
    final w = SampleWorkout()..select('sample-6');
    expect(w.edit(Field.millimeters, '10'), isFalse);
    w.select('sample-7');
    expect(w.edit(Field.seconds, '10'), isFalse);
    w.select('sample-4');
    expect(w.edit(Field.totalGrams, '10'), isFalse);
  });
}

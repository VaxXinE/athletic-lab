import 'package:athletic_lab_dev01/features/intelligence/domain/sample_assistant.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';
SampleWorkout complete() => SampleWorkout()..edit(Field.totalGrams, '5000')..edit(Field.reps, '12')..record()..seal();
void main() {
  test('even repeated complete fixture facts cannot escalate', () {
    final h = SampleHistory()..capture(1, complete())..capture(2, complete());
    final a = assessSample(h, 'sample-1');
    expect(a.latestPairSameFixtureLoad, isTrue);
    expect(a.canEscalate, isFalse);
    expect(a.reasons, isNotEmpty);
  });
  test('latest missing observation is not cherry-picked away', () {
    final h = SampleHistory()..capture(1, complete())..capture(2, complete())..capture(3, SampleWorkout()..seal());
    final a = assessSample(h, 'sample-1');
    expect(a.complete, 2);
    expect(a.latestPairSameFixtureLoad, isFalse);
    expect(a.canEscalate, isFalse);
  });
}

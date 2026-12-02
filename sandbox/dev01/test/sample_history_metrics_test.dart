import 'package:athletic_lab_dev01/features/intelligence/domain/sample_evidence.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_metrics.dart';
import 'package:athletic_lab_dev01/features/workout/application/sample_workout.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('correction retains original and sequence, rejects stale and no-op', () {
    final w = SampleWorkout()..edit(Field.totalGrams, '5000')..edit(Field.reps, '12')..record()..seal();
    final h = SampleHistory()..capture(1, w);
    expect(h.correct(1, 0, 'sample-1', Field.reps, 13), isTrue);
    expect(h.correct(1, 0, 'sample-1', Field.reps, 14), isFalse);
    expect(h.correct(1, 1, 'sample-1', Field.reps, 13), isFalse);
    expect(h.originals.single.actuals['sample-1']!.fields[Field.reps], 12);
    expect(h.sessions.single.actuals['sample-1']!.fields[Field.reps], 13);
    expect(h.sessions.single.sequence, 1);
    expect(h.revisionsFor(1).length, 2);
    expect(h.sessions.single.actuals['sample-1']!.target, sampleTargets.first);
  });
  test('missing and skipped facts cannot be fabricated via correction', () {
    final w = SampleWorkout()..edit(Field.totalGrams, '5000')..record()..select('sample-2')..skip()..seal();
    final h = SampleHistory()..capture(1, w);
    expect(h.correct(1, 0, 'sample-1', Field.reps, 12), isFalse);
    expect(h.correct(1, 0, 'sample-2', Field.reps, 12), isFalse);
    expect(externalGramReps(h.sessions.single.actuals['sample-1']), isNull);
  });
  test('bilateral and unilateral exact arithmetic stays distinct', () {
    final w = SampleWorkout()..select('sample-2')
      ..edit(Field.leftGrams, '5000')..edit(Field.rightGrams, '6000')..edit(Field.reps, '10')..record();
    expect(externalGramReps(w.actual), BigInt.from(110000));
    w.select('sample-3'); w.edit(Field.leftGrams, '5000'); w.edit(Field.leftReps, '12');
    w.edit(Field.rightGrams, '6000'); w.edit(Field.rightReps, '10'); w.record();
    expect(externalGramReps(w.actual), BigInt.from(120000));
    w.select('sample-4'); w.edit(Field.reps, '12'); w.record();
    expect(externalGramReps(w.actual), isNull);
  });
  test('large exact representation does not overflow int multiplication', () {
    final w = SampleWorkout()..edit(Field.totalGrams, '9007199254740991')..edit(Field.reps, '9007199254740991')..record();
    final n = BigInt.parse('9007199254740991');
    expect(externalGramReps(w.actual), n * n);
  });
}

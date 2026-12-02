import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const target = TrainingTarget('sample', 'one-arm-row', ExecutionMode.unilateralExternal, '8–12/side');
  test('unknown stays unknown; zero is an explicit fact', () {
    expect(parseWhole(''), isNull);
    expect(parseWhole('0'), 0);
    expect(parseWhole('-1'), isNull);
    expect(parseWhole('1.5'), isNull);
    expect(parseWhole('9007199254740992'), isNull);
  });
  test('missing side yields partial not complete', () {
    final actual = SampleActual.record(SetDraft(target, {Field.leftGrams: 5000, Field.leftReps: 12}));
    expect(actual.outcome, SetOutcome.partial);
    expect(actual.fields[Field.rightReps], isNull);
  });
  test('both sides complete and snapshot immutable', () {
    final input = {Field.leftGrams: 5000, Field.leftReps: 12, Field.rightGrams: 5000, Field.rightReps: 10};
    final actual = SampleActual.record(SetDraft(target, input));
    input[Field.leftReps] = 0;
    expect(actual.outcome, SetOutcome.complete);
    expect(actual.fields[Field.leftReps], 12);
  });
  test('skip does not fabricate zeros; empty record rejected', () {
    expect(SampleActual.skip(target).fields, isEmpty);
    expect(() => SampleActual.record(SetDraft(target, {})), throwsArgumentError);
  });
  test('mode rejects foreign field', () {
    expect(() => SetDraft(target, {Field.seconds: 30}), throwsArgumentError);
  });
}

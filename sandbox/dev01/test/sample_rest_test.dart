import 'package:athletic_lab_dev01/features/workout/domain/sample_rest.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('explicit start and monotonic countdown rounding', () {
    final r = SampleRest();
    expect(r.remainingAt(0), isNull);
    expect(r.start(1000), isTrue);
    expect(r.start(2000), isFalse);
    expect(r.remainingAt(1000), 90);
    expect(r.remainingAt(1999), 90);
    expect(r.remainingAt(2000), 89);
    expect(r.remainingAt(91000), 0);
    expect(r.remainingAt(999), isNull);
  });
  test('interrupt never guesses elapsed duration', () {
    final r = SampleRest()..start(0)..interrupt();
    expect(r.state, SampleRestState.uncertain);
    expect(r.remainingAt(90000), isNull);
    expect(r.skip(90000), isFalse);
    expect(r.start(100000), isTrue);
    expect(r.remainingAt(100000), 90);
  });
  test('tab switch interrupts and returning cannot resume clock', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume()..open('rest');
    expect(n.startRest(0), isTrue);
    n.select(AppSection.home);
    expect(n.rest.state, SampleRestState.uncertain);
    expect(n.startRest(1000), isFalse);
    n.select(AppSection.workout);
    expect(n.current, 'rest');
    expect(n.rest.remainingAt(90000), isNull);
  });
  test('pause and lock interrupt, reset clears', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume()..open('rest');
    n.startRest(0); n.pause();
    expect(n.rest.state, SampleRestState.uncertain);
    n.startOrResume(); n.open('rest'); n.startRest(100);
    n.enterRoot(PreviewRoot.locked);
    expect(n.rest.state, SampleRestState.uncertain);
    n.enterRoot(PreviewRoot.boot);
    expect(n.rest.state, SampleRestState.idle);
  });
}

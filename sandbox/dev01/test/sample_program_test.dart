import 'package:athletic_lab_dev01/features/program/domain/sample_program.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('seed preserves 22 rows and day counts', () {
    expect(seedRows.length, 22);
    expect(rowsFor(SampleDay.mon).length, 7);
    expect(rowsFor(SampleDay.wed).length, 8);
    expect(rowsFor(SampleDay.fri).length, 7);
    expect(rowsFor(SampleDay.fri).every((r) => r.priority.startsWith('optional')), isTrue);
  });
  test('day selection is view only and retained across tabs', () {
    final nav = PreviewNavigation()..openReadyFixture();
    expect(nav.selectDay(SampleDay.wed), isFalse);
    nav.select(AppSection.program);
    expect(nav.selectDay(SampleDay.wed), isTrue);
    nav.open('plan-detail');
    nav.select(AppSection.home);
    nav.select(AppSection.program);
    expect(nav.day, SampleDay.wed);
    expect(nav.current, 'plan-detail');
    expect(nav.session, PreviewSession.idle);
  });
}

import 'package:athletic_lab_dev01/features/program/domain/sample_program.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('all candidate ceilings reproduce the seed without changing it', () {
    final expected = {SampleDay.mon: [7,11,17], SampleDay.wed: [8,11,16], SampleDay.fri: [7,7,10]};
    for (final day in SampleDay.values) {
      expect(SeedCeiling.values.map((c) => candidateSlotCount(day,c)), expected[day]);
    }
    expect(SeedCeiling.values.map((c) => SampleDay.values.fold<int>(0,(n,d)=>n+candidateSlotCount(d,c))), [22,29,43]);
  });
  test('candidate ids stable across ceilings, optional Friday remains optional', () {
    for (final day in SampleDay.values) {
      expect(candidateRoster(day,SeedCeiling.a).map((r)=>r.id),candidateRoster(day,SeedCeiling.c).map((r)=>r.id));
    }
    final rows = SampleDay.values.expand((d)=>candidateRoster(d,SeedCeiling.a)).toList();
    expect(rows.map((r)=>r.id).toSet().length,22);
    expect(candidateRoster(SampleDay.fri,SeedCeiling.c).every((r)=>r.source.priority.startsWith('optional')),isTrue);
    expect(()=>candidateRoster(SampleDay.mon,SeedCeiling.a).clear(),throwsUnsupportedError);
  });
  test('ceiling view persists across tabs without starting or editing a session', () {
    final n=PreviewNavigation()..openReadyFixture();
    expect(n.selectCeiling(SeedCeiling.c),isFalse);
    n.select(AppSection.program); n.open('plan-detail');
    expect(n.selectCeiling(SeedCeiling.c),isTrue);
    n.select(AppSection.home); n.select(AppSection.program);
    expect(n.ceiling,SeedCeiling.c);
    expect(n.session,PreviewSession.idle);
    expect(n.workout.actuals,isEmpty);
    n.enterRoot(PreviewRoot.boot);
    expect(n.ceiling,SeedCeiling.a);
  });
}

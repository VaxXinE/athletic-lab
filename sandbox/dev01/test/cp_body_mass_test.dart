import 'package:athletic_lab_dev01/features/measurements/domain/sample_body_mass.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main(){
  test('optional mass fixture rejects empty zero invalid and duplicate capture',(){
    final m=SampleBodyMass();
    expect(m.capture(),isFalse);m.prepare();expect(m.capture(),isFalse);
    m.edit('0');expect(m.capture(),isFalse);
    m.edit('60.5');expect(m.capture(),isFalse);
    m.edit('60000');expect(m.capture(),isTrue);expect(m.capture(),isFalse);
    m.prepare();m.edit('61000');m.capture();
    expect(m.entries.map((e)=>e.grams),[60000,61000]);
    expect(()=>m.entries.clear(),throwsUnsupportedError);
    m.prepare();m.cancel();expect(m.entries.length,2);
  });
  test('measurement context guard and no mutation of training evidence or review stamp',(){
    final n=PreviewNavigation()..openReadyFixture();
    expect(n.prepareBodyMass(),isFalse);
    n.select(AppSection.progress);n.open('measurements');
    final stamp=n.reviewStamp;
    expect(n.prepareBodyMass(),isTrue);n.editBodyMass('60000');expect(n.captureBodyMass(),isTrue);
    expect(n.reviewStamp,stamp);expect(n.history.sessions,isEmpty);
    expect(n.workout.actuals,isEmpty);
    n.enterRoot(PreviewRoot.locked);expect(n.bodyMass.entries.length,1);
    expect(n.captureBodyMass(),isFalse);
    n.enterRoot(PreviewRoot.boot);expect(n.bodyMass.entries,isEmpty);
  });
}

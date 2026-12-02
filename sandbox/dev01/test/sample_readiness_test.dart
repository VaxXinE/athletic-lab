import 'package:athletic_lab_dev01/features/readiness/domain/sample_readiness.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('unknown distinct from none reported, never clearance', () {
    final r = SampleReadiness();
    expect(r.reportFor(SampleRegion.knee), FatigueReport.unknown);
    r.setReport(SampleRegion.knee, FatigueReport.noneReported);
    expect(r.reportFor(SampleRegion.knee), FatigueReport.noneReported);
    expect(r.clearance, isFalse);
    expect(r.revision, 1);
    r.setReport(SampleRegion.knee, FatigueReport.noneReported);
    expect(r.revision, 1);
  });
  test('explicit hold pauses, report cannot clear hold, clear root resets', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    expect(n.setFatigue(SampleRegion.shoulder, FatigueReport.reported), isFalse);
    n.select(AppSection.home); n.open('readiness');
    expect(n.setHold(true), isTrue);
    expect(n.session, PreviewSession.paused);
    n.setFatigue(SampleRegion.shoulder, FatigueReport.noneReported);
    expect(n.hold, isTrue);
    n.enterRoot(PreviewRoot.boot);
    expect(n.readiness.reportFor(SampleRegion.shoulder), FatigueReport.unknown);
    expect(n.readiness.clearance, isFalse);
  });
}

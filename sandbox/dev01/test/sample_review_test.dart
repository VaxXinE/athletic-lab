import 'package:athletic_lab_dev01/features/intelligence/domain/sample_review.dart';
import 'package:athletic_lab_dev01/features/readiness/domain/sample_readiness.dart';
import 'package:athletic_lab_dev01/features/sport/domain/sample_sport.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/features/workout/domain/training_values.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('acknowledge is not accept or apply, second response rejected', () {
    final n = PreviewNavigation()..openReadyFixture();
    expect(n.captureReview('sample-1'), isFalse);
    n.open('decision-review');
    expect(n.captureReview('not-a-slot'), isFalse);
    expect(n.captureReview('sample-1'), isTrue);
    expect(n.respondReview(ReviewChoice.acknowledged), isTrue);
    expect(n.review!.canAcceptChange, isFalse);
    expect(n.review!.applied, isFalse);
    expect(n.respondReview(ReviewChoice.deferred), isFalse);
  });
  test('readiness and sport revision changes make review stale', () {
    final n = PreviewNavigation()..openReadyFixture()..open('decision-review')..captureReview('sample-1');
    n.back(); n.open('readiness');
    n.setFatigue(SampleRegion.knee, FatigueReport.reported);
    n.back(); n.open('decision-review');
    expect(n.review!.isStale(n.reviewStamp), isTrue);
    expect(n.respondReview(ReviewChoice.acknowledged), isFalse);
    n.captureReview('sample-1');
    n.back(); n.open('sport-schedule'); n.open('sport-log');
    n.selectSport(SportScenario.observed);
    n.back(); n.back(); n.open('decision-review');
    expect(n.review!.isStale(n.reviewStamp), isTrue);
  });
  test('correction invalidates captured review without changing original sequence', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume()..open('set-entry');
    n.editSet(Field.totalGrams, '5000'); n.editSet(Field.reps, '12'); n.recordSet();
    n.back(); n.open('session-actions'); n.finishFixture();
    n.open('decision-review'); n.captureReview('sample-1');
    n.select(AppSection.progress); n.open('history'); n.openHistoryDetail(1); n.open('correct-actual');
    expect(n.correctHistory(1, 0, 'sample-1', Field.reps, 13), isTrue);
    n.select(AppSection.workout);
    expect(n.review!.isStale(n.reviewStamp), isTrue);
    expect(n.respondReview(ReviewChoice.deferred), isFalse);
    expect(n.history.originals.single.actuals['sample-1']!.fields[Field.reps], 12);
  });
  test('pause-resume cannot revive stale review when session state returns active', () {
    final n = PreviewNavigation()..openReadyFixture()..select(AppSection.workout)..startOrResume();
    n.select(AppSection.home); n.open('decision-review'); n.captureReview('sample-1');
    final stamp = n.reviewStamp;
    n.pause(); n.select(AppSection.workout); n.startOrResume();
    n.select(AppSection.home);
    expect(n.session, PreviewSession.active);
    expect(n.reviewStamp.session, stamp.session);
    expect(n.review!.isStale(n.reviewStamp), isTrue);
    expect(n.respondReview(ReviewChoice.acknowledged), isFalse);
  });
  test('lock discards review context and no response outside ready', () {
    final n = PreviewNavigation()..openReadyFixture()..open('decision-review')..captureReview('sample-1');
    n.enterRoot(PreviewRoot.locked);
    expect(n.review, isNull);
    expect(n.respondReview(ReviewChoice.declined), isFalse);
    n.openReadyFixture(); n.open('decision-review');
    expect(n.review, isNull);
  });
}

import 'package:athletic_lab_dev01/features/catalog/domain/sample_equipment.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:athletic_lab_dev01/features/intelligence/domain/sample_review.dart';
void main(){
  test('known zero pairs distinct from unknown; collars and paired plates counted',(){
    final g=SampleEquipment();
    g.setMass(FixtureGearFact.handle,1000);g.setMass(FixtureGearFact.collar,100);
    expect(g.assembledGrams,isNull);
    g.setPairs(0);expect(g.assembledGrams,1200);
    g.setPairs(2);expect(g.assembledGrams,isNull);
    g.setMass(FixtureGearFact.plate,500);expect(g.assembledGrams,3200);
    g.setBasis(FixtureRatingBasis.totalMass);expect(g.canPrescribe,isFalse);
  });
  test('unsupported values rejected and revisions change only for new facts',(){
    final g=SampleEquipment();final r=g.revision;
    expect(g.setMass(FixtureGearFact.handle,999),isFalse);expect(g.revision,r);
    expect(g.setPairs(-1),isFalse);expect(g.revision,r);
    g.setPairs(0);expect(g.revision,r+1);g.setPairs(0);expect(g.revision,r+1);
    g.clear();expect(g.pairs,isNull);
  });
  test('gear fact change invalidates earlier HOLD review',(){
    final n=PreviewNavigation()..openReadyFixture()..open('decision-review');
    expect(n.captureReview('sample-1'),isTrue);
    n.select(AppSection.profile);n.open('equipment');
    expect(n.setGearPairs(1),isTrue);
    n.select(AppSection.home);
    expect(n.review!.isStale(n.reviewStamp),isTrue);
    expect(n.respondReview(ReviewChoice.acknowledged),isFalse);
  });
  test('coordinator only permits editing idle equipment context; lock/reset behavior',(){
    final n=PreviewNavigation()..openReadyFixture();
    expect(n.setGearPairs(1),isFalse);
    n.select(AppSection.profile);n.open('equipment');
    expect(n.setGearPairs(1),isTrue);
    n.select(AppSection.workout);n.startOrResume();
    n.select(AppSection.profile);expect(n.setGearPairs(2),isFalse);
    n.pause();expect(n.setGearPairs(2),isFalse);
    n.enterRoot(PreviewRoot.locked);expect(n.gear.pairs,1);
    n.enterRoot(PreviewRoot.boot);expect(n.gear.pairs,isNull);
  });
}

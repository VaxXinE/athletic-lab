import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/features/profile/domain/sample_profile.dart';
import 'package:athletic_lab_dev01/features/program/domain/sample_program.dart';
import 'package:athletic_lab_dev01/features/catalog/domain/sample_equipment.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
  test('onboarding choices optional, retained, no profile authority',(){
    final n=PreviewNavigation();
    expect(n.setProfileMinutes(60),isFalse);n.beginSetup();
    expect(n.profile.minutes,isNull);expect(n.setProfileMinutes(60),isTrue);
    expect(n.setProfileInterest(FixtureGoal.recoverySport),isTrue);
    n.nextSetup();expect(n.setProfileMinutes(30),isFalse);n.nextSetup();n.nextSetup();
    expect(n.profile.minutes,60);expect(n.profile.interest,FixtureGoal.recoverySport);
    expect(n.hold,isFalse);expect(n.readiness.clearance,isFalse);
    n.select(AppSection.profile);expect(n.setProfileMinutes(45),isFalse);
    expect(n.setProfileMinutes(null),isTrue);
  });
  test('profile edits invalidate earlier review and never change candidate target',(){
    final n=PreviewNavigation()..openReadyFixture()..open('decision-review');
    n.captureReview('sample-1');final stamp=n.reviewStamp;
    n.select(AppSection.profile);n.open('goals');n.setProfileInterest(FixtureGoal.powerSkill);
    expect(n.reviewStamp, isNot(stamp));
    n.select(AppSection.home);expect(n.review!.isStale(n.reviewStamp),isTrue);
    expect(n.review!.canAcceptChange,isFalse);expect(candidateSlotCount(SampleDay.mon,SeedCeiling.a),7);
    n.select(AppSection.workout);n.startOrResume();n.select(AppSection.profile);
    expect(n.setProfileMinutes(90),isFalse);n.enterRoot(PreviewRoot.locked);
    expect(n.profile.interest,FixtureGoal.powerSkill);n.enterRoot(PreviewRoot.boot);
    expect(n.profile.interest,isNull);
  });
  test('one lot counts simultaneous handles separately and never grants clearance',(){
    final g=SampleEquipment();g.setPairs(2);
    expect(g.platesEnough(twoHandles:false),isNull);g.setPlateCount(4);
    expect(g.platesEnough(twoHandles:false),isTrue);expect(g.platesEnough(twoHandles:true),isFalse);
    g.setPlateCount(8);expect(g.platesEnough(twoHandles:true),isTrue);
    expect(g.canPrescribe,isFalse);g.setPlateCount(0);
    expect(g.platesEnough(twoHandles:false),isFalse);g.setPairs(0);
    expect(g.platesEnough(twoHandles:true),isTrue);
    expect(g.setPlateCount(-1),isFalse);g.clear();expect(g.plateCount,isNull);
  });
  test('plate count is context guarded and changes gear revision only on change',(){
    final n=PreviewNavigation()..openReadyFixture();
    expect(n.setGearPlateCount(4),isFalse);n.select(AppSection.profile);n.open('equipment');
    final rev=n.gear.revision;expect(n.setGearPlateCount(4),isTrue);
    expect(n.gear.revision,rev+1);n.setGearPlateCount(4);expect(n.gear.revision,rev+1);
    n.select(AppSection.workout);n.startOrResume();n.select(AppSection.profile);
    expect(n.setGearPlateCount(8),isFalse);
  });
}

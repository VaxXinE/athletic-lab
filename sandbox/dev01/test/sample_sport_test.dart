import 'package:athletic_lab_dev01/features/sport/domain/sample_sport.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('observed AU exact and known zero distinct', () {
    expect(sportFixtures[SportScenario.observed]!.loadNumerator, BigInt.from(18000));
    final zero = sportFixtures[SportScenario.zeroContacts]!;
    expect(zero.contacts.value, 0);
    expect(zero.loadNumerator, BigInt.zero);
    expect(sportFixtures[SportScenario.unknown]!.contacts.value, isNull);
  });
  test('estimated facts are not substituted for observed AU', () {
    final e = sportFixtures[SportScenario.estimated]!;
    expect(e.contacts.provenance, SportProvenance.estimated);
    expect(e.loadNumerator, isNull);
  });
  test('sport changes require sport-log context and reset clears fixture', () {
    final n = PreviewNavigation()..openReadyFixture();
    expect(n.selectSport(SportScenario.observed), isFalse);
    n.open('sport-schedule'); n.open('sport-log');
    expect(n.selectSport(SportScenario.observed), isTrue);
    expect(n.sport.revision, 1);
    n.enterRoot(PreviewRoot.boot);
    expect(n.sport.scenario, SportScenario.unknown);
  });
}

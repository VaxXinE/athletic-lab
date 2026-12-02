import 'package:athletic_lab_dev01/features/catalog/domain/sample_catalog.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  test('79 unique catalog candidates, six groups', () {
    expect(sampleCatalog.length, 79);
    expect(sampleCatalog.map((e) => e.id).toSet().length, 79);
    expect(sampleCatalog.map((e) => e.group).toSet().length, 6);
  });
  test('search is case insensitive, no matches distinct', () {
    expect(searchCatalog(' GOBLET ').map((e) => e.id), contains('goblet-squat'));
    expect(searchCatalog('no such fixture'), isEmpty);
    expect(searchCatalog('', group: 'Upper push').length, 11);
  });
  test('guide exact metadata scoped to branch', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.program);
    nav.open('catalog');
    expect(nav.openCatalogGuide('missing'), isFalse);
    expect(nav.openCatalogGuide('goblet-squat'), isTrue);
    expect(nav.guideId, 'goblet-squat');
    nav.select(AppSection.progress);
    nav.open('history'); nav.open('history-detail'); nav.open('guide');
    expect(nav.guideId, isNull);
    nav.select(AppSection.program);
    expect(nav.guideId, 'goblet-squat');
    nav.enterRoot(PreviewRoot.locked);
    expect(nav.guideId, isNull);
  });
}

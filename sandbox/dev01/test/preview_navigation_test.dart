import 'package:athletic_lab_dev01/app/app_section.dart';
import 'package:athletic_lab_dev01/app/navigation/context_registry.dart';
import 'package:athletic_lab_dev01/app/navigation/preview_navigation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('45 unique contexts and valid declared links', () {
    expect(labContexts.length, 45);
    for (final entry in labContexts.entries) {
      expect(entry.key, entry.value.id);
      expect(entry.value.links.every(labContexts.containsKey), isTrue);
    }
  });
  test('boot cannot navigate private, help returns to origin', () {
    final nav = PreviewNavigation();
    expect(nav.current, 'boot');
    expect(nav.select(AppSection.profile), isFalse);
    expect(nav.open('history'), isFalse);
    expect(nav.openHelp(), isTrue);
    expect(nav.openReadyFixture(), isFalse);
    expect(nav.back(), isTrue);
    expect(nav.current, 'boot');
  });
  test('onboarding sequential and no implicit session', () {
    final nav = PreviewNavigation()..beginSetup();
    expect(nav.current, 'setup-profile');
    expect(nav.open('setup-plan'), isFalse);
    nav.nextSetup();
    expect(nav.current, 'setup-gear');
    nav.back();
    expect(nav.current, 'setup-profile');
    nav.nextSetup();
    nav.nextSetup();
    expect(nav.current, 'setup-plan');
    nav.nextSetup();
    expect(nav.current, 'home');
    expect(nav.session, PreviewSession.idle);
  });
  test('branch stacks and shared guide origin', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.program);
    expect(nav.open('catalog'), isTrue);
    expect(nav.open('guide'), isTrue);
    nav.select(AppSection.profile);
    expect(nav.current, 'profile');
    nav.select(AppSection.program);
    expect(nav.current, 'guide');
    nav.back();
    expect(nav.current, 'catalog');
  });
  test('no direct jump to session or scoped screen', () {
    final nav = PreviewNavigation()..openReadyFixture();
    expect(nav.open('active'), isFalse);
    expect(nav.open('restore-preview'), isFalse);
    expect(nav.startOrResume(), isFalse);
  });
  test('scoped HOLD specimen is not retained across branch changes', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.profile);
    nav.open('backup');
    nav.open('import');
    expect(nav.open('restore-preview'), isTrue);
    expect(labContexts[nav.current]!.scope, ContextScope.scoped);
    nav.select(AppSection.home);
    nav.select(AppSection.profile);
    expect(nav.current, 'import');
  });
  test('stop removes session stack and requires explicit resume', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    expect(nav.startOrResume(), isTrue);
    expect(nav.open('set-entry'), isTrue);
    nav.select(AppSection.home);
    expect(nav.pause(), isTrue);
    nav.select(AppSection.workout);
    expect(nav.current, 'train');
    expect(nav.open('set-entry'), isFalse);
    expect(nav.startOrResume(), isTrue);
    expect(nav.current, 'active');
  });
  test('hold pauses and blocks resume until explicitly cleared', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    nav.startOrResume();
    nav.select(AppSection.home);
    nav.open('readiness');
    expect(nav.setHold(true), isTrue);
    nav.select(AppSection.workout);
    expect(nav.startOrResume(), isFalse);
    nav.select(AppSection.home);
    expect(nav.setHold(false), isTrue);
    nav.select(AppSection.workout);
    expect(nav.startOrResume(), isTrue);
  });
  test('lock clears private stacks, pauses, and does not resume on ready', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    nav.startOrResume();
    nav.open('guide');
    nav.enterRoot(PreviewRoot.locked);
    expect(nav.current, 'locked');
    expect(nav.session, PreviewSession.paused);
    expect(nav.select(AppSection.workout), isFalse);
    expect(nav.back(), isFalse);
    nav.openReadyFixture();
    expect(nav.current, 'home');
    nav.select(AppSection.workout);
    expect(nav.current, 'train');
  });
  test('recovery and maintenance cannot open ready or private directly', () {
    for (final root in [PreviewRoot.recovery, PreviewRoot.maintenance]) {
      final nav = PreviewNavigation()..openReadyFixture()..enterRoot(root);
      expect(nav.openReadyFixture(), isFalse);
      expect(nav.open('backup'), isFalse);
      expect(nav.openHelp(), isTrue);
      nav.back();
      expect(nav.root, root);
    }
  });
  test('finish is explicit and only produces a synthetic summary', () {
    final nav = PreviewNavigation()..openReadyFixture()..select(AppSection.workout);
    nav.startOrResume();
    expect(nav.finishFixture(), isFalse);
    nav.open('session-actions');
    expect(nav.finishFixture(), isTrue);
    expect(nav.current, 'summary');
    expect(nav.session, PreviewSession.idle);
    expect(nav.finished, isTrue);
    nav.back();
    expect(nav.current, 'train');
    expect(nav.open('summary'), isTrue);
    nav.back();
    nav.startOrResume();
    nav.back();
    expect(nav.open('summary'), isFalse);
  });
}

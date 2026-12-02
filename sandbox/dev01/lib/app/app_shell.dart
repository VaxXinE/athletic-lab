import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/design/app_palette.dart';
import '../core/design/app_tokens.dart';
import '../features/home/presentation/home_preview.dart';
import '../features/program/presentation/program_preview.dart';
import '../features/workout/presentation/workout_preview.dart';
import '../features/progress/presentation/progress_preview.dart';
import '../features/profile/presentation/profile_preview.dart';
import 'app_section.dart';
import '../features/program/presentation/seed_preview.dart';
import '../core/design/lab_components.dart';
import 'navigation/context_registry.dart';
import 'navigation/context_specimen.dart';
import 'navigation/preview_navigation.dart';
import '../features/workout/presentation/session_lifecycle_preview.dart';
import '../features/workout/application/sample_workout.dart';
import '../features/profile/presentation/profile_facts_preview.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.themeMode, required this.onThemeChanged});
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver {
  final _nav = PreviewNavigation();
  final _clock = Stopwatch()..start();
  @override
  void initState() { super.initState(); WidgetsBinding.instance.addObserver(this); }
  @override
  void dispose() { WidgetsBinding.instance.removeObserver(this); _clock.stop(); super.dispose(); }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed && mounted && _nav.session == PreviewSession.active) {
      _change(_nav.pause);
    }
  }
  PageStorageBucket _bucket = PageStorageBucket();
  AppSection get _selected => _nav.branch;
  void _change(VoidCallback action) {
    final before = (_nav.branch, _nav.current);
    setState(action);
    if (before != (_nav.branch, _nav.current)) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
  void _root(PreviewRoot root) => _change(() {
    _nav.enterRoot(root);
    _bucket = PageStorageBucket();
  });
  static const labels = ['Beranda', 'Program', 'Latihan', 'Progres', 'Profil'];
  static const icons = [Icons.home_outlined, Icons.calendar_month_outlined,
    Icons.fitness_center, Icons.insights_outlined, Icons.person_outline];
  void _select(AppSection section) => _change(() => _nav.select(section));
  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    final current = _nav.current;
    final keyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;
    final links = <Widget>[
      for (final id in labContexts[current]!.links)
        if (id != 'summary' || _nav.finished)
        LabAction(label: 'Buka ${labContexts[id]!.label}', primary: false,
          onPressed: _nav.canOpen(id) ? () => _change(() => _nav.open(id)) : null,
          state: _nav.canOpen(id) ? LabActionState.ready : LabActionState.unavailable,
          reason: _nav.canOpen(id) ? null : 'Konteks belum mengizinkan navigasi.'),
    ];
    final Widget page = switch (current) {
      'home' => HomePreview(onViewWorkout: () => _select(AppSection.workout), extra: links),
      'program' => ProgramPreview(extra: [SeedSchedule(day: _nav.day, onDay: (day) => _change(() => _nav.selectDay(day))), ...links]),
      'train' => WorkoutPreview(sessionLabel: switch (_nav.session) {
        PreviewSession.idle => 'Belum ada sesi contoh aktif',
        PreviewSession.active => 'Sesi contoh aktif',
        PreviewSession.paused => 'Sesi contoh terjeda',
      }, extra: [
        if (_nav.hold) const LabStateSurface(state: LabState.held),
        LabAction(label: _nav.session == PreviewSession.idle ? 'Mulai sesi contoh' :
            _nav.session == PreviewSession.paused ? 'Lanjutkan sesi contoh' : 'Buka sesi contoh aktif',
          onPressed: _nav.hold ? null : () => _change(_nav.startOrResume),
          state: _nav.hold ? LabActionState.unavailable : LabActionState.ready,
          reason: _nav.hold ? 'Hold contoh aktif.' : null),
        if (_nav.session == PreviewSession.idle && !_nav.hold) ...[
          LabSelection<bool>(label: 'Ukuran roster sintetis (bukan prescription)', selected: _nav.expandedFixture,
            options: const {false: '7 slot · 1 per mode', true: '14 slot · 2 per mode'},
            onSelected: (value) => _change(() => _nav.selectFixtureSize(value))),
          const Text('Pilihan hanya berlaku untuk sesi contoh berikutnya. Terpisah dari ceiling program A/B/C.'),
          ExpansionTile(key: const PageStorageKey('fixture-slot-picker'),
            title: Text('Pilih slot contoh (${_nav.selectedFixtureSlots.length})'),
            children: [
              const Text('Pilihan manual fixture, bukan perubahan prescription. Minimal satu slot.'),
              for (final t in _nav.availableFixtureSlots)
                CheckboxListTile(title: Text(sampleSlotLabel(t)),
                  value: _nav.selectedFixtureSlots.any((selected) => selected.id == t.id),
                  onChanged: _nav.selectedFixtureSlots.length == 1 &&
                    _nav.selectedFixtureSlots.single.id == t.id ? null :
                    (value) => _change(() => _nav.setFixtureSlot(t.id, value == true))),
            ]),
        ],
        if (_nav.session == PreviewSession.paused)
          PausedFinishPreview(workout: _nav.workout, onDiscard: (id) {
            var ok = false; _change(() => ok = _nav.discardPausedDraft(id)); return ok;
          }, onFinish: () { var ok = false; _change(() => ok = _nav.finishPausedFixture()); return ok; }),
        ...links,
      ]),
      'progress' => ProgressPreview(extra: links),
      'profile' => ProfilePreview(extra: [ProfileFactsPreview(profile:_nav.profile,editable:_nav.canEditProfile,
        onMinutes:(v)=>_change(()=>_nav.setProfileMinutes(v)),onInterest:(v)=>_change(()=>_nav.setProfileInterest(v))), ...links], allowGallery: _nav.session == PreviewSession.idle),
      _ => ContextSpecimen(nav: _nav, change: _change, now: () => _clock.elapsedMilliseconds),
    };
    return PopScope<Object?>(
      canPop: !_nav.canBack,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _nav.canBack) _change(_nav.back);
      },
      child: Scaffold(
      appBar: AppBar(
        backgroundColor: p.canvas, foregroundColor: p.text, surfaceTintColor: Colors.transparent,
        toolbarHeight: math.max(64.0, scaler.scale(20) * 2 + 16),
        leading: _nav.canBack ? BackButton(onPressed: () => _change(_nav.back)) : null,
        title: const Text('Athletic Lab', maxLines: 2, overflow: TextOverflow.ellipsis),
        actions: [PopupMenuButton<ThemeMode>(
          tooltip: 'Pilih tema', initialValue: widget.themeMode,
          onSelected: widget.onThemeChanged,
          itemBuilder: (context) => const [
            PopupMenuItem(value: ThemeMode.system, child: Text('Ikuti sistem')),
            PopupMenuItem(value: ThemeMode.dark, child: Text('Tema gelap')),
            PopupMenuItem(value: ThemeMode.light, child: Text('Tema terang')),
          ], icon: const Icon(Icons.contrast),
        ), if (_nav.ready) PopupMenuButton<PreviewRoot>(
          tooltip: 'Skenario reviewer',
          onSelected: _root,
          itemBuilder: (context) => const [
            PopupMenuItem(value: PreviewRoot.boot, child: Text('Awal simulasi')),
            PopupMenuItem(value: PreviewRoot.locked, child: Text('Simulasi terkunci')),
            PopupMenuItem(value: PreviewRoot.recovery, child: Text('Simulasi pemulihan')),
            PopupMenuItem(value: PreviewRoot.maintenance, child: Text('Simulasi maintenance')),
          ],
        )],
      ),
      body: SafeArea(bottom: !_nav.ready || keyboardVisible, child: Column(children: [
        Container(width: double.infinity, color: p.raised,
          padding: const EdgeInsets.all(AppTokens.spaceSm),
          child: Text('NONPRODUCTION · DATA SINTETIS', style: AppTokens.caption.copyWith(color: p.warning))),
        if (_nav.ready && _nav.session == PreviewSession.active)
          Padding(padding: const EdgeInsets.symmetric(horizontal: AppTokens.spaceSm),
            child: LabSafetyStop(label: 'Stop sesi contoh', onStop: () => _change(_nav.pause))),
        if (_nav.ready && _nav.session == PreviewSession.paused && current != 'train')
          TextButton(onPressed: () => _change(_nav.reviewPausedSession), child: const Text('Tinjau sesi terjeda')),
        Expanded(child: PageStorage(bucket: _bucket, child: KeyedSubtree(
          key: PageStorageKey<String>('${_nav.branch.name}/$current'), child: page))),
      ])),
      bottomNavigationBar: !_nav.ready || keyboardVisible ? null : scaler.scale(12) > 18
        ? SafeArea(child: ColoredBox(color: p.surface,
            child: Wrap(alignment: WrapAlignment.center, children: [
              for (var i = 0; i < labels.length; i++)
                Semantics(selected: _selected.index == i, child: TextButton.icon(
                  onPressed: () => _select(AppSection.values[i]),
                  icon: Icon(icons[i]), label: Text(labels[i]),
                  style: TextButton.styleFrom(
                    minimumSize: const Size(AppTokens.touchMin, AppTokens.touchMin),
                    foregroundColor: _selected.index == i ? p.accent : p.text),
                )),
            ])))
        : NavigationBar(selectedIndex: _selected.index,
            onDestinationSelected: (index) => _select(AppSection.values[index]),
            destinations: [
              for (var i = 0; i < labels.length; i++) NavigationDestination(icon: Icon(icons[i]), label: labels[i]),
            ]),
      ),
    );
  }
}

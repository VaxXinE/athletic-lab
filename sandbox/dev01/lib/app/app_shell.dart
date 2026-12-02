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

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.themeMode, required this.onThemeChanged});
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  AppSection _selected = AppSection.home;
  static const labels = ['Beranda', 'Program', 'Latihan', 'Progres', 'Profil'];
  static const icons = [Icons.home_outlined, Icons.calendar_month_outlined,
    Icons.fitness_center, Icons.insights_outlined, Icons.person_outline];
  void _select(AppSection section) => setState(() => _selected = section);
  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    final Widget page = switch (_selected) {
      AppSection.home => HomePreview(onViewWorkout: () => _select(AppSection.workout)),
      AppSection.program => const ProgramPreview(),
      AppSection.workout => const WorkoutPreview(),
      AppSection.progress => const ProgressPreview(),
      AppSection.profile => const ProfilePreview(),
    };
    return Scaffold(
      appBar: AppBar(
        backgroundColor: p.canvas, foregroundColor: p.text, surfaceTintColor: Colors.transparent,
        toolbarHeight: math.max(64.0, scaler.scale(20) * 2 + 16),
        title: const Text('Athletic Lab'),
        actions: [PopupMenuButton<ThemeMode>(
          tooltip: 'Pilih tema', initialValue: widget.themeMode,
          onSelected: widget.onThemeChanged,
          itemBuilder: (context) => const [
            PopupMenuItem(value: ThemeMode.system, child: Text('Ikuti sistem')),
            PopupMenuItem(value: ThemeMode.dark, child: Text('Tema gelap')),
            PopupMenuItem(value: ThemeMode.light, child: Text('Tema terang')),
          ], icon: const Icon(Icons.contrast),
        )],
      ),
      body: SafeArea(bottom: false, child: Column(children: [
        Container(width: double.infinity, color: p.raised,
          padding: const EdgeInsets.all(AppTokens.spaceSm),
          child: Text('DEV01 · NONPRODUCTION · DATA SINTETIS', style: AppTokens.caption.copyWith(color: p.warning))),
        Expanded(child: KeyedSubtree(key: ValueKey(_selected), child: page)),
      ])),
      bottomNavigationBar: scaler.scale(12) > 18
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
    );
  }
}

import 'package:flutter/material.dart';
import '../core/design/app_theme.dart';
import 'app_shell.dart';

class AthleticLabApp extends StatefulWidget {
  const AthleticLabApp({super.key});
  @override
  State<AthleticLabApp> createState() => _AthleticLabAppState();
}

class _AthleticLabAppState extends State<AthleticLabApp> {
  ThemeMode _mode = ThemeMode.system;
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Athletic Lab DEV01',
    theme: AppTheme.build(Brightness.light),
    darkTheme: AppTheme.build(Brightness.dark),
    themeMode: _mode,
    themeAnimationDuration: Duration.zero,
    home: AppShell(themeMode: _mode, onThemeChanged: (mode) => setState(() => _mode = mode)),
  );
}

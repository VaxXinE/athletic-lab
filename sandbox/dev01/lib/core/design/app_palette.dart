import 'package:flutter/material.dart';

/// Exact opaque UX05 semantic colors; no technical freeze implied.
@immutable
class AppPalette {
  const AppPalette({
    required this.canvas,
    required this.surface,
    required this.raised,
    required this.text,
    required this.muted,
    required this.border,
    required this.accent,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
    required this.focus,
  });
  final Color canvas;
  final Color surface;
  final Color raised;
  final Color text;
  final Color muted;
  final Color border;
  final Color accent;
  final Color onAccent;
  final Color success;
  final Color warning;
  final Color danger;
  final Color info;
  final Color focus;

  static const dark = AppPalette(
    canvas: Color(0xFF101417),
    surface: Color(0xFF191F24),
    raised: Color(0xFF222A30),
    text: Color(0xFFF4F6F5),
    muted: Color(0xFFB8C2C5),
    border: Color(0xFF728087),
    accent: Color(0xFFC7F45A),
    onAccent: Color(0xFF172208),
    success: Color(0xFF75D9A2),
    warning: Color(0xFFFFD078),
    danger: Color(0xFFFF9B9B),
    info: Color(0xFF9CCBFF),
    focus: Color(0xFFC7F45A),
  );

  static const light = AppPalette(
    canvas: Color(0xFFF4F6F2),
    surface: Color(0xFFFFFFFF),
    raised: Color(0xFFE8EDE7),
    text: Color(0xFF18211C),
    muted: Color(0xFF4B5B52),
    border: Color(0xFF6E7E74),
    accent: Color(0xFF315E0C),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF17633D),
    warning: Color(0xFF805000),
    danger: Color(0xFFA52632),
    info: Color(0xFF205C9C),
    focus: Color(0xFF315E0C),
  );

  static AppPalette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}
